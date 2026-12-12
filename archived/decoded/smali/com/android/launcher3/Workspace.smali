.class public abstract Lcom/android/launcher3/Workspace;
.super Lcom/android/launcher3/PagedView;
.source "Workspace.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;
.implements Landroid/view/ViewGroup$OnHierarchyChangeListener;
.implements Lcom/android/launcher3/UninstallDropTarget$b;
.implements Lcom/android/launcher3/dragndrop/b$a;
.implements Lcom/android/launcher3/l;
.implements Lcom/android/launcher3/m;
.implements Lcom/android/launcher3/w;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/launcher3/Workspace$e;,
        Lcom/android/launcher3/Workspace$a;,
        Lcom/android/launcher3/Workspace$c;,
        Lcom/android/launcher3/Workspace$d;,
        Lcom/android/launcher3/Workspace$b;,
        Lcom/android/launcher3/Workspace$Direction;,
        Lcom/android/launcher3/Workspace$State;
    }
.end annotation


# static fields
.field private static final KM:Landroid/graphics/Rect;

.field private static final KU:I = 0x2

.field private static final Kd:F = 0.25f

.field private static final Ke:F = 0.5f

.field protected static final Kf:Z = false

.field protected static final Kg:I = 0x190

.field protected static final Kh:I = 0x96

.field private static final Ki:I = 0x12c

.field protected static final Kj:Z = false

.field protected static final Kk:Z = true

.field public static final Kl:J = -0xc9L

.field public static final Km:J = -0xc8L

.field public static final Kn:J = 0x0L

.field public static final Ko:J = -0x12dL

.field public static final Kp:J = -0x1L

.field private static final Kq:J = 0xc8L

.field public static final LA:I = 0x4

.field private static final LB:I = 0x0

.field private static final LC:I = 0x1

.field private static final LD:I = 0x2

.field private static final LE:I = 0x3

.field private static final Li:I = 0x0

.field public static final Lj:I = 0x15e

.field static final Lt:F = 0.5235988f

.field static final Lu:F = 1.0471976f

.field static final Lv:F = 4.0f

.field public static final Lw:I = 0x0

.field public static final Lx:I = 0x1

.field public static final Ly:I = 0x2

.field public static final Lz:I = 0x3

.field private static final TAG:Ljava/lang/String; = "Launcher.Workspace"


# instance fields
.field final Io:Landroid/app/WallpaperManager;

.field protected KA:J

.field KC:[I

.field private KD:I

.field private KE:I

.field KF:Lcom/android/launcher3/Launcher$a;

.field KG:Z

.field private KH:F

.field private KI:Ljava/lang/String;

.field protected KJ:Lcom/android/launcher3/CellLayout;

.field private KK:Lcom/android/launcher3/CellLayout;

.field private KL:Lcom/android/launcher3/CellLayout;

.field private final KN:[I

.field KO:[F

.field protected final KP:[F

.field private KQ:Lcom/android/launcher3/dragndrop/i;

.field private final KR:F

.field private final KS:I

.field private final KT:I

.field private final KV:[F

.field private final KW:[F

.field protected KX:Lcom/android/launcher3/Workspace$State;
    .annotation runtime Landroid/view/ViewDebug$ExportedProperty;
        category = "launcher"
    .end annotation
.end field

.field private KY:Z

.field KZ:Z

.field private Kr:J

.field private Ks:J

.field private Kt:Landroid/animation/LayoutTransition;

.field protected Ku:Lcom/android/launcher3/ShortcutAndWidgetContainer;

.field protected final Kv:Lcom/android/launcher3/util/n;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/launcher3/util/n<",
            "Lcom/android/launcher3/CellLayout;",
            ">;"
        }
    .end annotation
.end field

.field protected final Kw:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field public Kx:Ljava/lang/Runnable;

.field protected Ky:Z

.field protected Kz:Lcom/android/launcher3/CellLayout$a;

.field private LF:I

.field LG:I

.field LH:I

.field private LI:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Landroid/os/Parcelable;",
            ">;"
        }
    .end annotation
.end field

.field private final LJ:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private LK:F

.field private LL:F

.field LM:Ljava/lang/Runnable;

.field private LN:Z

.field private LO:Z

.field LP:Lcom/android/launcher3/Launcher$b;

.field LQ:Z

.field LR:Z

.field LS:F

.field protected LU:Z

.field private LV:Z

.field protected LW:F

.field protected LX:Lcom/android/launcher3/bi;

.field private LY:Landroid/view/View$AccessibilityDelegate;

.field LZ:Z

.field La:Z

.field protected Lb:Z

.field protected Lc:Lcom/android/launcher3/graphics/DragPreviewProvider;

.field private final Ld:Z

.field protected final Le:Lcom/android/launcher3/util/ai;

.field private Lf:Z

.field Lg:Ljava/lang/Runnable;

.field private Lh:Ljava/lang/Runnable;

.field private final Lk:Lcom/android/launcher3/a;

.field private final Ll:Lcom/android/launcher3/a;

.field private Lm:Lcom/android/launcher3/folder/f;

.field private Ln:Lcom/android/launcher3/folder/FolderIcon;

.field private Lo:Z

.field private Lp:Z

.field private Lq:F

.field private Lr:F

.field private Ls:F

.field Ma:Z

.field protected final Mb:Landroid/view/animation/Interpolator;

.field private final mCanvas:Landroid/graphics/Canvas;

.field protected final pD:Lcom/android/launcher3/Launcher;

.field zS:Lcom/android/launcher3/dragndrop/b;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 217
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    sput-object v0, Lcom/android/launcher3/Workspace;->KM:Landroid/graphics/Rect;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const/4 v0, 0x0

    .line 376
    invoke-direct {p0, p1, p2, v0}, Lcom/android/launcher3/Workspace;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 3

    .line 387
    invoke-direct {p0, p1, p2, p3}, Lcom/android/launcher3/PagedView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const-wide/16 p2, -0x1

    .line 157
    iput-wide p2, p0, Lcom/android/launcher3/Workspace;->Kr:J

    .line 158
    iput-wide p2, p0, Lcom/android/launcher3/Workspace;->Ks:J

    .line 166
    new-instance p2, Lcom/android/launcher3/util/n;

    invoke-direct {p2}, Lcom/android/launcher3/util/n;-><init>()V

    iput-object p2, p0, Lcom/android/launcher3/Workspace;->Kv:Lcom/android/launcher3/util/n;

    .line 168
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    iput-object p2, p0, Lcom/android/launcher3/Workspace;->Kw:Ljava/util/ArrayList;

    const/4 p2, 0x0

    .line 173
    iput-boolean p2, p0, Lcom/android/launcher3/Workspace;->Ky:Z

    const/4 p3, 0x2

    .line 185
    new-array v0, p3, [I

    iput-object v0, p0, Lcom/android/launcher3/Workspace;->KC:[I

    const/4 v0, -0x1

    .line 187
    iput v0, p0, Lcom/android/launcher3/Workspace;->KD:I

    .line 188
    iput v0, p0, Lcom/android/launcher3/Workspace;->KE:I

    const/high16 v1, -0x40800000    # -1.0f

    .line 192
    iput v1, p0, Lcom/android/launcher3/Workspace;->KH:F

    const-string v1, ""

    .line 193
    iput-object v1, p0, Lcom/android/launcher3/Workspace;->KI:Ljava/lang/String;

    const/4 v1, 0x0

    .line 198
    iput-object v1, p0, Lcom/android/launcher3/Workspace;->KJ:Lcom/android/launcher3/CellLayout;

    .line 203
    iput-object v1, p0, Lcom/android/launcher3/Workspace;->KK:Lcom/android/launcher3/CellLayout;

    .line 208
    iput-object v1, p0, Lcom/android/launcher3/Workspace;->KL:Lcom/android/launcher3/CellLayout;

    .line 219
    new-array v2, p3, [I

    iput-object v2, p0, Lcom/android/launcher3/Workspace;->KN:[I

    .line 220
    new-array v2, p3, [F

    iput-object v2, p0, Lcom/android/launcher3/Workspace;->KO:[F

    .line 222
    new-array v2, p3, [F

    iput-object v2, p0, Lcom/android/launcher3/Workspace;->KP:[F

    .line 273
    new-array p3, p3, [F

    fill-array-data p3, :array_0

    iput-object p3, p0, Lcom/android/launcher3/Workspace;->KV:[F

    const/4 p3, 0x3

    .line 279
    new-array p3, p3, [F

    fill-array-data p3, :array_1

    iput-object p3, p0, Lcom/android/launcher3/Workspace;->KW:[F

    .line 281
    sget-object p3, Lcom/android/launcher3/Workspace$State;->NORMAL:Lcom/android/launcher3/Workspace$State;

    iput-object p3, p0, Lcom/android/launcher3/Workspace;->KX:Lcom/android/launcher3/Workspace$State;

    .line 283
    iput-boolean p2, p0, Lcom/android/launcher3/Workspace;->KY:Z

    .line 285
    iput-boolean p2, p0, Lcom/android/launcher3/Workspace;->KZ:Z

    const/4 p3, 0x1

    .line 286
    iput-boolean p3, p0, Lcom/android/launcher3/Workspace;->La:Z

    .line 288
    iput-boolean p2, p0, Lcom/android/launcher3/Workspace;->Lb:Z

    .line 290
    iput-object v1, p0, Lcom/android/launcher3/Workspace;->Lc:Lcom/android/launcher3/graphics/DragPreviewProvider;

    .line 303
    new-instance v2, Lcom/android/launcher3/a;

    invoke-direct {v2}, Lcom/android/launcher3/a;-><init>()V

    iput-object v2, p0, Lcom/android/launcher3/Workspace;->Lk:Lcom/android/launcher3/a;

    .line 304
    new-instance v2, Lcom/android/launcher3/a;

    invoke-direct {v2}, Lcom/android/launcher3/a;-><init>()V

    iput-object v2, p0, Lcom/android/launcher3/Workspace;->Ll:Lcom/android/launcher3/a;

    .line 306
    iput-object v1, p0, Lcom/android/launcher3/Workspace;->Ln:Lcom/android/launcher3/folder/FolderIcon;

    .line 307
    iput-boolean p2, p0, Lcom/android/launcher3/Workspace;->Lo:Z

    .line 308
    iput-boolean p2, p0, Lcom/android/launcher3/Workspace;->Lp:Z

    .line 311
    new-instance v1, Landroid/graphics/Canvas;

    invoke-direct {v1}, Landroid/graphics/Canvas;-><init>()V

    iput-object v1, p0, Lcom/android/launcher3/Workspace;->mCanvas:Landroid/graphics/Canvas;

    .line 332
    iput p2, p0, Lcom/android/launcher3/Workspace;->LF:I

    .line 333
    iput v0, p0, Lcom/android/launcher3/Workspace;->LG:I

    .line 335
    iput v0, p0, Lcom/android/launcher3/Workspace;->LH:I

    .line 339
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/launcher3/Workspace;->LJ:Ljava/util/ArrayList;

    const/4 v0, 0x0

    .line 353
    iput v0, p0, Lcom/android/launcher3/Workspace;->LS:F

    .line 354
    iput-boolean p2, p0, Lcom/android/launcher3/Workspace;->LU:Z

    .line 356
    iput-boolean p2, p0, Lcom/android/launcher3/Workspace;->LV:Z

    .line 365
    iput-boolean p2, p0, Lcom/android/launcher3/Workspace;->LZ:Z

    .line 367
    iput-boolean p2, p0, Lcom/android/launcher3/Workspace;->Ma:Z

    .line 1552
    new-instance v0, Landroid/view/animation/DecelerateInterpolator;

    const/high16 v1, 0x40400000    # 3.0f

    invoke-direct {v0, v1}, Landroid/view/animation/DecelerateInterpolator;-><init>(F)V

    iput-object v0, p0, Lcom/android/launcher3/Workspace;->Mb:Landroid/view/animation/Interpolator;

    .line 389
    invoke-static {p1}, Lcom/android/launcher3/Launcher;->S(Landroid/content/Context;)Lcom/android/launcher3/Launcher;

    move-result-object v0

    iput-object v0, p0, Lcom/android/launcher3/Workspace;->pD:Lcom/android/launcher3/Launcher;

    .line 390
    new-instance v0, Lcom/android/launcher3/bi;

    iget-object v1, p0, Lcom/android/launcher3/Workspace;->pD:Lcom/android/launcher3/Launcher;

    invoke-direct {v0, v1, p0}, Lcom/android/launcher3/bi;-><init>(Lcom/android/launcher3/Launcher;Lcom/android/launcher3/Workspace;)V

    iput-object v0, p0, Lcom/android/launcher3/Workspace;->LX:Lcom/android/launcher3/bi;

    .line 391
    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 392
    iget-object v1, p0, Lcom/android/launcher3/Workspace;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v1}, Lcom/android/launcher3/Launcher;->gT()Lcom/android/launcher3/k;

    move-result-object v1

    .line 393
    invoke-virtual {v1}, Lcom/android/launcher3/k;->ii()Z

    move-result v1

    iput-boolean v1, p0, Lcom/android/launcher3/Workspace;->Ld:Z

    .line 394
    invoke-static {p1}, Landroid/app/WallpaperManager;->getInstance(Landroid/content/Context;)Landroid/app/WallpaperManager;

    move-result-object p1

    iput-object p1, p0, Lcom/android/launcher3/Workspace;->Io:Landroid/app/WallpaperManager;

    .line 396
    new-instance p1, Lcom/android/launcher3/util/ai;

    invoke-direct {p1, p0}, Lcom/android/launcher3/util/ai;-><init>(Lcom/android/launcher3/Workspace;)V

    iput-object p1, p0, Lcom/android/launcher3/Workspace;->Le:Lcom/android/launcher3/util/ai;

    .line 397
    sget p1, Lcom/android/launcher3/ba$k;->config_workspaceOverviewShrinkPercentage:I

    .line 398
    invoke-virtual {v0, p1}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p1

    int-to-float p1, p1

    const/high16 v1, 0x42c80000    # 100.0f

    div-float/2addr p1, v1

    iput p1, p0, Lcom/android/launcher3/Workspace;->KR:F

    .line 399
    sget p1, Lcom/android/launcher3/ba$k;->config_workspaceDefaultScreen:I

    invoke-virtual {v0, p1}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p1

    iput p1, p0, Lcom/android/launcher3/Workspace;->KT:I

    .line 400
    sget p1, Lcom/android/launcher3/ba$g;->workspace_top_menu_size:I

    invoke-virtual {v0, p1}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result p1

    iput p1, p0, Lcom/android/launcher3/Workspace;->KS:I

    .line 402
    invoke-direct {p0}, Lcom/android/launcher3/Workspace;->nb()V

    .line 404
    invoke-virtual {p0, p0}, Lcom/android/launcher3/Workspace;->setOnHierarchyChangeListener(Landroid/view/ViewGroup$OnHierarchyChangeListener;)V

    .line 405
    invoke-virtual {p0, p2}, Lcom/android/launcher3/Workspace;->setHapticFeedbackEnabled(Z)V

    .line 407
    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->mD()V

    .line 410
    invoke-virtual {p0, p3}, Lcom/android/launcher3/Workspace;->setMotionEventSplittingEnabled(Z)V

    return-void

    nop

    :array_0
    .array-data 4
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
    .end array-data

    :array_1
    .array-data 4
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method private C(Landroid/view/View;)Z
    .locals 1

    .line 1263
    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->nn()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1264
    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->nm()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0, p1}, Lcom/android/launcher3/Workspace;->indexOfChild(Landroid/view/View;)I

    move-result p1

    iget v0, p0, Lcom/android/launcher3/Workspace;->FN:I

    if-eq p1, v0, :cond_0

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

.method static synthetic a(Lcom/android/launcher3/Workspace;F)F
    .locals 0

    .line 114
    iput p1, p0, Lcom/android/launcher3/Workspace;->LL:F

    return p1
.end method

.method static synthetic a(Lcom/android/launcher3/Workspace;Lcom/android/launcher3/folder/f;)Lcom/android/launcher3/folder/f;
    .locals 0

    .line 114
    iput-object p1, p0, Lcom/android/launcher3/Workspace;->Lm:Lcom/android/launcher3/folder/f;

    return-object p1
.end method

.method private a(Landroid/view/View;Ljava/lang/String;II)V
    .locals 2

    .line 2970
    sget v0, Lcom/android/launcher3/ba$j;->drag_event_parity:I

    invoke-virtual {p1, v0}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    .line 2971
    :cond_0
    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    :goto_0
    add-int/2addr v0, p3

    .line 2973
    sget p3, Lcom/android/launcher3/ba$j;->drag_event_parity:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p1, p3, v1}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    if-eq v0, p4, :cond_1

    const-string p1, "Launcher.Workspace"

    .line 2976
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, ": Drag contract violated: "

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    return-void
.end method

.method private a(Lcom/android/launcher3/CellLayout;I)V
    .locals 3

    .line 2249
    iget-object v0, p0, Lcom/android/launcher3/Workspace;->KX:Lcom/android/launcher3/Workspace$State;

    sget-object v1, Lcom/android/launcher3/Workspace$State;->OVERVIEW:Lcom/android/launcher3/Workspace$State;

    const/4 v2, 0x4

    if-ne v0, v1, :cond_2

    const/4 v0, 0x1

    .line 2250
    invoke-virtual {p1, v0}, Lcom/android/launcher3/CellLayout;->setImportantForAccessibility(I)V

    .line 2251
    invoke-virtual {p1}, Lcom/android/launcher3/CellLayout;->getShortcutsAndWidgets()Lcom/android/launcher3/ShortcutAndWidgetContainer;

    move-result-object v0

    invoke-virtual {v0, v2}, Lcom/android/launcher3/ShortcutAndWidgetContainer;->setImportantForAccessibility(I)V

    .line 2253
    invoke-direct {p0, p2}, Lcom/android/launcher3/Workspace;->aB(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/android/launcher3/CellLayout;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 2257
    sget-boolean p2, Lcom/android/launcher3/bf;->Jv:Z

    if-nez p2, :cond_0

    return-void

    .line 2260
    :cond_0
    iget-object p2, p0, Lcom/android/launcher3/Workspace;->LY:Landroid/view/View$AccessibilityDelegate;

    if-nez p2, :cond_1

    .line 2261
    new-instance p2, Lcom/android/launcher3/accessibility/f;

    invoke-direct {p2, p0}, Lcom/android/launcher3/accessibility/f;-><init>(Lcom/android/launcher3/Workspace;)V

    iput-object p2, p0, Lcom/android/launcher3/Workspace;->LY:Landroid/view/View$AccessibilityDelegate;

    .line 2263
    :cond_1
    iget-object p2, p0, Lcom/android/launcher3/Workspace;->LY:Landroid/view/View$AccessibilityDelegate;

    invoke-virtual {p1, p2}, Lcom/android/launcher3/CellLayout;->setAccessibilityDelegate(Landroid/view/View$AccessibilityDelegate;)V

    goto :goto_0

    .line 2266
    :cond_2
    iget-object p2, p0, Lcom/android/launcher3/Workspace;->KX:Lcom/android/launcher3/Workspace$State;

    sget-object v0, Lcom/android/launcher3/Workspace$State;->NORMAL:Lcom/android/launcher3/Workspace$State;

    if-ne p2, v0, :cond_3

    const/4 v2, 0x0

    :cond_3
    const/4 p2, 0x2

    .line 2269
    invoke-virtual {p1, p2}, Lcom/android/launcher3/CellLayout;->setImportantForAccessibility(I)V

    .line 2270
    invoke-virtual {p1}, Lcom/android/launcher3/CellLayout;->getShortcutsAndWidgets()Lcom/android/launcher3/ShortcutAndWidgetContainer;

    move-result-object p2

    invoke-virtual {p2, v2}, Lcom/android/launcher3/ShortcutAndWidgetContainer;->setImportantForAccessibility(I)V

    const/4 p2, 0x0

    .line 2271
    invoke-virtual {p1, p2}, Lcom/android/launcher3/CellLayout;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 2272
    invoke-virtual {p1, p2}, Lcom/android/launcher3/CellLayout;->setAccessibilityDelegate(Landroid/view/View$AccessibilityDelegate;)V

    :goto_0
    return-void
.end method

.method private a(Lcom/android/launcher3/CellLayout;[IFLcom/android/launcher3/m$a;)V
    .locals 6

    .line 3267
    iget v0, p0, Lcom/android/launcher3/Workspace;->Lq:F

    cmpl-float p3, p3, v0

    if-lez p3, :cond_0

    return-void

    .line 3270
    :cond_0
    iget-object p3, p0, Lcom/android/launcher3/Workspace;->KJ:Lcom/android/launcher3/CellLayout;

    iget-object v0, p0, Lcom/android/launcher3/Workspace;->KC:[I

    const/4 v1, 0x0

    aget v0, v0, v1

    iget-object v2, p0, Lcom/android/launcher3/Workspace;->KC:[I

    const/4 v3, 0x1

    aget v2, v2, v3

    invoke-virtual {p3, v0, v2}, Lcom/android/launcher3/CellLayout;->i(II)Landroid/view/View;

    move-result-object p3

    .line 3271
    iget-object v0, p4, Lcom/android/launcher3/m$a;->wl:Lcom/android/launcher3/aa;

    .line 3272
    invoke-virtual {p0, v0, p3, v1}, Lcom/android/launcher3/Workspace;->a(Lcom/android/launcher3/aa;Landroid/view/View;Z)Z

    move-result v2

    .line 3273
    iget v4, p0, Lcom/android/launcher3/Workspace;->LF:I

    if-nez v4, :cond_3

    if-eqz v2, :cond_3

    iget-object v4, p0, Lcom/android/launcher3/Workspace;->Lk:Lcom/android/launcher3/a;

    .line 3274
    invoke-virtual {v4}, Lcom/android/launcher3/a;->gG()Z

    move-result v4

    if-nez v4, :cond_3

    .line 3276
    new-instance v0, Lcom/android/launcher3/Workspace$b;

    aget v1, p2, v1

    aget p2, p2, v3

    invoke-direct {v0, p0, p1, v1, p2}, Lcom/android/launcher3/Workspace$b;-><init>(Lcom/android/launcher3/Workspace;Lcom/android/launcher3/CellLayout;II)V

    .line 3279
    iget-boolean p1, p4, Lcom/android/launcher3/m$a;->wo:Z

    if-nez p1, :cond_1

    .line 3280
    iget-object p1, p0, Lcom/android/launcher3/Workspace;->Lk:Lcom/android/launcher3/a;

    invoke-virtual {p1, v0}, Lcom/android/launcher3/a;->a(Lcom/android/launcher3/aq;)V

    .line 3281
    iget-object p1, p0, Lcom/android/launcher3/Workspace;->Lk:Lcom/android/launcher3/a;

    const-wide/16 v0, 0x0

    invoke-virtual {p1, v0, v1}, Lcom/android/launcher3/a;->o(J)V

    goto :goto_0

    .line 3283
    :cond_1
    iget-object p1, p0, Lcom/android/launcher3/Workspace;->Lk:Lcom/android/launcher3/a;

    invoke-virtual {v0, p1}, Lcom/android/launcher3/Workspace$b;->a(Lcom/android/launcher3/a;)V

    .line 3286
    :goto_0
    iget-object p1, p4, Lcom/android/launcher3/m$a;->wr:Lcom/android/launcher3/accessibility/c;

    if-eqz p1, :cond_2

    .line 3287
    iget-object p1, p4, Lcom/android/launcher3/m$a;->wr:Lcom/android/launcher3/accessibility/c;

    .line 3288
    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p3, p2}, Lcom/android/launcher3/accessibility/h;->a(Landroid/view/View;Landroid/content/Context;)Ljava/lang/String;

    move-result-object p2

    .line 3287
    invoke-virtual {p1, p2}, Lcom/android/launcher3/accessibility/c;->c(Ljava/lang/CharSequence;)V

    :cond_2
    return-void

    .line 3293
    :cond_3
    invoke-virtual {p0, v0, p3}, Lcom/android/launcher3/Workspace;->a(Lcom/android/launcher3/aa;Landroid/view/View;)Z

    move-result p2

    const/4 v4, 0x2

    if-eqz p2, :cond_6

    .line 3294
    iget v5, p0, Lcom/android/launcher3/Workspace;->LF:I

    if-nez v5, :cond_6

    .line 3295
    move-object p2, p3

    check-cast p2, Lcom/android/launcher3/folder/FolderIcon;

    iput-object p2, p0, Lcom/android/launcher3/Workspace;->Ln:Lcom/android/launcher3/folder/FolderIcon;

    .line 3296
    iget-object p2, p0, Lcom/android/launcher3/Workspace;->Ln:Lcom/android/launcher3/folder/FolderIcon;

    invoke-virtual {p2, v0}, Lcom/android/launcher3/folder/FolderIcon;->h(Lcom/android/launcher3/aa;)V

    if-eqz p1, :cond_4

    .line 3298
    invoke-virtual {p1}, Lcom/android/launcher3/CellLayout;->hA()V

    .line 3300
    :cond_4
    invoke-virtual {p0, v4}, Lcom/android/launcher3/Workspace;->setDragMode(I)V

    .line 3302
    iget-object p1, p4, Lcom/android/launcher3/m$a;->wr:Lcom/android/launcher3/accessibility/c;

    if-eqz p1, :cond_5

    .line 3303
    iget-object p1, p4, Lcom/android/launcher3/m$a;->wr:Lcom/android/launcher3/accessibility/c;

    .line 3304
    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p3, p2}, Lcom/android/launcher3/accessibility/h;->a(Landroid/view/View;Landroid/content/Context;)Ljava/lang/String;

    move-result-object p2

    .line 3303
    invoke-virtual {p1, p2}, Lcom/android/launcher3/accessibility/c;->c(Ljava/lang/CharSequence;)V

    :cond_5
    return-void

    .line 3309
    :cond_6
    iget p1, p0, Lcom/android/launcher3/Workspace;->LF:I

    if-ne p1, v4, :cond_7

    if-nez p2, :cond_7

    .line 3310
    invoke-virtual {p0, v1}, Lcom/android/launcher3/Workspace;->setDragMode(I)V

    .line 3312
    :cond_7
    iget p1, p0, Lcom/android/launcher3/Workspace;->LF:I

    if-ne p1, v3, :cond_8

    if-nez v2, :cond_8

    .line 3313
    invoke-virtual {p0, v1}, Lcom/android/launcher3/Workspace;->setDragMode(I)V

    :cond_8
    return-void
.end method

.method static synthetic a(Lcom/android/launcher3/Workspace;)V
    .locals 0

    .line 114
    invoke-direct {p0}, Lcom/android/launcher3/Workspace;->mZ()V

    return-void
.end method

.method static synthetic a(Lcom/android/launcher3/Workspace;FI)V
    .locals 0

    .line 114
    invoke-direct {p0, p1, p2}, Lcom/android/launcher3/Workspace;->f(FI)V

    return-void
.end method

.method private a([ILcom/android/launcher3/CellLayout;Lcom/android/launcher3/m$a;)V
    .locals 32

    move-object/from16 v10, p0

    move-object/from16 v9, p2

    move-object/from16 v8, p3

    .line 3401
    new-instance v15, Lcom/android/launcher3/Workspace$2;

    invoke-direct {v15, v10}, Lcom/android/launcher3/Workspace$2;-><init>(Lcom/android/launcher3/Workspace;)V

    .line 3409
    iget-object v0, v8, Lcom/android/launcher3/m$a;->wl:Lcom/android/launcher3/aa;

    instance-of v0, v0, Lcom/android/launcher3/widget/a;

    if-eqz v0, :cond_0

    .line 3410
    iget-object v0, v8, Lcom/android/launcher3/m$a;->wl:Lcom/android/launcher3/aa;

    check-cast v0, Lcom/android/launcher3/widget/a;

    iget-object v0, v0, Lcom/android/launcher3/widget/a;->afh:Lcom/android/launcher3/compat/q;

    .line 3411
    invoke-virtual {v0}, Lcom/android/launcher3/compat/q;->oV()Lcom/android/launcher3/bb;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 3413
    iput-object v0, v8, Lcom/android/launcher3/m$a;->wl:Lcom/android/launcher3/aa;

    .line 3417
    :cond_0
    iget-object v7, v8, Lcom/android/launcher3/m$a;->wl:Lcom/android/launcher3/aa;

    .line 3418
    iget v0, v7, Lcom/android/launcher3/aa;->spanX:I

    .line 3419
    iget v1, v7, Lcom/android/launcher3/aa;->spanY:I

    .line 3420
    iget-object v2, v10, Lcom/android/launcher3/Workspace;->Kz:Lcom/android/launcher3/CellLayout$a;

    if-eqz v2, :cond_1

    .line 3421
    iget-object v0, v10, Lcom/android/launcher3/Workspace;->Kz:Lcom/android/launcher3/CellLayout$a;

    iget v0, v0, Lcom/android/launcher3/CellLayout$a;->spanX:I

    .line 3422
    iget-object v1, v10, Lcom/android/launcher3/Workspace;->Kz:Lcom/android/launcher3/CellLayout$a;

    iget v1, v1, Lcom/android/launcher3/CellLayout$a;->spanY:I

    :cond_1
    move v3, v0

    move v4, v1

    .line 3425
    iget-object v0, v10, Lcom/android/launcher3/Workspace;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v0, v9}, Lcom/android/launcher3/Launcher;->k(Landroid/view/View;)Z

    move-result v0

    if-eqz v0, :cond_2

    const-wide/16 v0, -0x65

    :goto_0
    move-wide/from16 v24, v0

    goto :goto_1

    :cond_2
    const-wide/16 v0, -0x64

    goto :goto_0

    .line 3428
    :goto_1
    invoke-virtual {v10, v9}, Lcom/android/launcher3/Workspace;->c(Lcom/android/launcher3/CellLayout;)J

    move-result-wide v13

    .line 3429
    iget-object v0, v10, Lcom/android/launcher3/Workspace;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v0, v9}, Lcom/android/launcher3/Launcher;->k(Landroid/view/View;)Z

    move-result v0

    const/4 v12, 0x0

    if-nez v0, :cond_3

    iget v0, v10, Lcom/android/launcher3/Workspace;->FN:I

    .line 3430
    invoke-virtual {v10, v0}, Lcom/android/launcher3/Workspace;->ax(I)J

    move-result-wide v0

    cmp-long v2, v13, v0

    if-eqz v2, :cond_3

    iget-object v0, v10, Lcom/android/launcher3/Workspace;->KX:Lcom/android/launcher3/Workspace$State;

    sget-object v1, Lcom/android/launcher3/Workspace$State;->SPRING_LOADED:Lcom/android/launcher3/Workspace$State;

    if-eq v0, v1, :cond_3

    .line 3432
    invoke-virtual {v10, v13, v14, v12}, Lcom/android/launcher3/Workspace;->a(JLjava/lang/Runnable;)V

    .line 3435
    :cond_3
    instance-of v0, v7, Lcom/android/launcher3/av;

    const/16 v26, 0x0

    const/4 v6, 0x1

    if-eqz v0, :cond_10

    .line 3436
    move-object v15, v7

    check-cast v15, Lcom/android/launcher3/av;

    .line 3439
    iget v0, v15, Lcom/android/launcher3/av;->ze:I

    if-ne v0, v6, :cond_5

    .line 3440
    aget v1, p1, v26

    aget v2, p1, v6

    iget-object v11, v10, Lcom/android/launcher3/Workspace;->KC:[I

    move-object/from16 v0, p0

    move-object/from16 v5, p2

    move-object/from16 v27, v15

    const/4 v15, 0x1

    move-object v6, v11

    invoke-virtual/range {v0 .. v6}, Lcom/android/launcher3/Workspace;->a(IIIILcom/android/launcher3/CellLayout;[I)[I

    move-result-object v0

    iput-object v0, v10, Lcom/android/launcher3/Workspace;->KC:[I

    .line 3442
    iget-object v0, v10, Lcom/android/launcher3/Workspace;->KO:[F

    aget v0, v0, v26

    iget-object v1, v10, Lcom/android/launcher3/Workspace;->KO:[F

    aget v1, v1, v15

    iget-object v2, v10, Lcom/android/launcher3/Workspace;->KC:[I

    invoke-virtual {v9, v0, v1, v2}, Lcom/android/launcher3/CellLayout;->a(FF[I)F

    move-result v6

    .line 3444
    iget-object v1, v8, Lcom/android/launcher3/m$a;->wl:Lcom/android/launcher3/aa;

    iget-object v3, v10, Lcom/android/launcher3/Workspace;->KC:[I

    const/4 v5, 0x1

    move-object/from16 v0, p0

    move-object/from16 v2, p2

    move v4, v6

    invoke-virtual/range {v0 .. v5}, Lcom/android/launcher3/Workspace;->a(Lcom/android/launcher3/aa;Lcom/android/launcher3/CellLayout;[IFZ)Z

    move-result v0

    if-nez v0, :cond_4

    iget-object v0, v8, Lcom/android/launcher3/m$a;->wl:Lcom/android/launcher3/aa;

    iget-object v1, v10, Lcom/android/launcher3/Workspace;->KC:[I

    .line 3445
    invoke-virtual {v10, v0, v9, v1, v6}, Lcom/android/launcher3/Workspace;->a(Lcom/android/launcher3/aa;Lcom/android/launcher3/CellLayout;[IF)Z

    move-result v0

    if-eqz v0, :cond_6

    :cond_4
    const/4 v0, 0x0

    goto :goto_2

    :cond_5
    move-object/from16 v27, v15

    const/4 v15, 0x1

    :cond_6
    const/4 v0, 0x1

    .line 3451
    :goto_2
    iget-object v5, v8, Lcom/android/launcher3/m$a;->wl:Lcom/android/launcher3/aa;

    if-eqz v0, :cond_a

    .line 3454
    iget v0, v5, Lcom/android/launcher3/aa;->spanX:I

    .line 3455
    iget v1, v5, Lcom/android/launcher3/aa;->spanY:I

    .line 3456
    iget v2, v5, Lcom/android/launcher3/aa;->zf:I

    if-lez v2, :cond_7

    iget v2, v5, Lcom/android/launcher3/aa;->zg:I

    if-lez v2, :cond_7

    .line 3457
    iget v0, v5, Lcom/android/launcher3/aa;->zf:I

    .line 3458
    iget v1, v5, Lcom/android/launcher3/aa;->zg:I

    :cond_7
    const/4 v2, 0x2

    .line 3460
    new-array v2, v2, [I

    .line 3461
    iget-object v3, v10, Lcom/android/launcher3/Workspace;->KO:[F

    aget v3, v3, v26

    float-to-int v3, v3

    iget-object v4, v10, Lcom/android/launcher3/Workspace;->KO:[F

    aget v4, v4, v15

    float-to-int v4, v4

    iget v6, v7, Lcom/android/launcher3/aa;->spanX:I

    iget v11, v7, Lcom/android/launcher3/aa;->spanY:I

    const/16 v18, 0x0

    move-object/from16 v28, v7

    iget-object v7, v10, Lcom/android/launcher3/Workspace;->KC:[I

    const/16 v21, 0x3

    move/from16 v17, v11

    move-object/from16 v11, p2

    move-object/from16 v22, v12

    move v12, v3

    move-wide/from16 v29, v13

    move v13, v4

    move v14, v0

    move-object/from16 v3, v27

    const/4 v4, 0x1

    move v15, v1

    move/from16 v16, v6

    move-object/from16 v19, v7

    move-object/from16 v20, v2

    invoke-virtual/range {v11 .. v21}, Lcom/android/launcher3/CellLayout;->a(IIIIIILandroid/view/View;[I[II)[I

    move-result-object v0

    iput-object v0, v10, Lcom/android/launcher3/Workspace;->KC:[I

    .line 3465
    aget v0, v2, v26

    iget v1, v5, Lcom/android/launcher3/aa;->spanX:I

    if-ne v0, v1, :cond_9

    aget v0, v2, v4

    iget v1, v5, Lcom/android/launcher3/aa;->spanY:I

    if-eq v0, v1, :cond_8

    goto :goto_3

    :cond_8
    const/4 v0, 0x0

    goto :goto_4

    :cond_9
    :goto_3
    const/4 v0, 0x1

    .line 3468
    :goto_4
    aget v1, v2, v26

    iput v1, v5, Lcom/android/launcher3/aa;->spanX:I

    .line 3469
    aget v1, v2, v4

    iput v1, v5, Lcom/android/launcher3/aa;->spanY:I

    move v11, v0

    goto :goto_5

    :cond_a
    move-object/from16 v28, v7

    move-object/from16 v22, v12

    move-wide/from16 v29, v13

    move-object/from16 v3, v27

    const/4 v4, 0x1

    const/4 v11, 0x0

    .line 3472
    :goto_5
    new-instance v12, Lcom/android/launcher3/Workspace$3;

    move-object v0, v12

    move-object/from16 v1, p0

    move-object v2, v3

    move-object v13, v3

    const/4 v14, 0x1

    move-wide/from16 v3, v24

    move-object v15, v5

    move-wide/from16 v5, v29

    move-object/from16 v31, v28

    move-object v7, v15

    invoke-direct/range {v0 .. v7}, Lcom/android/launcher3/Workspace$3;-><init>(Lcom/android/launcher3/Workspace;Lcom/android/launcher3/av;JJLcom/android/launcher3/aa;)V

    .line 3486
    iget v0, v13, Lcom/android/launcher3/av;->ze:I

    const/4 v1, 0x4

    if-eq v0, v1, :cond_c

    iget v0, v13, Lcom/android/launcher3/av;->ze:I

    const/4 v1, 0x5

    if-ne v0, v1, :cond_b

    goto :goto_6

    :cond_b
    const/4 v0, 0x0

    goto :goto_7

    :cond_c
    :goto_6
    const/4 v0, 0x1

    :goto_7
    if-eqz v0, :cond_d

    .line 3489
    move-object v1, v13

    check-cast v1, Lcom/android/launcher3/widget/b;

    iget-object v1, v1, Lcom/android/launcher3/widget/b;->aoD:Landroid/appwidget/AppWidgetHostView;

    move-object v6, v1

    goto :goto_8

    :cond_d
    move-object/from16 v6, v22

    :goto_8
    if-eqz v6, :cond_e

    if-eqz v11, :cond_e

    .line 3493
    iget-object v1, v10, Lcom/android/launcher3/Workspace;->pD:Lcom/android/launcher3/Launcher;

    iget v2, v15, Lcom/android/launcher3/aa;->spanX:I

    iget v3, v15, Lcom/android/launcher3/aa;->spanY:I

    invoke-static {v6, v1, v2, v3}, Lcom/android/launcher3/AppWidgetResizeFrame;->a(Landroid/appwidget/AppWidgetHostView;Lcom/android/launcher3/Launcher;II)V

    :cond_e
    if-eqz v0, :cond_f

    .line 3498
    move-object v15, v13

    check-cast v15, Lcom/android/launcher3/widget/b;

    iget-object v0, v15, Lcom/android/launcher3/widget/b;->aoC:Lcom/android/launcher3/LauncherAppWidgetProviderInfo;

    if-eqz v0, :cond_f

    .line 3499
    invoke-virtual {v15}, Lcom/android/launcher3/widget/b;->pG()Lcom/android/launcher3/widget/WidgetAddFlowHandler;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/launcher3/widget/WidgetAddFlowHandler;->pH()Z

    move-result v0

    if-eqz v0, :cond_f

    const/4 v5, 0x1

    goto :goto_9

    :cond_f
    const/4 v5, 0x0

    .line 3502
    :goto_9
    iget-object v3, v8, Lcom/android/launcher3/m$a;->wk:Lcom/android/launcher3/dragndrop/DragView;

    const/4 v7, 0x1

    move-object/from16 v0, p0

    move-object/from16 v1, v31

    move-object/from16 v2, p2

    move-object v4, v12

    invoke-virtual/range {v0 .. v7}, Lcom/android/launcher3/Workspace;->a(Lcom/android/launcher3/aa;Lcom/android/launcher3/CellLayout;Lcom/android/launcher3/dragndrop/DragView;Ljava/lang/Runnable;ILandroid/view/View;Z)V

    goto/16 :goto_d

    :cond_10
    move-object v0, v7

    move-wide/from16 v29, v13

    const/4 v14, 0x1

    .line 3508
    iget v1, v0, Lcom/android/launcher3/aa;->ze:I

    const/4 v2, 0x6

    if-eq v1, v2, :cond_11

    packed-switch v1, :pswitch_data_0

    .line 3524
    new-instance v1, Ljava/lang/IllegalStateException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Unknown item type: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, v0, Lcom/android/launcher3/aa;->ze:I

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 3520
    :pswitch_0
    sget v1, Lcom/android/launcher3/ba$m;->folder_icon:I

    iget-object v2, v10, Lcom/android/launcher3/Workspace;->pD:Lcom/android/launcher3/Launcher;

    move-object v7, v0

    check-cast v7, Lcom/android/launcher3/q;

    invoke-static {v1, v2, v9, v7}, Lcom/android/launcher3/folder/FolderIcon;->a(ILcom/android/launcher3/Launcher;Landroid/view/ViewGroup;Lcom/android/launcher3/q;)Lcom/android/launcher3/folder/FolderIcon;

    move-result-object v1

    move-object v12, v0

    move-object v13, v1

    goto :goto_b

    .line 3512
    :cond_11
    :pswitch_1
    iget-wide v1, v0, Lcom/android/launcher3/aa;->tH:J

    const-wide/16 v5, -0x1

    cmp-long v7, v1, v5

    if-nez v7, :cond_12

    instance-of v1, v0, Lcom/android/launcher3/e;

    if-eqz v1, :cond_12

    .line 3514
    move-object v7, v0

    check-cast v7, Lcom/android/launcher3/e;

    invoke-virtual {v7}, Lcom/android/launcher3/e;->gI()Lcom/android/launcher3/bb;

    move-result-object v7

    .line 3515
    iput-object v7, v8, Lcom/android/launcher3/m$a;->wl:Lcom/android/launcher3/aa;

    goto :goto_a

    :cond_12
    move-object v7, v0

    .line 3517
    :goto_a
    iget-object v0, v10, Lcom/android/launcher3/Workspace;->pD:Lcom/android/launcher3/Launcher;

    move-object v1, v7

    check-cast v1, Lcom/android/launcher3/bb;

    invoke-virtual {v0, v9, v1}, Lcom/android/launcher3/Launcher;->a(Landroid/view/ViewGroup;Lcom/android/launcher3/bb;)Landroid/view/View;

    move-result-object v0

    move-object v13, v0

    move-object v12, v7

    :goto_b
    if-eqz p1, :cond_14

    .line 3530
    aget v1, p1, v26

    aget v2, p1, v14

    iget-object v6, v10, Lcom/android/launcher3/Workspace;->KC:[I

    move-object/from16 v0, p0

    move-object/from16 v5, p2

    invoke-virtual/range {v0 .. v6}, Lcom/android/launcher3/Workspace;->a(IIIILcom/android/launcher3/CellLayout;[I)[I

    move-result-object v0

    iput-object v0, v10, Lcom/android/launcher3/Workspace;->KC:[I

    .line 3532
    iget-object v0, v10, Lcom/android/launcher3/Workspace;->KO:[F

    aget v0, v0, v26

    iget-object v1, v10, Lcom/android/launcher3/Workspace;->KO:[F

    aget v1, v1, v14

    iget-object v2, v10, Lcom/android/launcher3/Workspace;->KC:[I

    invoke-virtual {v9, v0, v1, v2}, Lcom/android/launcher3/CellLayout;->a(FF[I)F

    move-result v16

    .line 3534
    iput-object v15, v8, Lcom/android/launcher3/m$a;->wp:Ljava/lang/Runnable;

    .line 3535
    iget-object v5, v10, Lcom/android/launcher3/Workspace;->KC:[I

    const/4 v7, 0x1

    iget-object v6, v8, Lcom/android/launcher3/m$a;->wk:Lcom/android/launcher3/dragndrop/DragView;

    iget-object v4, v8, Lcom/android/launcher3/m$a;->wp:Ljava/lang/Runnable;

    move-object/from16 v0, p0

    move-object v1, v13

    move-wide/from16 v2, v24

    move-object/from16 v17, v4

    move-object/from16 v4, p2

    move-object/from16 v18, v6

    move/from16 v6, v16

    move-object/from16 v8, v18

    move-object/from16 v9, v17

    invoke-virtual/range {v0 .. v9}, Lcom/android/launcher3/Workspace;->a(Landroid/view/View;JLcom/android/launcher3/CellLayout;[IFZLcom/android/launcher3/dragndrop/DragView;Ljava/lang/Runnable;)Z

    move-result v0

    if-eqz v0, :cond_13

    return-void

    .line 3539
    :cond_13
    iget-object v3, v10, Lcom/android/launcher3/Workspace;->KC:[I

    const/4 v6, 0x1

    move-object/from16 v0, p0

    move-object v1, v13

    move-object/from16 v2, p2

    move/from16 v4, v16

    move-object/from16 v5, p3

    invoke-virtual/range {v0 .. v6}, Lcom/android/launcher3/Workspace;->a(Landroid/view/View;Lcom/android/launcher3/CellLayout;[IFLcom/android/launcher3/m$a;Z)Z

    move-result v0

    if-eqz v0, :cond_14

    return-void

    :cond_14
    if-eqz p1, :cond_15

    .line 3547
    iget-object v0, v10, Lcom/android/launcher3/Workspace;->KO:[F

    aget v0, v0, v26

    float-to-int v0, v0

    iget-object v1, v10, Lcom/android/launcher3/Workspace;->KO:[F

    aget v1, v1, v14

    float-to-int v1, v1

    const/4 v2, 0x1

    const/4 v3, 0x1

    const/16 v16, 0x1

    const/16 v17, 0x1

    const/16 v18, 0x0

    iget-object v4, v10, Lcom/android/launcher3/Workspace;->KC:[I

    const/16 v20, 0x0

    const/16 v21, 0x3

    move-object/from16 v11, p2

    move-object v7, v12

    move v12, v0

    move-object v9, v13

    move v13, v1

    const/4 v0, 0x1

    move v14, v2

    move-object v8, v15

    move v15, v3

    move-object/from16 v19, v4

    invoke-virtual/range {v11 .. v21}, Lcom/android/launcher3/CellLayout;->a(IIIIIILandroid/view/View;[I[II)[I

    move-result-object v1

    iput-object v1, v10, Lcom/android/launcher3/Workspace;->KC:[I

    goto :goto_c

    :cond_15
    move-object v7, v12

    move-object v9, v13

    move-object v8, v15

    const/4 v0, 0x1

    .line 3551
    iget-object v1, v10, Lcom/android/launcher3/Workspace;->KC:[I

    move-object/from16 v11, p2

    invoke-virtual {v11, v1, v0, v0}, Lcom/android/launcher3/CellLayout;->a([III)Z

    .line 3555
    :goto_c
    iget-object v1, v10, Lcom/android/launcher3/Workspace;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v1}, Lcom/android/launcher3/Launcher;->jz()Lcom/android/launcher3/model/j;

    move-result-object v16

    iget-object v1, v10, Lcom/android/launcher3/Workspace;->KC:[I

    aget v22, v1, v26

    iget-object v1, v10, Lcom/android/launcher3/Workspace;->KC:[I

    aget v23, v1, v0

    move-object/from16 v17, v7

    move-wide/from16 v18, v24

    move-wide/from16 v20, v29

    invoke-virtual/range {v16 .. v23}, Lcom/android/launcher3/model/j;->b(Lcom/android/launcher3/aa;JJII)V

    .line 3558
    iget-object v1, v10, Lcom/android/launcher3/Workspace;->KC:[I

    aget v6, v1, v26

    iget-object v1, v10, Lcom/android/launcher3/Workspace;->KC:[I

    aget v12, v1, v0

    iget v13, v7, Lcom/android/launcher3/aa;->spanX:I

    iget v14, v7, Lcom/android/launcher3/aa;->spanY:I

    move-object/from16 v0, p0

    move-object v1, v9

    move-wide/from16 v2, v24

    move-wide/from16 v4, v29

    move v7, v12

    move-object v12, v8

    move v8, v13

    move-object v13, v9

    move v9, v14

    invoke-virtual/range {v0 .. v9}, Lcom/android/launcher3/Workspace;->a(Landroid/view/View;JJIIII)V

    .line 3560
    invoke-virtual {v11, v13}, Lcom/android/launcher3/CellLayout;->a(Landroid/view/View;)V

    .line 3561
    invoke-virtual/range {p2 .. p2}, Lcom/android/launcher3/CellLayout;->getShortcutsAndWidgets()Lcom/android/launcher3/ShortcutAndWidgetContainer;

    move-result-object v0

    invoke-virtual {v0, v13}, Lcom/android/launcher3/ShortcutAndWidgetContainer;->A(Landroid/view/View;)V

    move-object/from16 v0, p3

    .line 3563
    iget-object v1, v0, Lcom/android/launcher3/m$a;->wk:Lcom/android/launcher3/dragndrop/DragView;

    if-eqz v1, :cond_16

    .line 3567
    invoke-virtual {v10, v11}, Lcom/android/launcher3/Workspace;->setFinalTransitionTransform(Lcom/android/launcher3/CellLayout;)V

    .line 3568
    iget-object v1, v10, Lcom/android/launcher3/Workspace;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v1}, Lcom/android/launcher3/Launcher;->jq()Lcom/android/launcher3/dragndrop/DragLayer;

    move-result-object v1

    iget-object v0, v0, Lcom/android/launcher3/m$a;->wk:Lcom/android/launcher3/dragndrop/DragView;

    invoke-virtual {v1, v0, v13, v12, v10}, Lcom/android/launcher3/dragndrop/DragLayer;->a(Lcom/android/launcher3/dragndrop/DragView;Landroid/view/View;Ljava/lang/Runnable;Landroid/view/View;)V

    .line 3570
    invoke-virtual {v10, v11}, Lcom/android/launcher3/Workspace;->d(Lcom/android/launcher3/CellLayout;)V

    :cond_16
    :goto_d
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private a([I[FLcom/android/launcher3/dragndrop/DragView;Lcom/android/launcher3/CellLayout;Lcom/android/launcher3/aa;[IZ)V
    .locals 14

    move-object v6, p0

    move-object v7, p1

    move-object/from16 v8, p4

    move-object/from16 v9, p5

    .line 3598
    iget v4, v9, Lcom/android/launcher3/aa;->spanX:I

    .line 3599
    iget v5, v9, Lcom/android/launcher3/aa;->spanY:I

    const/4 v10, 0x0

    .line 3601
    aget v2, p6, v10

    const/4 v11, 0x1

    aget v3, p6, v11

    move-object v0, p0

    move-object/from16 v1, p4

    invoke-virtual/range {v0 .. v5}, Lcom/android/launcher3/Workspace;->a(Lcom/android/launcher3/CellLayout;IIII)Landroid/graphics/Rect;

    move-result-object v0

    .line 3602
    iget v1, v9, Lcom/android/launcher3/aa;->ze:I

    const/4 v2, 0x4

    if-ne v1, v2, :cond_0

    .line 3603
    iget-object v1, v6, Lcom/android/launcher3/Workspace;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v1}, Lcom/android/launcher3/Launcher;->gT()Lcom/android/launcher3/k;

    move-result-object v1

    .line 3604
    iget-object v2, v1, Lcom/android/launcher3/k;->we:Landroid/graphics/PointF;

    iget v2, v2, Landroid/graphics/PointF;->x:F

    iget-object v1, v1, Lcom/android/launcher3/k;->we:Landroid/graphics/PointF;

    iget v1, v1, Landroid/graphics/PointF;->y:F

    invoke-static {v0, v2, v1}, Lcom/android/launcher3/bf;->a(Landroid/graphics/Rect;FF)F

    .line 3606
    :cond_0
    iget v1, v0, Landroid/graphics/Rect;->left:I

    aput v1, v7, v10

    .line 3607
    iget v1, v0, Landroid/graphics/Rect;->top:I

    aput v1, v7, v11

    .line 3609
    invoke-virtual {p0, v8}, Lcom/android/launcher3/Workspace;->setFinalTransitionTransform(Lcom/android/launcher3/CellLayout;)V

    .line 3610
    iget-object v1, v6, Lcom/android/launcher3/Workspace;->pD:Lcom/android/launcher3/Launcher;

    .line 3611
    invoke-virtual {v1}, Lcom/android/launcher3/Launcher;->jq()Lcom/android/launcher3/dragndrop/DragLayer;

    move-result-object v1

    invoke-virtual {v1, v8, p1, v11}, Lcom/android/launcher3/dragndrop/DragLayer;->a(Landroid/view/View;[IZ)F

    move-result v1

    .line 3612
    invoke-virtual {p0, v8}, Lcom/android/launcher3/Workspace;->d(Lcom/android/launcher3/CellLayout;)V

    const/high16 v2, 0x3f800000    # 1.0f

    const/high16 v3, 0x40000000    # 2.0f

    if-eqz p7, :cond_1

    .line 3615
    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v4

    int-to-float v4, v4

    mul-float v4, v4, v2

    invoke-virtual/range {p3 .. p3}, Lcom/android/launcher3/dragndrop/DragView;->getMeasuredWidth()I

    move-result v5

    int-to-float v5, v5

    div-float/2addr v4, v5

    .line 3616
    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v5

    int-to-float v5, v5

    mul-float v5, v5, v2

    invoke-virtual/range {p3 .. p3}, Lcom/android/launcher3/dragndrop/DragView;->getMeasuredHeight()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v5, v2

    .line 3620
    aget v2, v7, v10

    int-to-double v12, v2

    invoke-virtual/range {p3 .. p3}, Lcom/android/launcher3/dragndrop/DragView;->getMeasuredWidth()I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v9

    int-to-float v9, v9

    mul-float v9, v9, v1

    sub-float/2addr v2, v9

    div-float/2addr v2, v3

    float-to-double v10, v2

    .line 3621
    invoke-virtual/range {p4 .. p4}, Lcom/android/launcher3/CellLayout;->getUnusedHorizontalSpace()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v2, v3

    float-to-double v8, v2

    invoke-static {v8, v9}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v8

    invoke-static {v10, v11}, Ljava/lang/Double;->isNaN(D)Z

    sub-double/2addr v10, v8

    invoke-static {v12, v13}, Ljava/lang/Double;->isNaN(D)Z

    sub-double/2addr v12, v10

    double-to-int v2, v12

    const/4 v8, 0x0

    aput v2, v7, v8

    const/4 v2, 0x1

    .line 3622
    aget v8, v7, v2

    int-to-float v8, v8

    invoke-virtual/range {p3 .. p3}, Lcom/android/launcher3/dragndrop/DragView;->getMeasuredHeight()I

    move-result v9

    int-to-float v9, v9

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v0

    int-to-float v0, v0

    mul-float v0, v0, v1

    sub-float/2addr v9, v0

    div-float/2addr v9, v3

    sub-float/2addr v8, v9

    float-to-int v0, v8

    aput v0, v7, v2

    mul-float v4, v4, v1

    const/4 v0, 0x0

    .line 3623
    aput v4, p2, v0

    mul-float v5, v5, v1

    .line 3624
    aput v5, p2, v2

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    .line 3628
    invoke-virtual/range {p3 .. p3}, Lcom/android/launcher3/dragndrop/DragView;->getInitialScale()F

    move-result v4

    mul-float v4, v4, v1

    .line 3629
    aget v5, v7, v0

    int-to-float v5, v5

    sub-float v2, v4, v2

    invoke-virtual/range {p3 .. p3}, Lcom/android/launcher3/dragndrop/DragView;->getWidth()I

    move-result v8

    int-to-float v8, v8

    mul-float v8, v8, v2

    div-float/2addr v8, v3

    add-float/2addr v5, v8

    float-to-int v5, v5

    aput v5, v7, v0

    const/4 v5, 0x1

    .line 3630
    aget v8, v7, v5

    int-to-float v8, v8

    invoke-virtual/range {p3 .. p3}, Lcom/android/launcher3/dragndrop/DragView;->getHeight()I

    move-result v9

    int-to-float v9, v9

    mul-float v2, v2, v9

    div-float/2addr v2, v3

    add-float/2addr v8, v2

    float-to-int v2, v8

    aput v2, v7, v5

    .line 3631
    aput v4, p2, v5

    aput v4, p2, v0

    .line 3634
    invoke-virtual/range {p3 .. p3}, Lcom/android/launcher3/dragndrop/DragView;->getDragRegion()Landroid/graphics/Rect;

    move-result-object v2

    if-eqz v2, :cond_2

    .line 3636
    aget v3, v7, v0

    int-to-float v3, v3

    iget v4, v2, Landroid/graphics/Rect;->left:I

    int-to-float v4, v4

    mul-float v4, v4, v1

    add-float/2addr v3, v4

    float-to-int v3, v3

    aput v3, v7, v0

    const/4 v0, 0x1

    .line 3637
    aget v3, v7, v0

    int-to-float v3, v3

    iget v2, v2, Landroid/graphics/Rect;->top:I

    int-to-float v2, v2

    mul-float v1, v1, v2

    add-float/2addr v3, v1

    float-to-int v1, v3

    aput v1, v7, v0

    :cond_2
    :goto_0
    return-void
.end method

.method private static synthetic a(Lcom/android/launcher3/Workspace$c;Ljava/util/List;Lcom/android/launcher3/aa;Landroid/view/View;)Z
    .locals 0

    .line 4608
    invoke-interface {p0, p2, p3}, Lcom/android/launcher3/Workspace$c;->evaluate(Lcom/android/launcher3/aa;Landroid/view/View;)Z

    move-result p0

    if-eqz p0, :cond_0

    .line 4609
    new-instance p0, Landroid/support/v4/util/Pair;

    invoke-direct {p0, p2, p3}, Landroid/support/v4/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-interface {p1, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method private aB(I)Ljava/lang/String;
    .locals 7

    .line 4346
    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->nj()I

    move-result v0

    .line 4347
    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->getChildCount()I

    move-result v1

    sub-int/2addr v1, v0

    .line 4348
    iget-object v2, p0, Lcom/android/launcher3/Workspace;->Kw:Ljava/util/ArrayList;

    const-wide/16 v3, -0xc9

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->indexOf(Ljava/lang/Object;)I

    move-result v2

    const/4 v3, 0x1

    if-ltz v2, :cond_1

    if-le v1, v3, :cond_1

    if-ne p1, v2, :cond_0

    .line 4351
    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->getContext()Landroid/content/Context;

    move-result-object p1

    sget v0, Lcom/android/launcher3/ba$q;->workspace_new_page:I

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_0
    add-int/lit8 v1, v1, -0x1

    :cond_1
    if-nez v1, :cond_2

    .line 4357
    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->getContext()Landroid/content/Context;

    move-result-object p1

    sget v0, Lcom/android/launcher3/ba$q;->all_apps_home_button_label:I

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 4359
    :cond_2
    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->getContext()Landroid/content/Context;

    move-result-object v2

    sget v4, Lcom/android/launcher3/ba$q;->workspace_scroll_format:I

    const/4 v5, 0x2

    new-array v5, v5, [Ljava/lang/Object;

    const/4 v6, 0x0

    add-int/2addr p1, v3

    sub-int/2addr p1, v0

    .line 4360
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, v5, v6

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, v5, v3

    .line 4359
    invoke-virtual {v2, v4, v5}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private synthetic al(Landroid/content/Context;)V
    .locals 2

    .line 1713
    iget-boolean v0, p0, Lcom/android/launcher3/Workspace;->LZ:Z

    .line 1714
    invoke-static {p1}, Lcom/android/launcher3/ad;->U(Landroid/content/Context;)Lcom/android/launcher3/y;

    move-result-object p1

    if-nez v0, :cond_0

    .line 1716
    iget-object p1, p1, Lcom/android/launcher3/y;->yY:Landroid/graphics/Point;

    .line 1717
    iget-object v0, p0, Lcom/android/launcher3/Workspace;->Io:Landroid/app/WallpaperManager;

    iget v1, p1, Landroid/graphics/Point;->x:I

    iget p1, p1, Landroid/graphics/Point;->y:I

    invoke-virtual {v0, v1, p1}, Landroid/app/WallpaperManager;->suggestDesiredDimensions(II)V

    goto :goto_0

    .line 1720
    :cond_0
    iget-object p1, p1, Lcom/android/launcher3/y;->yX:Landroid/graphics/Point;

    .line 1721
    iget v0, p1, Landroid/graphics/Point;->x:I

    if-lez v0, :cond_1

    iget v0, p1, Landroid/graphics/Point;->y:I

    if-lez v0, :cond_1

    .line 1722
    iget-object v0, p0, Lcom/android/launcher3/Workspace;->Io:Landroid/app/WallpaperManager;

    iget v1, p1, Landroid/graphics/Point;->x:I

    iget p1, p1, Landroid/graphics/Point;->y:I

    invoke-virtual {v0, v1, p1}, Landroid/app/WallpaperManager;->suggestDesiredDimensions(II)V

    .line 1723
    new-instance p1, Lcom/android/launcher3/-$$Lambda$Workspace$vIVtJaO5Hyt8sEE_AEmsin-Jlko;

    invoke-direct {p1, p0}, Lcom/android/launcher3/-$$Lambda$Workspace$vIVtJaO5Hyt8sEE_AEmsin-Jlko;-><init>(Lcom/android/launcher3/Workspace;)V

    invoke-virtual {p0, p1}, Lcom/android/launcher3/Workspace;->post(Ljava/lang/Runnable;)Z

    :cond_1
    :goto_0
    return-void
.end method

.method private ax(Z)V
    .locals 2

    if-eqz p1, :cond_0

    .line 2900
    sget p1, Lcom/android/launcher3/ba$q;->hotseat_out_of_space:I

    goto :goto_0

    :cond_0
    sget p1, Lcom/android/launcher3/ba$q;->out_of_space:I

    .line 2901
    :goto_0
    iget-object v0, p0, Lcom/android/launcher3/Workspace;->pD:Lcom/android/launcher3/Launcher;

    iget-object v1, p0, Lcom/android/launcher3/Workspace;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v1, p1}, Lcom/android/launcher3/Launcher;->getString(I)Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x0

    invoke-static {v0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method private ay(Z)V
    .locals 1

    if-eqz p1, :cond_0

    .line 3059
    iget-object p1, p0, Lcom/android/launcher3/Workspace;->Ll:Lcom/android/launcher3/a;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/android/launcher3/a;->a(Lcom/android/launcher3/aq;)V

    .line 3060
    iget-object p1, p0, Lcom/android/launcher3/Workspace;->Ll:Lcom/android/launcher3/a;

    invoke-virtual {p1}, Lcom/android/launcher3/a;->gF()V

    :cond_0
    const/4 p1, -0x1

    .line 3062
    iput p1, p0, Lcom/android/launcher3/Workspace;->LG:I

    .line 3063
    iput p1, p0, Lcom/android/launcher3/Workspace;->LH:I

    return-void
.end method

.method static synthetic b(Lcom/android/launcher3/Workspace;)Lcom/android/launcher3/folder/f;
    .locals 0

    .line 114
    iget-object p0, p0, Lcom/android/launcher3/Workspace;->Lm:Lcom/android/launcher3/folder/f;

    return-object p0
.end method

.method private b([I)V
    .locals 4

    .line 2051
    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->nj()I

    move-result v0

    .line 2052
    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->getChildCount()I

    move-result v1

    const/4 v2, 0x1

    sub-int/2addr v1, v2

    .line 2053
    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->nF()Z

    move-result v3

    add-int/2addr v0, v3

    .line 2054
    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->getChildCount()I

    move-result v3

    sub-int/2addr v3, v2

    invoke-static {v0, v3}, Ljava/lang/Math;->min(II)I

    move-result v0

    const/4 v3, 0x0

    invoke-static {v3, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    aput v0, p1, v3

    .line 2055
    invoke-static {v3, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    aput v0, p1, v2

    return-void
.end method

.method private f(FI)V
    .locals 2

    .line 1650
    iget-object v0, p0, Lcom/android/launcher3/Workspace;->KW:[F

    aput p1, v0, p2

    .line 1651
    iget-object p1, p0, Lcom/android/launcher3/Workspace;->KW:[F

    const/4 p2, 0x0

    aget p1, p1, p2

    iget-object v0, p0, Lcom/android/launcher3/Workspace;->KW:[F

    const/4 v1, 0x1

    aget v0, v0, v1

    mul-float p1, p1, v0

    iget-object v0, p0, Lcom/android/launcher3/Workspace;->KW:[F

    const/4 v1, 0x2

    aget v0, v0, v1

    mul-float p1, p1, v0

    .line 1652
    iget-object v0, p0, Lcom/android/launcher3/Workspace;->KW:[F

    aget p2, v0, p2

    iget-object v0, p0, Lcom/android/launcher3/Workspace;->KW:[F

    aget v0, v0, v1

    mul-float p2, p2, v0

    .line 1654
    iget-object v0, p0, Lcom/android/launcher3/Workspace;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->ju()Lcom/android/launcher3/Hotseat;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/android/launcher3/Hotseat;->setAlpha(F)V

    .line 1655
    iget-object p1, p0, Lcom/android/launcher3/Workspace;->Gr:Lcom/android/launcher3/pageindicators/PageIndicator;

    invoke-virtual {p1, p2}, Lcom/android/launcher3/pageindicators/PageIndicator;->setAlpha(F)V

    return-void
.end method

.method private getDefaultPage()I
    .locals 5

    .line 601
    iget-object v0, p0, Lcom/android/launcher3/Workspace;->pD:Lcom/android/launcher3/Launcher;

    invoke-static {v0}, Lcom/android/launcher3/bf;->ak(Landroid/content/Context;)J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Lcom/android/launcher3/Workspace;->v(J)I

    move-result v0

    if-nez v0, :cond_0

    .line 602
    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->nF()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->getChildCount()I

    move-result v1

    if-lez v1, :cond_0

    const-string v1, "Launcher.Workspace"

    .line 603
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "getDefaultPage error homeId="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/android/launcher3/Workspace;->pD:Lcom/android/launcher3/Launcher;

    invoke-static {v3}, Lcom/android/launcher3/bf;->ak(Landroid/content/Context;)J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v3, ", defaultPage="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Ldef/bgl;->w(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x1

    return v0

    :cond_0
    return v0
.end method

.method private getNormalChildTop()I
    .locals 6

    .line 2165
    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_3

    .line 2167
    invoke-virtual {p0, v2}, Lcom/android/launcher3/Workspace;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    .line 2168
    instance-of v4, v3, Lcom/android/launcher3/CellLayout;

    if-nez v4, :cond_0

    goto :goto_1

    .line 2171
    :cond_0
    move-object v4, v3

    check-cast v4, Lcom/android/launcher3/CellLayout;

    .line 2172
    invoke-virtual {v4}, Lcom/android/launcher3/CellLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v5

    check-cast v5, Lcom/android/launcher3/PagedView$LayoutParams;

    .line 2173
    iget-boolean v5, v5, Lcom/android/launcher3/PagedView$LayoutParams;->GV:Z

    if-nez v5, :cond_1

    .line 2174
    invoke-virtual {v3}, Landroid/view/View;->getTop()I

    move-result v0

    return v0

    .line 2175
    :cond_1
    invoke-virtual {v4}, Lcom/android/launcher3/CellLayout;->getFixedPaddingTop()I

    move-result v5

    if-lez v5, :cond_2

    .line 2176
    invoke-virtual {v3}, Landroid/view/View;->getTop()I

    move-result v0

    invoke-virtual {v4}, Lcom/android/launcher3/CellLayout;->getFixedPaddingTop()I

    move-result v1

    add-int/2addr v0, v1

    return v0

    :cond_2
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_3
    return v1
.end method

.method public static synthetic lambda$oJ3fU2Ew1ErnrcVzfN4OLmxkACg(Lcom/android/launcher3/Workspace$c;Ljava/util/List;Lcom/android/launcher3/aa;Landroid/view/View;)Z
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/android/launcher3/Workspace;->a(Lcom/android/launcher3/Workspace$c;Ljava/util/List;Lcom/android/launcher3/aa;Landroid/view/View;)Z

    move-result p0

    return p0
.end method

.method public static synthetic lambda$pQBbMTHYTW4bAPR6tFReE07TYVg(Lcom/android/launcher3/Workspace;Landroid/content/Context;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/android/launcher3/Workspace;->al(Landroid/content/Context;)V

    return-void
.end method

.method public static synthetic lambda$vIVtJaO5Hyt8sEE_AEmsin-Jlko(Lcom/android/launcher3/Workspace;)V
    .locals 0

    invoke-direct {p0}, Lcom/android/launcher3/Workspace;->nI()V

    return-void
.end method

.method private mE()V
    .locals 2

    .line 612
    new-instance v0, Landroid/animation/LayoutTransition;

    invoke-direct {v0}, Landroid/animation/LayoutTransition;-><init>()V

    iput-object v0, p0, Lcom/android/launcher3/Workspace;->Kt:Landroid/animation/LayoutTransition;

    .line 613
    iget-object v0, p0, Lcom/android/launcher3/Workspace;->Kt:Landroid/animation/LayoutTransition;

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Landroid/animation/LayoutTransition;->enableTransitionType(I)V

    .line 614
    iget-object v0, p0, Lcom/android/launcher3/Workspace;->Kt:Landroid/animation/LayoutTransition;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/animation/LayoutTransition;->enableTransitionType(I)V

    .line 615
    iget-object v0, p0, Lcom/android/launcher3/Workspace;->Kt:Landroid/animation/LayoutTransition;

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Landroid/animation/LayoutTransition;->disableTransitionType(I)V

    .line 616
    iget-object v0, p0, Lcom/android/launcher3/Workspace;->Kt:Landroid/animation/LayoutTransition;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/animation/LayoutTransition;->disableTransitionType(I)V

    .line 617
    iget-object v0, p0, Lcom/android/launcher3/Workspace;->Kt:Landroid/animation/LayoutTransition;

    invoke-virtual {p0, v0}, Lcom/android/launcher3/Workspace;->setLayoutTransition(Landroid/animation/LayoutTransition;)V

    return-void
.end method

.method private mY()Z
    .locals 2

    .line 1468
    iget-object v0, p0, Lcom/android/launcher3/Workspace;->LP:Lcom/android/launcher3/Launcher$b;

    if-eqz v0, :cond_2

    iget-boolean v0, p0, Lcom/android/launcher3/Workspace;->mIsRtl:Z

    if-eqz v0, :cond_0

    .line 1469
    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->getUnboundedScrollX()I

    move-result v0

    iget v1, p0, Lcom/android/launcher3/Workspace;->FQ:I

    if-gt v0, v1, :cond_1

    :cond_0
    iget-boolean v0, p0, Lcom/android/launcher3/Workspace;->mIsRtl:Z

    if-nez v0, :cond_2

    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->getUnboundedScrollX()I

    move-result v0

    if-gez v0, :cond_2

    :cond_1
    const/4 v0, 0x1

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private mZ()V
    .locals 3

    .line 1505
    iget-object v0, p0, Lcom/android/launcher3/Workspace;->Gr:Lcom/android/launcher3/pageindicators/PageIndicator;

    if-eqz v0, :cond_1

    .line 1506
    iget-boolean v0, p0, Lcom/android/launcher3/Workspace;->Ma:Z

    if-nez v0, :cond_0

    .line 1507
    iget-object v0, p0, Lcom/android/launcher3/Workspace;->Gr:Lcom/android/launcher3/pageindicators/PageIndicator;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/android/launcher3/pageindicators/PageIndicator;->setAnimateEnable(Z)V

    .line 1509
    :cond_0
    iget-object v0, p0, Lcom/android/launcher3/Workspace;->Gr:Lcom/android/launcher3/pageindicators/PageIndicator;

    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->getScrollX()I

    move-result v1

    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->lI()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Lcom/android/launcher3/pageindicators/PageIndicator;->setScroll(II)V

    .line 1510
    iget-boolean v0, p0, Lcom/android/launcher3/Workspace;->Ma:Z

    if-nez v0, :cond_1

    const/4 v0, 0x1

    .line 1511
    iput-boolean v0, p0, Lcom/android/launcher3/Workspace;->Ma:Z

    .line 1512
    iget-object v1, p0, Lcom/android/launcher3/Workspace;->Gr:Lcom/android/launcher3/pageindicators/PageIndicator;

    invoke-virtual {v1, v0}, Lcom/android/launcher3/pageindicators/PageIndicator;->setAnimateEnable(Z)V

    :cond_1
    return-void
.end method

.method private nA()V
    .locals 1

    .line 3050
    iget-object v0, p0, Lcom/android/launcher3/Workspace;->Ln:Lcom/android/launcher3/folder/FolderIcon;

    if-eqz v0, :cond_0

    .line 3051
    iget-object v0, p0, Lcom/android/launcher3/Workspace;->Ln:Lcom/android/launcher3/folder/FolderIcon;

    invoke-virtual {v0}, Lcom/android/launcher3/folder/FolderIcon;->hI()V

    const/4 v0, 0x0

    .line 3052
    iput-object v0, p0, Lcom/android/launcher3/Workspace;->Ln:Lcom/android/launcher3/folder/FolderIcon;

    :cond_0
    return-void
.end method

.method private synthetic nI()V
    .locals 1

    .line 1723
    iget-object v0, p0, Lcom/android/launcher3/Workspace;->Le:Lcom/android/launcher3/util/ai;

    invoke-virtual {v0}, Lcom/android/launcher3/util/ai;->tm()V

    return-void
.end method

.method private nb()V
    .locals 3

    .line 1731
    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "settings_key_enable_scroll_wallpaper"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Lcom/mimikko/common/utils/h;->a(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/launcher3/Workspace;->LZ:Z

    return-void
.end method

.method private nh()V
    .locals 5

    .line 1806
    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->nm()Z

    move-result v0

    if-nez v0, :cond_3

    iget-boolean v0, p0, Lcom/android/launcher3/Workspace;->KY:Z

    if-nez v0, :cond_3

    .line 1807
    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->getScrollX()I

    move-result v0

    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->getViewportWidth()I

    move-result v1

    div-int/lit8 v1, v1, 0x2

    add-int/2addr v0, v1

    .line 1808
    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->nj()I

    move-result v1

    :goto_0
    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->getChildCount()I

    move-result v2

    if-ge v1, v2, :cond_3

    .line 1809
    invoke-virtual {p0, v1}, Lcom/android/launcher3/Workspace;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Lcom/android/launcher3/CellLayout;

    if-eqz v2, :cond_2

    .line 1811
    invoke-virtual {p0, v0, v2, v1}, Lcom/android/launcher3/Workspace;->a(ILandroid/view/View;I)F

    move-result v3

    const/high16 v4, 0x3f800000    # 1.0f

    .line 1812
    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v3

    sub-float/2addr v4, v3

    .line 1813
    iget-boolean v3, p0, Lcom/android/launcher3/Workspace;->Ld:Z

    if-eqz v3, :cond_0

    .line 1814
    invoke-virtual {v2}, Lcom/android/launcher3/CellLayout;->getShortcutsAndWidgets()Lcom/android/launcher3/ShortcutAndWidgetContainer;

    move-result-object v2

    invoke-virtual {v2, v4}, Lcom/android/launcher3/ShortcutAndWidgetContainer;->setAlpha(F)V

    goto :goto_2

    .line 1817
    :cond_0
    invoke-virtual {v2}, Lcom/android/launcher3/CellLayout;->getShortcutsAndWidgets()Lcom/android/launcher3/ShortcutAndWidgetContainer;

    move-result-object v2

    const/4 v3, 0x0

    cmpl-float v3, v4, v3

    if-lez v3, :cond_1

    const/4 v3, 0x0

    goto :goto_1

    :cond_1
    const/4 v3, 0x4

    :goto_1
    invoke-virtual {v2, v3}, Lcom/android/launcher3/ShortcutAndWidgetContainer;->setImportantForAccessibility(I)V

    :cond_2
    :goto_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_3
    return-void
.end method

.method private nl()V
    .locals 6

    .line 1841
    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->ni()Z

    move-result v0

    const-wide/16 v1, -0x12d

    const/4 v3, 0x0

    if-eqz v0, :cond_1

    .line 1842
    iget-object v0, p0, Lcom/android/launcher3/Workspace;->Kw:Ljava/util/ArrayList;

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->indexOf(Ljava/lang/Object;)I

    move-result v0

    .line 1844
    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->getScrollX()I

    move-result v4

    invoke-virtual {p0, v0}, Lcom/android/launcher3/Workspace;->am(I)I

    move-result v5

    sub-int/2addr v4, v5

    .line 1845
    invoke-virtual {p0, v0}, Lcom/android/launcher3/Workspace;->an(I)I

    move-result v5

    sub-int/2addr v4, v5

    add-int/lit8 v5, v0, 0x1

    .line 1846
    invoke-virtual {p0, v5}, Lcom/android/launcher3/Workspace;->am(I)I

    move-result v5

    invoke-virtual {p0, v0}, Lcom/android/launcher3/Workspace;->am(I)I

    move-result v0

    sub-int/2addr v5, v0

    int-to-float v0, v5

    int-to-float v4, v4

    sub-float v4, v0, v4

    div-float v0, v4, v0

    .line 1850
    iget-boolean v5, p0, Lcom/android/launcher3/Workspace;->mIsRtl:Z

    if-eqz v5, :cond_0

    .line 1851
    invoke-static {v3, v4}, Ljava/lang/Math;->min(FF)F

    move-result v4

    goto :goto_0

    .line 1853
    :cond_0
    invoke-static {v3, v4}, Ljava/lang/Math;->max(FF)F

    move-result v4

    .line 1855
    :goto_0
    invoke-static {v3, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    goto :goto_1

    :cond_1
    const/4 v0, 0x0

    const/4 v4, 0x0

    .line 1858
    :goto_1
    iget v5, p0, Lcom/android/launcher3/Workspace;->KH:F

    invoke-static {v0, v5}, Ljava/lang/Float;->compare(FF)I

    move-result v5

    if-nez v5, :cond_2

    return-void

    .line 1861
    :cond_2
    iget-object v5, p0, Lcom/android/launcher3/Workspace;->Kv:Lcom/android/launcher3/util/n;

    invoke-virtual {v5, v1, v2}, Lcom/android/launcher3/util/n;->get(J)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/launcher3/CellLayout;

    cmpl-float v2, v0, v3

    if-lez v2, :cond_3

    .line 1862
    invoke-virtual {v1}, Lcom/android/launcher3/CellLayout;->getVisibility()I

    move-result v2

    if-eqz v2, :cond_3

    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->nm()Z

    move-result v2

    if-nez v2, :cond_3

    const/4 v2, 0x0

    .line 1863
    invoke-virtual {v1, v2}, Lcom/android/launcher3/CellLayout;->setVisibility(I)V

    .line 1866
    :cond_3
    iput v0, p0, Lcom/android/launcher3/Workspace;->KH:F

    .line 1870
    iget-object v1, p0, Lcom/android/launcher3/Workspace;->KX:Lcom/android/launcher3/Workspace$State;

    sget-object v2, Lcom/android/launcher3/Workspace$State;->NORMAL:Lcom/android/launcher3/Workspace$State;

    if-ne v1, v2, :cond_5

    .line 1871
    iget-object v1, p0, Lcom/android/launcher3/Workspace;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v1}, Lcom/android/launcher3/Launcher;->jq()Lcom/android/launcher3/dragndrop/DragLayer;

    move-result-object v1

    const/high16 v2, 0x3f800000    # 1.0f

    cmpl-float v2, v0, v2

    if-nez v2, :cond_4

    goto :goto_2

    :cond_4
    const v2, 0x3f4ccccd    # 0.8f

    mul-float v3, v0, v2

    :goto_2
    invoke-virtual {v1, v3}, Lcom/android/launcher3/dragndrop/DragLayer;->setBackgroundAlpha(F)V

    .line 1874
    :cond_5
    iget-object v1, p0, Lcom/android/launcher3/Workspace;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v1}, Lcom/android/launcher3/Launcher;->ju()Lcom/android/launcher3/Hotseat;

    move-result-object v1

    if-eqz v1, :cond_6

    .line 1875
    iget-object v1, p0, Lcom/android/launcher3/Workspace;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v1}, Lcom/android/launcher3/Launcher;->ju()Lcom/android/launcher3/Hotseat;

    move-result-object v1

    invoke-virtual {v1, v4}, Lcom/android/launcher3/Hotseat;->setTranslationX(F)V

    .line 1878
    :cond_6
    iget-object v1, p0, Lcom/android/launcher3/Workspace;->Gr:Lcom/android/launcher3/pageindicators/PageIndicator;

    if-eqz v1, :cond_7

    .line 1879
    iget-object v1, p0, Lcom/android/launcher3/Workspace;->Gr:Lcom/android/launcher3/pageindicators/PageIndicator;

    invoke-virtual {v1, v4}, Lcom/android/launcher3/pageindicators/PageIndicator;->setTranslationX(F)V

    .line 1882
    :cond_7
    iget-object v1, p0, Lcom/android/launcher3/Workspace;->KF:Lcom/android/launcher3/Launcher$a;

    if-eqz v1, :cond_8

    .line 1883
    iget-object v1, p0, Lcom/android/launcher3/Workspace;->KF:Lcom/android/launcher3/Launcher$a;

    invoke-interface {v1, v0}, Lcom/android/launcher3/Launcher$a;->p(F)V

    :cond_8
    return-void
.end method

.method private no()V
    .locals 10

    .line 1958
    iget-boolean v0, p0, Lcom/android/launcher3/Workspace;->La:Z

    if-eqz v0, :cond_8

    .line 1959
    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->getChildCount()I

    move-result v0

    .line 1961
    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->getViewportOffsetX()I

    move-result v1

    int-to-float v1, v1

    .line 1962
    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->getViewportWidth()I

    move-result v2

    int-to-float v2, v2

    add-float/2addr v2, v1

    .line 1963
    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->getScaleX()F

    move-result v3

    const/high16 v4, 0x3f800000    # 1.0f

    cmpg-float v4, v3, v4

    if-gez v4, :cond_0

    const/4 v4, 0x0

    cmpl-float v4, v3, v4

    if-lez v4, :cond_0

    .line 1965
    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->getMeasuredWidth()I

    move-result v4

    div-int/lit8 v4, v4, 0x2

    int-to-float v4, v4

    sub-float v1, v4, v1

    div-float/2addr v1, v3

    sub-float v1, v4, v1

    sub-float/2addr v2, v4

    div-float/2addr v2, v3

    add-float/2addr v2, v4

    .line 1972
    :cond_0
    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->nj()I

    move-result v3

    const/4 v4, -0x1

    const/4 v5, -0x1

    const/4 v6, -0x1

    :goto_0
    if-ge v3, v0, :cond_3

    .line 1973
    invoke-virtual {p0, v3}, Lcom/android/launcher3/Workspace;->ah(I)Landroid/view/View;

    move-result-object v7

    .line 1975
    invoke-virtual {v7}, Landroid/view/View;->getLeft()I

    move-result v8

    int-to-float v8, v8

    invoke-virtual {v7}, Landroid/view/View;->getTranslationX()F

    move-result v9

    add-float/2addr v8, v9

    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->getScrollX()I

    move-result v9

    int-to-float v9, v9

    sub-float/2addr v8, v9

    cmpg-float v9, v8, v2

    if-gtz v9, :cond_2

    .line 1976
    invoke-virtual {v7}, Landroid/view/View;->getMeasuredWidth()I

    move-result v7

    int-to-float v7, v7

    add-float/2addr v8, v7

    cmpl-float v7, v8, v1

    if-ltz v7, :cond_2

    if-ne v6, v4, :cond_1

    move v6, v3

    :cond_1
    move v5, v3

    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 1983
    :cond_3
    iget-boolean v1, p0, Lcom/android/launcher3/Workspace;->LV:Z

    const/4 v2, 0x1

    if-eqz v1, :cond_4

    .line 1985
    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->getCurrentPage()I

    move-result v1

    sub-int/2addr v1, v2

    .line 1986
    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->nj()I

    move-result v3

    .line 1985
    invoke-static {v1, v3, v5}, Lcom/android/launcher3/bf;->c(III)I

    move-result v6

    .line 1987
    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->getCurrentPage()I

    move-result v1

    add-int/2addr v1, v2

    .line 1988
    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->getPageCount()I

    move-result v3

    sub-int/2addr v3, v2

    .line 1987
    invoke-static {v1, v6, v3}, Lcom/android/launcher3/bf;->c(III)I

    move-result v5

    :cond_4
    if-ne v6, v5, :cond_6

    add-int/lit8 v1, v0, -0x1

    if-ge v5, v1, :cond_5

    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    :cond_5
    if-lez v6, :cond_6

    add-int/lit8 v6, v6, -0x1

    .line 2000
    :cond_6
    :goto_1
    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->nj()I

    move-result v1

    :goto_2
    if-ge v1, v0, :cond_8

    .line 2001
    invoke-virtual {p0, v1}, Lcom/android/launcher3/Workspace;->ah(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Lcom/android/launcher3/CellLayout;

    if-gt v6, v1, :cond_7

    if-gt v1, v5, :cond_7

    const/4 v4, 0x1

    goto :goto_3

    :cond_7
    const/4 v4, 0x0

    .line 2004
    :goto_3
    invoke-virtual {v3, v4}, Lcom/android/launcher3/CellLayout;->U(Z)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_8
    return-void
.end method

.method private ny()Z
    .locals 2

    .line 2441
    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->mV()Z

    move-result v0

    if-eqz v0, :cond_0

    iget v0, p0, Lcom/android/launcher3/Workspace;->LL:F

    const/high16 v1, 0x3e800000    # 0.25f

    cmpl-float v0, v0, v1

    if-lez v0, :cond_1

    .line 2442
    :cond_0
    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->nn()Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private nz()V
    .locals 2

    .line 3042
    iget-object v0, p0, Lcom/android/launcher3/Workspace;->Lm:Lcom/android/launcher3/folder/f;

    if-eqz v0, :cond_0

    .line 3043
    iget-object v0, p0, Lcom/android/launcher3/Workspace;->Lm:Lcom/android/launcher3/folder/f;

    invoke-virtual {v0}, Lcom/android/launcher3/folder/f;->qL()V

    .line 3045
    :cond_0
    iget-object v0, p0, Lcom/android/launcher3/Workspace;->Lk:Lcom/android/launcher3/a;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/android/launcher3/a;->a(Lcom/android/launcher3/aq;)V

    .line 3046
    iget-object v0, p0, Lcom/android/launcher3/Workspace;->Lk:Lcom/android/launcher3/a;

    invoke-virtual {v0}, Lcom/android/launcher3/a;->gF()V

    return-void
.end method


# virtual methods
.method protected A(F)V
    .locals 6

    const/4 v0, 0x0

    const/4 v1, 0x1

    const/4 v2, 0x0

    cmpg-float v3, p1, v2

    if-gtz v3, :cond_0

    .line 1519
    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->ni()Z

    move-result v3

    if-eqz v3, :cond_1

    iget-boolean v3, p0, Lcom/android/launcher3/Workspace;->mIsRtl:Z

    if-nez v3, :cond_1

    :cond_0
    cmpl-float v3, p1, v2

    if-ltz v3, :cond_2

    .line 1520
    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->ni()Z

    move-result v3

    if-eqz v3, :cond_1

    iget-boolean v3, p0, Lcom/android/launcher3/Workspace;->mIsRtl:Z

    if-nez v3, :cond_2

    :cond_1
    const/4 v3, 0x1

    goto :goto_0

    :cond_2
    const/4 v3, 0x0

    .line 1522
    :goto_0
    iget-object v4, p0, Lcom/android/launcher3/Workspace;->LP:Lcom/android/launcher3/Launcher$b;

    if-eqz v4, :cond_5

    cmpg-float v4, p1, v2

    if-gtz v4, :cond_3

    iget-boolean v4, p0, Lcom/android/launcher3/Workspace;->mIsRtl:Z

    if-eqz v4, :cond_4

    :cond_3
    cmpl-float v4, p1, v2

    if-ltz v4, :cond_5

    iget-boolean v4, p0, Lcom/android/launcher3/Workspace;->mIsRtl:Z

    if-eqz v4, :cond_5

    :cond_4
    const/4 v4, 0x1

    goto :goto_1

    :cond_5
    const/4 v4, 0x0

    .line 1525
    :goto_1
    iget-object v5, p0, Lcom/android/launcher3/Workspace;->LP:Lcom/android/launcher3/Launcher$b;

    if-eqz v5, :cond_8

    iget v5, p0, Lcom/android/launcher3/Workspace;->LS:F

    cmpl-float v5, v5, v2

    if-eqz v5, :cond_8

    cmpl-float v5, p1, v2

    if-ltz v5, :cond_6

    iget-boolean v5, p0, Lcom/android/launcher3/Workspace;->mIsRtl:Z

    if-eqz v5, :cond_7

    :cond_6
    cmpg-float v5, p1, v2

    if-gtz v5, :cond_8

    iget-boolean v5, p0, Lcom/android/launcher3/Workspace;->mIsRtl:Z

    if-eqz v5, :cond_8

    :cond_7
    const/4 v0, 0x1

    :cond_8
    if-eqz v4, :cond_a

    .line 1529
    iget-boolean v3, p0, Lcom/android/launcher3/Workspace;->LR:Z

    if-nez v3, :cond_9

    iget-boolean v3, p0, Lcom/android/launcher3/Workspace;->LQ:Z

    if-eqz v3, :cond_9

    .line 1530
    iput-boolean v1, p0, Lcom/android/launcher3/Workspace;->LR:Z

    .line 1531
    iget-object v1, p0, Lcom/android/launcher3/Workspace;->LP:Lcom/android/launcher3/Launcher$b;

    invoke-interface {v1}, Lcom/android/launcher3/Launcher$b;->kq()V

    .line 1534
    :cond_9
    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->getViewportWidth()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr p1, v1

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    iput p1, p0, Lcom/android/launcher3/Workspace;->LS:F

    .line 1535
    iget-object p1, p0, Lcom/android/launcher3/Workspace;->LP:Lcom/android/launcher3/Launcher$b;

    iget v1, p0, Lcom/android/launcher3/Workspace;->LS:F

    iget-boolean v3, p0, Lcom/android/launcher3/Workspace;->mIsRtl:Z

    invoke-interface {p1, v1, v3}, Lcom/android/launcher3/Launcher$b;->a(FZ)V

    goto :goto_2

    :cond_a
    if-eqz v3, :cond_b

    .line 1537
    invoke-virtual {p0, p1}, Lcom/android/launcher3/Workspace;->w(F)V

    :cond_b
    :goto_2
    if-eqz v0, :cond_c

    .line 1541
    iget-object p1, p0, Lcom/android/launcher3/Workspace;->LP:Lcom/android/launcher3/Launcher$b;

    iget-boolean v0, p0, Lcom/android/launcher3/Workspace;->mIsRtl:Z

    invoke-interface {p1, v2, v0}, Lcom/android/launcher3/Launcher$b;->a(FZ)V

    :cond_c
    return-void
.end method

.method protected B(F)V
    .locals 0

    .line 1456
    invoke-super {p0, p1}, Lcom/android/launcher3/PagedView;->B(F)V

    return-void
.end method

.method public B(Landroid/view/View;)V
    .locals 0

    return-void
.end method

.method public D(Landroid/view/View;)V
    .locals 5

    .line 2885
    iget-object v0, p0, Lcom/android/launcher3/Workspace;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v0, p1}, Lcom/android/launcher3/Launcher;->k(Landroid/view/View;)Z

    move-result p1

    const/4 v0, 0x0

    if-eqz p1, :cond_1

    .line 2886
    iget-object p1, p0, Lcom/android/launcher3/Workspace;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {p1}, Lcom/android/launcher3/Launcher;->ju()Lcom/android/launcher3/Hotseat;

    move-result-object p1

    .line 2887
    iget-object v1, p0, Lcom/android/launcher3/Workspace;->KC:[I

    const/4 v2, 0x1

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/android/launcher3/Workspace;->pD:Lcom/android/launcher3/Launcher;

    .line 2888
    invoke-virtual {v1}, Lcom/android/launcher3/Launcher;->gT()Lcom/android/launcher3/k;

    move-result-object v1

    iget-object v1, v1, Lcom/android/launcher3/k;->uT:Lcom/android/launcher3/y;

    iget-object v3, p0, Lcom/android/launcher3/Workspace;->KC:[I

    aget v3, v3, v0

    iget-object v4, p0, Lcom/android/launcher3/Workspace;->KC:[I

    aget v4, v4, v2

    .line 2889
    invoke-virtual {p1, v3, v4}, Lcom/android/launcher3/Hotseat;->p(II)I

    move-result p1

    .line 2888
    invoke-virtual {v1, p1}, Lcom/android/launcher3/y;->Z(I)Z

    move-result p1

    if-nez p1, :cond_0

    const/4 v0, 0x1

    :cond_0
    if-nez v0, :cond_2

    .line 2892
    invoke-direct {p0, v2}, Lcom/android/launcher3/Workspace;->ax(Z)V

    goto :goto_0

    .line 2895
    :cond_1
    invoke-direct {p0, v0}, Lcom/android/launcher3/Workspace;->ax(Z)V

    :cond_2
    :goto_0
    return-void
.end method

.method public E(F)V
    .locals 8

    const/high16 v0, 0x3f800000    # 1.0f

    .line 1559
    invoke-static {p1, v0}, Ljava/lang/Float;->compare(FF)I

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/4 v4, 0x3

    const/4 v5, 0x0

    if-nez v1, :cond_1

    .line 1560
    iget-boolean v1, p0, Lcom/android/launcher3/Workspace;->LU:Z

    if-nez v1, :cond_0

    .line 1561
    iget-object v1, p0, Lcom/android/launcher3/Workspace;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v1}, Lcom/android/launcher3/Launcher;->gV()Ldef/he;

    move-result-object v1

    invoke-virtual {v1, v4, v4, v3, v2}, Ldef/he;->c(IIII)V

    .line 1564
    :cond_0
    iput-boolean v3, p0, Lcom/android/launcher3/Workspace;->LU:Z

    goto :goto_0

    .line 1565
    :cond_1
    invoke-static {p1, v5}, Ljava/lang/Float;->compare(FF)I

    move-result v1

    if-nez v1, :cond_3

    .line 1566
    iget-boolean v1, p0, Lcom/android/launcher3/Workspace;->LU:Z

    if-eqz v1, :cond_2

    .line 1567
    iget-object v1, p0, Lcom/android/launcher3/Workspace;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v1}, Lcom/android/launcher3/Launcher;->gV()Ldef/he;

    move-result-object v1

    const/4 v6, 0x4

    const/4 v7, -0x1

    invoke-virtual {v1, v4, v6, v3, v7}, Ldef/he;->c(IIII)V

    .line 1570
    :cond_2
    iput-boolean v2, p0, Lcom/android/launcher3/Workspace;->LU:Z

    :cond_3
    :goto_0
    sub-float/2addr p1, v5

    .line 1575
    invoke-static {p1, v5}, Ljava/lang/Math;->max(FF)F

    move-result p1

    div-float/2addr p1, v0

    .line 1576
    invoke-static {v0, p1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    .line 1578
    iget-object v1, p0, Lcom/android/launcher3/Workspace;->Mb:Landroid/view/animation/Interpolator;

    invoke-interface {v1, p1}, Landroid/view/animation/Interpolator;->getInterpolation(F)F

    move-result v1

    sub-float v1, v0, v1

    .line 1579
    iget-object v2, p0, Lcom/android/launcher3/Workspace;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v2}, Lcom/android/launcher3/Launcher;->jq()Lcom/android/launcher3/dragndrop/DragLayer;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/launcher3/dragndrop/DragLayer;->getMeasuredWidth()I

    move-result v2

    int-to-float v2, v2

    mul-float v2, v2, p1

    mul-float v2, v2, v0

    .line 1582
    iget-boolean p1, p0, Lcom/android/launcher3/Workspace;->mIsRtl:Z

    if-eqz p1, :cond_4

    neg-float v2, v2

    .line 1585
    :cond_4
    iput v2, p0, Lcom/android/launcher3/Workspace;->LW:F

    .line 1590
    sget-object p1, Lcom/android/launcher3/Workspace$Direction;->X:Lcom/android/launcher3/Workspace$Direction;

    invoke-virtual {p0, p1, v2, v1}, Lcom/android/launcher3/Workspace;->a(Lcom/android/launcher3/Workspace$Direction;FF)V

    .line 1591
    sget-object p1, Lcom/android/launcher3/Workspace$Direction;->X:Lcom/android/launcher3/Workspace$Direction;

    invoke-virtual {p0, p1, v2, v1}, Lcom/android/launcher3/Workspace;->setHotseatTranslationAndAlpha(Lcom/android/launcher3/Workspace$Direction;FF)V

    return-void
.end method

.method public E(Landroid/view/View;)V
    .locals 1

    if-nez p1, :cond_0

    return-void

    .line 3806
    :cond_0
    invoke-virtual {p0, p1}, Lcom/android/launcher3/Workspace;->F(Landroid/view/View;)Lcom/android/launcher3/CellLayout;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 3808
    invoke-virtual {v0, p1}, Lcom/android/launcher3/CellLayout;->removeView(Landroid/view/View;)V

    .line 3816
    :cond_1
    instance-of v0, p1, Lcom/android/launcher3/m;

    if-eqz v0, :cond_2

    .line 3817
    iget-object v0, p0, Lcom/android/launcher3/Workspace;->zS:Lcom/android/launcher3/dragndrop/b;

    check-cast p1, Lcom/android/launcher3/m;

    invoke-virtual {v0, p1}, Lcom/android/launcher3/dragndrop/b;->c(Lcom/android/launcher3/m;)V

    :cond_2
    return-void
.end method

.method public F(F)Landroid/animation/ValueAnimator;
    .locals 4

    .line 1659
    iget-object v0, p0, Lcom/android/launcher3/Workspace;->KW:[F

    const/4 v1, 0x2

    aget v0, v0, v1

    invoke-static {p1, v0}, Ljava/lang/Float;->compare(FF)I

    move-result v0

    if-nez v0, :cond_0

    .line 1661
    new-array p1, v1, [F

    fill-array-data p1, :array_0

    invoke-static {p1}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object p1

    return-object p1

    .line 1663
    :cond_0
    new-array v0, v1, [F

    const/4 v2, 0x0

    iget-object v3, p0, Lcom/android/launcher3/Workspace;->KW:[F

    aget v1, v3, v1

    aput v1, v0, v2

    const/4 v1, 0x1

    aput p1, v0, v1

    .line 1664
    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object p1

    .line 1665
    new-instance v0, Lcom/android/launcher3/Workspace$22;

    invoke-direct {v0, p0}, Lcom/android/launcher3/Workspace$22;-><init>(Lcom/android/launcher3/Workspace;)V

    invoke-virtual {p1, v0}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 1673
    iget-object v0, p0, Lcom/android/launcher3/Workspace;->pD:Lcom/android/launcher3/Launcher;

    const-string v1, "accessibility"

    .line 1674
    invoke-virtual {v0, v1}, Lcom/android/launcher3/Launcher;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/accessibility/AccessibilityManager;

    .line 1675
    invoke-virtual {v0}, Landroid/view/accessibility/AccessibilityManager;->isEnabled()Z

    move-result v0

    .line 1676
    new-instance v1, Lcom/android/launcher3/c;

    iget-object v2, p0, Lcom/android/launcher3/Workspace;->pD:Lcom/android/launcher3/Launcher;

    .line 1677
    invoke-virtual {v2}, Lcom/android/launcher3/Launcher;->ju()Lcom/android/launcher3/Hotseat;

    move-result-object v2

    invoke-direct {v1, v2, v0}, Lcom/android/launcher3/c;-><init>(Landroid/view/View;Z)V

    .line 1676
    invoke-virtual {p1, v1}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 1678
    new-instance v1, Lcom/android/launcher3/c;

    iget-object v2, p0, Lcom/android/launcher3/Workspace;->Gr:Lcom/android/launcher3/pageindicators/PageIndicator;

    invoke-direct {v1, v2, v0}, Lcom/android/launcher3/c;-><init>(Landroid/view/View;Z)V

    invoke-virtual {p1, v1}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    return-object p1

    :array_0
    .array-data 4
        0x0
        0x0
    .end array-data
.end method

.method protected F(Landroid/view/View;)Lcom/android/launcher3/CellLayout;
    .locals 4

    .line 3925
    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->getWorkspaceAndHotseatCellLayouts()Ljava/util/ArrayList;

    move-result-object v0

    .line 3926
    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/launcher3/CellLayout;

    .line 3927
    invoke-virtual {v1}, Lcom/android/launcher3/CellLayout;->getShortcutsAndWidgets()Lcom/android/launcher3/ShortcutAndWidgetContainer;

    move-result-object v2

    invoke-virtual {v2, p1}, Lcom/android/launcher3/ShortcutAndWidgetContainer;->indexOfChild(Landroid/view/View;)I

    move-result v2

    const/4 v3, -0x1

    if-le v2, v3, :cond_0

    return-object v1

    :cond_1
    const/4 p1, 0x0

    return-object p1
.end method

.method public a(Lcom/android/launcher3/CellLayout;IIII)Landroid/graphics/Rect;
    .locals 7

    .line 475
    new-instance v6, Landroid/graphics/Rect;

    invoke-direct {v6}, Landroid/graphics/Rect;-><init>()V

    move-object v0, p1

    move v1, p2

    move v2, p3

    move v3, p4

    move v4, p5

    move-object v5, v6

    .line 476
    invoke-virtual/range {v0 .. v5}, Lcom/android/launcher3/CellLayout;->b(IIIILandroid/graphics/Rect;)V

    return-object v6
.end method

.method public a(Lcom/android/launcher3/Workspace$c;)Landroid/view/View;
    .locals 2

    const/4 v0, 0x1

    .line 3998
    new-array v0, v0, [Landroid/view/View;

    .line 3999
    new-instance v1, Lcom/android/launcher3/Workspace$10;

    invoke-direct {v1, p0, p1, v0}, Lcom/android/launcher3/Workspace$10;-><init>(Lcom/android/launcher3/Workspace;Lcom/android/launcher3/Workspace$c;[Landroid/view/View;)V

    const/4 p1, 0x0

    invoke-virtual {p0, p1, v1}, Lcom/android/launcher3/Workspace;->a(ZLcom/android/launcher3/Workspace$c;)V

    .line 4009
    aget-object p1, v0, p1

    return-object p1
.end method

.method public a(Landroid/view/View;Lcom/android/launcher3/l;Lcom/android/launcher3/aa;Lcom/android/launcher3/graphics/DragPreviewProvider;Lcom/android/launcher3/dragndrop/d;)Lcom/android/launcher3/dragndrop/DragView;
    .locals 14

    move-object v0, p0

    move-object v1, p1

    move-object/from16 v2, p4

    move-object/from16 v10, p5

    .line 2381
    invoke-virtual {p1}, Landroid/view/View;->clearFocus()V

    const/4 v3, 0x0

    .line 2382
    invoke-virtual {p1, v3}, Landroid/view/View;->setPressed(Z)V

    .line 2383
    iput-object v2, v0, Lcom/android/launcher3/Workspace;->Lc:Lcom/android/launcher3/graphics/DragPreviewProvider;

    .line 2386
    iget-object v4, v0, Lcom/android/launcher3/Workspace;->mCanvas:Landroid/graphics/Canvas;

    invoke-virtual {v2, v4}, Lcom/android/launcher3/graphics/DragPreviewProvider;->createDragBitmap(Landroid/graphics/Canvas;)Landroid/graphics/Bitmap;

    move-result-object v11

    .line 2387
    iget v4, v2, Lcom/android/launcher3/graphics/DragPreviewProvider;->previewPadding:I

    div-int/lit8 v4, v4, 0x2

    .line 2389
    iget-object v5, v0, Lcom/android/launcher3/Workspace;->KN:[I

    invoke-virtual {v2, v11, v5}, Lcom/android/launcher3/graphics/DragPreviewProvider;->getScaleAndPosition(Landroid/graphics/Bitmap;[I)F

    move-result v9

    .line 2390
    iget-object v5, v0, Lcom/android/launcher3/Workspace;->KN:[I

    aget v5, v5, v3

    .line 2391
    iget-object v6, v0, Lcom/android/launcher3/Workspace;->KN:[I

    const/4 v7, 0x1

    aget v6, v6, v7

    .line 2393
    iget-object v7, v0, Lcom/android/launcher3/Workspace;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v7}, Lcom/android/launcher3/Launcher;->gT()Lcom/android/launcher3/k;

    move-result-object v7

    .line 2396
    instance-of v8, v1, Lcom/android/launcher3/BubbleTextView;

    const/4 v12, 0x0

    if-eqz v8, :cond_0

    .line 2397
    new-instance v2, Landroid/graphics/Rect;

    invoke-direct {v2}, Landroid/graphics/Rect;-><init>()V

    .line 2398
    move-object v3, v1

    check-cast v3, Lcom/android/launcher3/BubbleTextView;

    invoke-virtual {v3, v2}, Lcom/android/launcher3/BubbleTextView;->b(Landroid/graphics/Rect;)V

    .line 2399
    iget v3, v2, Landroid/graphics/Rect;->top:I

    add-int/2addr v6, v3

    .line 2402
    new-instance v3, Landroid/graphics/Point;

    neg-int v7, v4

    invoke-direct {v3, v7, v4}, Landroid/graphics/Point;-><init>(II)V

    move-object v12, v2

    move-object v7, v3

    :goto_0
    move v4, v6

    goto :goto_1

    .line 2403
    :cond_0
    instance-of v13, v1, Lcom/android/launcher3/folder/FolderIcon;

    if-eqz v13, :cond_1

    .line 2404
    iget v2, v7, Lcom/android/launcher3/k;->vG:I

    .line 2405
    new-instance v7, Landroid/graphics/Point;

    neg-int v12, v4

    invoke-virtual {p1}, Landroid/view/View;->getPaddingTop()I

    move-result v13

    sub-int/2addr v4, v13

    invoke-direct {v7, v12, v4}, Landroid/graphics/Point;-><init>(II)V

    .line 2406
    new-instance v4, Landroid/graphics/Rect;

    invoke-virtual {p1}, Landroid/view/View;->getPaddingTop()I

    move-result v12

    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v13

    invoke-direct {v4, v3, v12, v13, v2}, Landroid/graphics/Rect;-><init>(IIII)V

    move-object v12, v4

    goto :goto_0

    .line 2407
    :cond_1
    instance-of v2, v2, Lcom/android/launcher3/shortcuts/c;

    if-eqz v2, :cond_2

    .line 2408
    new-instance v2, Landroid/graphics/Point;

    neg-int v3, v4

    invoke-direct {v2, v3, v4}, Landroid/graphics/Point;-><init>(II)V

    move-object v7, v2

    goto :goto_0

    :cond_2
    move v4, v6

    move-object v7, v12

    :goto_1
    if-eqz v8, :cond_3

    .line 2413
    move-object v2, v1

    check-cast v2, Lcom/android/launcher3/BubbleTextView;

    .line 2414
    invoke-virtual {v2}, Lcom/android/launcher3/BubbleTextView;->hc()V

    .line 2417
    :cond_3
    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    instance-of v2, v2, Lcom/android/launcher3/ShortcutAndWidgetContainer;

    if-eqz v2, :cond_4

    .line 2418
    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    check-cast v2, Lcom/android/launcher3/ShortcutAndWidgetContainer;

    iput-object v2, v0, Lcom/android/launcher3/Workspace;->Ku:Lcom/android/launcher3/ShortcutAndWidgetContainer;

    :cond_4
    if-eqz v8, :cond_5

    .line 2422
    iget-boolean v2, v10, Lcom/android/launcher3/dragndrop/d;->VL:Z

    if-nez v2, :cond_5

    .line 2423
    check-cast v1, Lcom/android/launcher3/BubbleTextView;

    .line 2424
    invoke-static {v1}, Lcom/android/launcher3/popup/PopupContainerWithArrow;->e(Lcom/android/launcher3/BubbleTextView;)Lcom/android/launcher3/popup/PopupContainerWithArrow;

    move-result-object v1

    if-eqz v1, :cond_5

    .line 2426
    invoke-virtual {v1}, Lcom/android/launcher3/popup/PopupContainerWithArrow;->sh()Lcom/android/launcher3/dragndrop/d$a;

    move-result-object v1

    iput-object v1, v10, Lcom/android/launcher3/dragndrop/d;->VN:Lcom/android/launcher3/dragndrop/d$a;

    .line 2428
    iget-object v1, v0, Lcom/android/launcher3/Workspace;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v1}, Lcom/android/launcher3/Launcher;->gV()Ldef/he;

    move-result-object v1

    invoke-virtual {v1}, Ldef/he;->rg()V

    .line 2432
    :cond_5
    iget-object v1, v0, Lcom/android/launcher3/Workspace;->zS:Lcom/android/launcher3/dragndrop/b;

    move-object v2, v11

    move v3, v5

    move-object/from16 v5, p2

    move-object/from16 v6, p3

    move-object v8, v12

    move-object/from16 v10, p5

    invoke-virtual/range {v1 .. v10}, Lcom/android/launcher3/dragndrop/b;->a(Landroid/graphics/Bitmap;IILcom/android/launcher3/l;Lcom/android/launcher3/aa;Landroid/graphics/Point;Landroid/graphics/Rect;FLcom/android/launcher3/dragndrop/d;)Lcom/android/launcher3/dragndrop/DragView;

    move-result-object v1

    .line 2434
    invoke-interface/range {p2 .. p2}, Lcom/android/launcher3/l;->getIntrinsicIconScaleFactor()F

    move-result v2

    invoke-virtual {v1, v2}, Lcom/android/launcher3/dragndrop/DragView;->setIntrinsicIconScaleFactor(F)V

    .line 2435
    invoke-virtual {v11}, Landroid/graphics/Bitmap;->recycle()V

    return-object v1
.end method

.method protected a(IILjava/lang/Runnable;)V
    .locals 1

    .line 1757
    iget-object v0, p0, Lcom/android/launcher3/Workspace;->Lh:Ljava/lang/Runnable;

    if-eqz v0, :cond_0

    .line 1758
    iget-object v0, p0, Lcom/android/launcher3/Workspace;->Lh:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 1760
    :cond_0
    iput-object p3, p0, Lcom/android/launcher3/Workspace;->Lh:Ljava/lang/Runnable;

    .line 1761
    invoke-virtual {p0, p1, p2}, Lcom/android/launcher3/Workspace;->u(II)V

    return-void
.end method

.method protected a(IILjava/lang/Runnable;Z)V
    .locals 0

    return-void
.end method

.method protected a(ILjava/lang/Runnable;)V
    .locals 1

    const/16 v0, 0x3b6

    .line 1753
    invoke-virtual {p0, p1, v0, p2}, Lcom/android/launcher3/Workspace;->a(IILjava/lang/Runnable;)V

    return-void
.end method

.method protected a(JLjava/lang/Runnable;)V
    .locals 0

    .line 1769
    invoke-virtual {p0, p1, p2}, Lcom/android/launcher3/Workspace;->v(J)I

    move-result p1

    invoke-virtual {p0, p1, p3}, Lcom/android/launcher3/Workspace;->a(ILjava/lang/Runnable;)V

    return-void
.end method

.method protected a(Landroid/view/MotionEvent;F)V
    .locals 1

    .line 1786
    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->mV()Z

    move-result v0

    if-nez v0, :cond_0

    .line 1787
    invoke-super {p0, p1, p2}, Lcom/android/launcher3/PagedView;->a(Landroid/view/MotionEvent;F)V

    :cond_0
    return-void
.end method

.method public a(Landroid/view/View;JJIIII)V
    .locals 5

    const-wide/16 v0, -0x64

    cmp-long v2, p2, v0

    if-nez v2, :cond_0

    .line 1184
    invoke-virtual {p0, p4, p5}, Lcom/android/launcher3/Workspace;->u(J)Lcom/android/launcher3/CellLayout;

    move-result-object v0

    if-nez v0, :cond_0

    const-string p1, "Launcher.Workspace"

    .line 1185
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "Skipping child, screenId "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p4, p5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p3, " not found"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1187
    new-instance p1, Ljava/lang/Throwable;

    invoke-direct {p1}, Ljava/lang/Throwable;-><init>()V

    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    return-void

    :cond_0
    const-wide/16 v0, -0xc9

    cmp-long v2, p4, v0

    if-eqz v2, :cond_c

    const-wide/16 v0, -0x65

    const/4 v2, 0x1

    const/4 v3, 0x0

    cmp-long v4, p2, v0

    if-nez v4, :cond_2

    .line 1198
    iget-object p2, p0, Lcom/android/launcher3/Workspace;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {p2}, Lcom/android/launcher3/Launcher;->ju()Lcom/android/launcher3/Hotseat;

    move-result-object p2

    invoke-virtual {p2}, Lcom/android/launcher3/Hotseat;->getLayout()Lcom/android/launcher3/CellLayout;

    move-result-object p2

    .line 1199
    new-instance p3, Lcom/android/launcher3/s;

    invoke-direct {p3}, Lcom/android/launcher3/s;-><init>()V

    invoke-virtual {p1, p3}, Landroid/view/View;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    .line 1202
    instance-of p3, p1, Lcom/android/launcher3/folder/FolderIcon;

    if-eqz p3, :cond_1

    .line 1203
    move-object p3, p1

    check-cast p3, Lcom/android/launcher3/folder/FolderIcon;

    invoke-virtual {p3, v3}, Lcom/android/launcher3/folder/FolderIcon;->setTextVisible(Z)V

    :cond_1
    :goto_0
    move-object p4, p2

    goto :goto_1

    .line 1207
    :cond_2
    instance-of p2, p1, Lcom/android/launcher3/folder/FolderIcon;

    if-eqz p2, :cond_3

    .line 1208
    move-object p2, p1

    check-cast p2, Lcom/android/launcher3/folder/FolderIcon;

    invoke-virtual {p2, v2}, Lcom/android/launcher3/folder/FolderIcon;->setTextVisible(Z)V

    .line 1210
    :cond_3
    invoke-virtual {p0, p4, p5}, Lcom/android/launcher3/Workspace;->u(J)Lcom/android/launcher3/CellLayout;

    move-result-object p2

    .line 1211
    new-instance p3, Lcom/android/launcher3/u;

    invoke-direct {p3}, Lcom/android/launcher3/u;-><init>()V

    invoke-virtual {p1, p3}, Landroid/view/View;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    goto :goto_0

    .line 1214
    :goto_1
    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p2

    if-eqz p2, :cond_5

    .line 1216
    instance-of p3, p2, Lcom/android/launcher3/CellLayout$LayoutParams;

    if-nez p3, :cond_4

    goto :goto_2

    .line 1219
    :cond_4
    check-cast p2, Lcom/android/launcher3/CellLayout$LayoutParams;

    .line 1220
    iput p6, p2, Lcom/android/launcher3/CellLayout$LayoutParams;->tN:I

    .line 1221
    iput p7, p2, Lcom/android/launcher3/CellLayout$LayoutParams;->tO:I

    .line 1222
    iput p8, p2, Lcom/android/launcher3/CellLayout$LayoutParams;->tS:I

    .line 1223
    iput p9, p2, Lcom/android/launcher3/CellLayout$LayoutParams;->tT:I

    goto :goto_3

    .line 1217
    :cond_5
    :goto_2
    new-instance p2, Lcom/android/launcher3/CellLayout$LayoutParams;

    invoke-direct {p2, p6, p7, p8, p9}, Lcom/android/launcher3/CellLayout$LayoutParams;-><init>(IIII)V

    :goto_3
    if-gez p8, :cond_6

    if-gez p9, :cond_6

    .line 1227
    iput-boolean v3, p2, Lcom/android/launcher3/CellLayout$LayoutParams;->tU:Z

    .line 1231
    :cond_6
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/android/launcher3/aa;

    .line 1232
    iget-object p5, p0, Lcom/android/launcher3/Workspace;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {p5, p3}, Lcom/android/launcher3/Launcher;->d(Lcom/android/launcher3/aa;)I

    move-result p7

    .line 1234
    instance-of p3, p1, Lcom/android/launcher3/folder/Folder;

    if-nez p3, :cond_7

    const/4 p9, 0x1

    goto :goto_4

    :cond_7
    const/4 p9, 0x0

    :goto_4
    if-eqz p4, :cond_8

    const/4 p6, -0x1

    move-object p5, p1

    move-object p8, p2

    .line 1235
    invoke-virtual/range {p4 .. p9}, Lcom/android/launcher3/CellLayout;->a(Landroid/view/View;IILcom/android/launcher3/CellLayout$LayoutParams;Z)Z

    move-result p4

    if-nez p4, :cond_9

    :cond_8
    const-string p4, "Launcher.Workspace"

    .line 1239
    new-instance p5, Ljava/lang/StringBuilder;

    invoke-direct {p5}, Ljava/lang/StringBuilder;-><init>()V

    const-string p6, "Failed to add to item at ("

    invoke-virtual {p5, p6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p6, p2, Lcom/android/launcher3/CellLayout$LayoutParams;->tN:I

    invoke-virtual {p5, p6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p6, ","

    invoke-virtual {p5, p6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p2, p2, Lcom/android/launcher3/CellLayout$LayoutParams;->tO:I

    invoke-virtual {p5, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, ") to CellLayout"

    invoke-virtual {p5, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p4, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_9
    if-nez p3, :cond_a

    .line 1243
    invoke-virtual {p1, v3}, Landroid/view/View;->setHapticFeedbackEnabled(Z)V

    .line 1244
    iget-object p2, p0, Lcom/android/launcher3/Workspace;->mLongClickListener:Landroid/view/View$OnLongClickListener;

    invoke-virtual {p1, p2}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 1246
    :cond_a
    instance-of p2, p1, Lcom/android/launcher3/m;

    if-eqz p2, :cond_b

    .line 1247
    iget-object p2, p0, Lcom/android/launcher3/Workspace;->zS:Lcom/android/launcher3/dragndrop/b;

    check-cast p1, Lcom/android/launcher3/m;

    invoke-virtual {p2, p1}, Lcom/android/launcher3/dragndrop/b;->b(Lcom/android/launcher3/m;)V

    :cond_b
    return-void

    .line 1193
    :cond_c
    new-instance p1, Ljava/lang/RuntimeException;

    const-string p2, "Screen id should not be EXTRA_EMPTY_SCREEN_ID"

    invoke-direct {p1, p2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public a(Landroid/view/View;Lcom/android/launcher3/Launcher$a;Ljava/lang/String;)V
    .locals 9

    const-wide/16 v0, -0x12d

    .line 824
    invoke-virtual {p0, v0, v1}, Lcom/android/launcher3/Workspace;->v(J)I

    move-result v2

    if-ltz v2, :cond_2

    .line 829
    invoke-virtual {p0, v0, v1}, Lcom/android/launcher3/Workspace;->u(J)Lcom/android/launcher3/CellLayout;

    move-result-object v3

    .line 830
    invoke-virtual {v3}, Lcom/android/launcher3/CellLayout;->getCountX()I

    move-result v0

    .line 831
    invoke-virtual {v3}, Lcom/android/launcher3/CellLayout;->getCountY()I

    move-result v1

    .line 832
    new-instance v7, Lcom/android/launcher3/CellLayout$LayoutParams;

    const/4 v2, 0x0

    invoke-direct {v7, v2, v2, v0, v1}, Lcom/android/launcher3/CellLayout$LayoutParams;-><init>(IIII)V

    .line 833
    iput-boolean v2, v7, Lcom/android/launcher3/CellLayout$LayoutParams;->tW:Z

    const/4 v0, 0x1

    .line 834
    iput-boolean v0, v7, Lcom/android/launcher3/CellLayout$LayoutParams;->tV:Z

    .line 835
    instance-of v1, p1, Lcom/android/launcher3/w;

    if-eqz v1, :cond_0

    .line 836
    move-object v1, p1

    check-cast v1, Lcom/android/launcher3/w;

    iget-object v2, p0, Lcom/android/launcher3/Workspace;->wg:Landroid/graphics/Rect;

    invoke-interface {v1, v2}, Lcom/android/launcher3/w;->setInsets(Landroid/graphics/Rect;)V

    .line 840
    :cond_0
    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    instance-of v1, v1, Landroid/view/ViewGroup;

    if-eqz v1, :cond_1

    .line 841
    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup;

    .line 842
    invoke-virtual {v1, p1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 844
    :cond_1
    invoke-virtual {v3}, Lcom/android/launcher3/CellLayout;->removeAllViews()V

    .line 845
    invoke-virtual {p1, v0}, Landroid/view/View;->setFocusable(Z)V

    .line 846
    new-instance v0, Lcom/android/launcher3/r;

    invoke-direct {v0}, Lcom/android/launcher3/r;-><init>()V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    .line 847
    iget-object v0, p0, Lcom/android/launcher3/Workspace;->pD:Lcom/android/launcher3/Launcher;

    iget-object v0, v0, Lcom/android/launcher3/Launcher;->AF:Ldef/ha;

    .line 848
    invoke-virtual {v0}, Ldef/ha;->qZ()Landroid/view/View$OnFocusChangeListener;

    move-result-object v0

    .line 847
    invoke-virtual {p1, v0}, Landroid/view/View;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v8, 0x1

    move-object v4, p1

    .line 849
    invoke-virtual/range {v3 .. v8}, Lcom/android/launcher3/CellLayout;->a(Landroid/view/View;IILcom/android/launcher3/CellLayout$LayoutParams;Z)Z

    .line 850
    iput-object p3, p0, Lcom/android/launcher3/Workspace;->KI:Ljava/lang/String;

    .line 852
    iput-object p2, p0, Lcom/android/launcher3/Workspace;->KF:Lcom/android/launcher3/Launcher$a;

    return-void

    .line 825
    :cond_2
    new-instance p1, Ljava/lang/RuntimeException;

    const-string p2, "Expected custom content screen to exist"

    invoke-direct {p1, p2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public a(Landroid/view/View;Lcom/android/launcher3/aa;)V
    .locals 12

    .line 1151
    iget v0, p2, Lcom/android/launcher3/aa;->tN:I

    .line 1152
    iget v1, p2, Lcom/android/launcher3/aa;->tO:I

    .line 1153
    iget-wide v2, p2, Lcom/android/launcher3/aa;->tH:J

    const-wide/16 v4, -0x65

    cmp-long v6, v2, v4

    if-nez v6, :cond_0

    .line 1154
    iget-wide v0, p2, Lcom/android/launcher3/aa;->tG:J

    long-to-int v0, v0

    .line 1155
    iget-object v1, p0, Lcom/android/launcher3/Workspace;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v1}, Lcom/android/launcher3/Launcher;->ju()Lcom/android/launcher3/Hotseat;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/android/launcher3/Hotseat;->U(I)I

    move-result v1

    .line 1156
    iget-object v2, p0, Lcom/android/launcher3/Workspace;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v2}, Lcom/android/launcher3/Launcher;->ju()Lcom/android/launcher3/Hotseat;

    move-result-object v2

    invoke-virtual {v2, v0}, Lcom/android/launcher3/Hotseat;->V(I)I

    move-result v0

    move v9, v0

    move v8, v1

    goto :goto_0

    :cond_0
    move v8, v0

    move v9, v1

    .line 1158
    :goto_0
    iget-wide v4, p2, Lcom/android/launcher3/aa;->tH:J

    iget-wide v6, p2, Lcom/android/launcher3/aa;->tG:J

    iget v10, p2, Lcom/android/launcher3/aa;->spanX:I

    iget v11, p2, Lcom/android/launcher3/aa;->spanY:I

    move-object v2, p0

    move-object v3, p1

    invoke-virtual/range {v2 .. v11}, Lcom/android/launcher3/Workspace;->a(Landroid/view/View;JJIIII)V

    return-void
.end method

.method public a(Landroid/view/View;Lcom/android/launcher3/aa;Ldef/hl$f;Ldef/hl$f;)V
    .locals 4

    .line 4365
    iget p1, p2, Lcom/android/launcher3/aa;->tN:I

    iput p1, p3, Ldef/hl$f;->afm:I

    .line 4366
    iget p1, p2, Lcom/android/launcher3/aa;->tO:I

    iput p1, p3, Ldef/hl$f;->afn:I

    .line 4367
    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->getCurrentPage()I

    move-result p1

    iput p1, p3, Ldef/hl$f;->alG:I

    const/4 p1, 0x1

    .line 4368
    iput p1, p4, Ldef/hl$f;->containerType:I

    .line 4369
    iget-wide v0, p2, Lcom/android/launcher3/aa;->tH:J

    const-wide/16 v2, -0x65

    cmp-long p1, v0, v2

    if-nez p1, :cond_0

    .line 4370
    iget p1, p2, Lcom/android/launcher3/aa;->zh:I

    iput p1, p3, Ldef/hl$f;->zh:I

    const/4 p1, 0x2

    .line 4371
    iput p1, p4, Ldef/hl$f;->containerType:I

    goto :goto_0

    .line 4372
    :cond_0
    iget-wide p1, p2, Lcom/android/launcher3/aa;->tH:J

    const-wide/16 v0, 0x0

    cmp-long p3, p1, v0

    if-ltz p3, :cond_1

    const/4 p1, 0x3

    .line 4373
    iput p1, p4, Ldef/hl$f;->containerType:I

    :cond_1
    :goto_0
    return-void
.end method

.method public a(Landroid/view/View;Lcom/android/launcher3/l;Lcom/android/launcher3/dragndrop/d;)V
    .locals 8

    .line 2367
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    .line 2368
    instance-of v1, v0, Lcom/android/launcher3/aa;

    if-eqz v1, :cond_0

    .line 2374
    move-object v5, v0

    check-cast v5, Lcom/android/launcher3/aa;

    new-instance v6, Lcom/android/launcher3/graphics/DragPreviewProvider;

    invoke-direct {v6, p1}, Lcom/android/launcher3/graphics/DragPreviewProvider;-><init>(Landroid/view/View;)V

    move-object v2, p0

    move-object v3, p1

    move-object v4, p2

    move-object v7, p3

    invoke-virtual/range {v2 .. v7}, Lcom/android/launcher3/Workspace;->a(Landroid/view/View;Lcom/android/launcher3/l;Lcom/android/launcher3/aa;Lcom/android/launcher3/graphics/DragPreviewProvider;Lcom/android/launcher3/dragndrop/d;)Lcom/android/launcher3/dragndrop/DragView;

    return-void

    .line 2369
    :cond_0
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "Drag started with a view that has no tag set. This will cause a crash (issue 11627249) down the line. View: "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p3, "  tag: "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2371
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 2372
    new-instance p2, Ljava/lang/IllegalStateException;

    invoke-direct {p2, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p2
.end method

.method public a(Landroid/view/View;Lcom/android/launcher3/m$a;ZZ)V
    .locals 8

    .line 3754
    iget-boolean v0, p0, Lcom/android/launcher3/Workspace;->LN:Z

    if-eqz v0, :cond_0

    .line 3755
    iget-object v3, p0, Lcom/android/launcher3/Workspace;->Kz:Lcom/android/launcher3/CellLayout$a;

    .line 3756
    new-instance v0, Lcom/android/launcher3/Workspace$5;

    move-object v1, v0

    move-object v2, p0

    move-object v4, p1

    move-object v5, p2

    move v6, p3

    move v7, p4

    invoke-direct/range {v1 .. v7}, Lcom/android/launcher3/Workspace$5;-><init>(Lcom/android/launcher3/Workspace;Lcom/android/launcher3/CellLayout$a;Landroid/view/View;Lcom/android/launcher3/m$a;ZZ)V

    iput-object v0, p0, Lcom/android/launcher3/Workspace;->LM:Ljava/lang/Runnable;

    return-void

    .line 3766
    :cond_0
    iget-object v0, p0, Lcom/android/launcher3/Workspace;->LM:Ljava/lang/Runnable;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    if-eqz p4, :cond_3

    if-eqz v0, :cond_2

    .line 3768
    iget-boolean v2, p0, Lcom/android/launcher3/Workspace;->LO:Z

    if-eqz v2, :cond_3

    :cond_2
    if-eq p1, p0, :cond_4

    .line 3769
    iget-object p1, p0, Lcom/android/launcher3/Workspace;->Kz:Lcom/android/launcher3/CellLayout$a;

    if-eqz p1, :cond_4

    .line 3770
    iget-object p1, p0, Lcom/android/launcher3/Workspace;->Kz:Lcom/android/launcher3/CellLayout$a;

    iget-object p1, p1, Lcom/android/launcher3/CellLayout$a;->tF:Landroid/view/View;

    invoke-virtual {p0, p1}, Lcom/android/launcher3/Workspace;->E(Landroid/view/View;)V

    goto :goto_1

    .line 3772
    :cond_3
    iget-object p1, p0, Lcom/android/launcher3/Workspace;->Kz:Lcom/android/launcher3/CellLayout$a;

    if-eqz p1, :cond_4

    .line 3773
    iget-object p1, p0, Lcom/android/launcher3/Workspace;->pD:Lcom/android/launcher3/Launcher;

    iget-object v2, p0, Lcom/android/launcher3/Workspace;->Kz:Lcom/android/launcher3/CellLayout$a;

    iget-wide v2, v2, Lcom/android/launcher3/CellLayout$a;->tH:J

    iget-object v4, p0, Lcom/android/launcher3/Workspace;->Kz:Lcom/android/launcher3/CellLayout$a;

    iget-wide v4, v4, Lcom/android/launcher3/CellLayout$a;->tG:J

    invoke-virtual {p1, v2, v3, v4, v5}, Lcom/android/launcher3/Launcher;->c(JJ)Lcom/android/launcher3/CellLayout;

    move-result-object p1

    if-eqz p1, :cond_4

    .line 3776
    iget-object v2, p0, Lcom/android/launcher3/Workspace;->Kz:Lcom/android/launcher3/CellLayout$a;

    iget-object v2, v2, Lcom/android/launcher3/CellLayout$a;->tF:Landroid/view/View;

    invoke-virtual {p1, v2}, Lcom/android/launcher3/CellLayout;->a(Landroid/view/View;)V

    .line 3782
    :cond_4
    :goto_1
    iget-boolean p1, p2, Lcom/android/launcher3/m$a;->cancelled:Z

    if-nez p1, :cond_5

    if-eqz v0, :cond_6

    iget-boolean p1, p0, Lcom/android/launcher3/Workspace;->LO:Z

    if-nez p1, :cond_6

    :cond_5
    iget-object p1, p0, Lcom/android/launcher3/Workspace;->Kz:Lcom/android/launcher3/CellLayout$a;

    if-eqz p1, :cond_6

    iget-object p1, p0, Lcom/android/launcher3/Workspace;->Kz:Lcom/android/launcher3/CellLayout$a;

    iget-object p1, p1, Lcom/android/launcher3/CellLayout$a;->tF:Landroid/view/View;

    if-eqz p1, :cond_6

    .line 3784
    iget-object p1, p0, Lcom/android/launcher3/Workspace;->Kz:Lcom/android/launcher3/CellLayout$a;

    iget-object p1, p1, Lcom/android/launcher3/CellLayout$a;->tF:Landroid/view/View;

    invoke-virtual {p1, v1}, Landroid/view/View;->setVisibility(I)V

    :cond_6
    const/4 p1, 0x0

    .line 3786
    iput-object p1, p0, Lcom/android/launcher3/Workspace;->Kz:Lcom/android/launcher3/CellLayout$a;

    if-nez p3, :cond_8

    .line 3790
    iget-object p2, p0, Lcom/android/launcher3/Workspace;->pD:Lcom/android/launcher3/Launcher;

    invoke-static {p2}, Lcom/android/launcher3/AbstractFloatingView;->c(Lcom/android/launcher3/Launcher;)Lcom/android/launcher3/AbstractFloatingView;

    move-result-object p2

    if-nez p2, :cond_7

    .line 3792
    iget-object p2, p0, Lcom/android/launcher3/Workspace;->pD:Lcom/android/launcher3/Launcher;

    const/16 p3, 0x1f4

    iget-object v0, p0, Lcom/android/launcher3/Workspace;->Lg:Ljava/lang/Runnable;

    invoke-virtual {p2, p4, p3, v0}, Lcom/android/launcher3/Launcher;->a(ZILjava/lang/Runnable;)V

    .line 3795
    :cond_7
    iput-object p1, p0, Lcom/android/launcher3/Workspace;->Lg:Ljava/lang/Runnable;

    :cond_8
    return-void
.end method

.method a(Landroid/view/View;[F)V
    .locals 3

    const/4 v0, 0x0

    .line 3072
    aget v1, p2, v0

    invoke-virtual {p1}, Landroid/view/View;->getLeft()I

    move-result v2

    int-to-float v2, v2

    sub-float/2addr v1, v2

    aput v1, p2, v0

    const/4 v0, 0x1

    .line 3073
    aget v1, p2, v0

    invoke-virtual {p1}, Landroid/view/View;->getTop()I

    move-result p1

    int-to-float p1, p1

    sub-float/2addr v1, p1

    aput v1, p2, v0

    return-void
.end method

.method public a(Lcom/android/launcher3/CellLayout$a;Lcom/android/launcher3/dragndrop/d;)V
    .locals 3

    .line 2342
    iget-object v0, p1, Lcom/android/launcher3/CellLayout$a;->tF:Landroid/view/View;

    .line 2344
    iput-object p1, p0, Lcom/android/launcher3/Workspace;->Kz:Lcom/android/launcher3/CellLayout$a;

    const/4 v1, 0x4

    .line 2345
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 2346
    iget-wide v1, p1, Lcom/android/launcher3/CellLayout$a;->tG:J

    iput-wide v1, p0, Lcom/android/launcher3/Workspace;->KA:J

    .line 2348
    iget-boolean p1, p2, Lcom/android/launcher3/dragndrop/d;->VL:Z

    if-eqz p1, :cond_0

    .line 2349
    iget-object p1, p0, Lcom/android/launcher3/Workspace;->zS:Lcom/android/launcher3/dragndrop/b;

    new-instance v1, Lcom/android/launcher3/Workspace$23;

    const/4 v2, 0x2

    invoke-direct {v1, p0, p0, v2}, Lcom/android/launcher3/Workspace$23;-><init>(Lcom/android/launcher3/Workspace;Landroid/view/ViewGroup;I)V

    invoke-virtual {p1, v1}, Lcom/android/launcher3/dragndrop/b;->a(Lcom/android/launcher3/dragndrop/b$a;)V

    .line 2363
    :cond_0
    invoke-virtual {p0, v0, p0, p2}, Lcom/android/launcher3/Workspace;->a(Landroid/view/View;Lcom/android/launcher3/l;Lcom/android/launcher3/dragndrop/d;)V

    return-void
.end method

.method a(Lcom/android/launcher3/Hotseat;[F)V
    .locals 4

    .line 3088
    iget-object v0, p0, Lcom/android/launcher3/Workspace;->KN:[I

    const/4 v1, 0x0

    aget v2, p2, v1

    float-to-int v2, v2

    aput v2, v0, v1

    .line 3089
    iget-object v0, p0, Lcom/android/launcher3/Workspace;->KN:[I

    const/4 v2, 0x1

    aget v3, p2, v2

    float-to-int v3, v3

    aput v3, v0, v2

    .line 3090
    iget-object v0, p0, Lcom/android/launcher3/Workspace;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->jq()Lcom/android/launcher3/dragndrop/DragLayer;

    move-result-object v0

    iget-object v3, p0, Lcom/android/launcher3/Workspace;->KN:[I

    invoke-virtual {v0, p0, v3, v2}, Lcom/android/launcher3/dragndrop/DragLayer;->a(Landroid/view/View;[IZ)F

    .line 3091
    iget-object v0, p0, Lcom/android/launcher3/Workspace;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->jq()Lcom/android/launcher3/dragndrop/DragLayer;

    move-result-object v0

    invoke-virtual {p1}, Lcom/android/launcher3/Hotseat;->getLayout()Lcom/android/launcher3/CellLayout;

    move-result-object p1

    iget-object v3, p0, Lcom/android/launcher3/Workspace;->KN:[I

    invoke-virtual {v0, p1, v3}, Lcom/android/launcher3/dragndrop/DragLayer;->c(Landroid/view/View;[I)V

    .line 3093
    iget-object p1, p0, Lcom/android/launcher3/Workspace;->KN:[I

    aget p1, p1, v1

    int-to-float p1, p1

    aput p1, p2, v1

    .line 3094
    iget-object p1, p0, Lcom/android/launcher3/Workspace;->KN:[I

    aget p1, p1, v2

    int-to-float p1, p1

    aput p1, p2, v2

    return-void
.end method

.method protected a(Lcom/android/launcher3/Workspace$Direction;FF)V
    .locals 3

    .line 1612
    invoke-static {p1}, Lcom/android/launcher3/Workspace$Direction;->access$100(Lcom/android/launcher3/Workspace$Direction;)Landroid/util/Property;

    move-result-object v0

    .line 1613
    iget-object v1, p0, Lcom/android/launcher3/Workspace;->KV:[F

    invoke-virtual {p1}, Lcom/android/launcher3/Workspace$Direction;->ordinal()I

    move-result p1

    aput p3, v1, p1

    .line 1614
    iget-object p1, p0, Lcom/android/launcher3/Workspace;->KV:[F

    const/4 p3, 0x0

    aget p1, p1, p3

    iget-object p3, p0, Lcom/android/launcher3/Workspace;->KV:[F

    const/4 v1, 0x1

    aget p3, p3, v1

    mul-float p1, p1, p3

    .line 1616
    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->getCurrentPage()I

    move-result p3

    invoke-virtual {p0, p3}, Lcom/android/launcher3/Workspace;->getChildAt(I)Landroid/view/View;

    move-result-object p3

    if-eqz p3, :cond_0

    .line 1618
    invoke-static {p2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    invoke-virtual {v0, p3, v2}, Landroid/util/Property;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 1619
    invoke-virtual {p3, p1}, Landroid/view/View;->setAlpha(F)V

    :cond_0
    const/4 p3, 0x0

    .line 1623
    invoke-static {p2, p3}, Ljava/lang/Float;->compare(FF)I

    move-result p3

    if-nez p3, :cond_1

    .line 1624
    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->getChildCount()I

    move-result p3

    sub-int/2addr p3, v1

    :goto_0
    if-ltz p3, :cond_1

    .line 1625
    invoke-virtual {p0, p3}, Lcom/android/launcher3/Workspace;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    .line 1626
    invoke-static {p2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/util/Property;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 1627
    invoke-virtual {v1, p1}, Landroid/view/View;->setAlpha(F)V

    add-int/lit8 p3, p3, -0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public a(Lcom/android/launcher3/aa;Lcom/android/launcher3/CellLayout;Lcom/android/launcher3/dragndrop/DragView;Ljava/lang/Runnable;ILandroid/view/View;Z)V
    .locals 20

    move-object/from16 v15, p0

    move-object/from16 v8, p1

    move-object/from16 v9, p3

    move/from16 v10, p5

    move-object/from16 v11, p6

    .line 3645
    new-instance v13, Landroid/graphics/Rect;

    invoke-direct {v13}, Landroid/graphics/Rect;-><init>()V

    .line 3646
    iget-object v0, v15, Lcom/android/launcher3/Workspace;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->jq()Lcom/android/launcher3/dragndrop/DragLayer;

    move-result-object v0

    invoke-virtual {v0, v9, v13}, Lcom/android/launcher3/dragndrop/DragLayer;->b(Landroid/view/View;Landroid/graphics/Rect;)V

    const/4 v14, 0x2

    .line 3648
    new-array v7, v14, [I

    .line 3649
    new-array v6, v14, [F

    .line 3650
    instance-of v0, v8, Lcom/android/launcher3/widget/a;

    const/16 v16, 0x0

    const/4 v5, 0x1

    if-nez v0, :cond_0

    const/16 v17, 0x1

    goto :goto_0

    :cond_0
    const/16 v17, 0x0

    .line 3651
    :goto_0
    iget-object v4, v15, Lcom/android/launcher3/Workspace;->KC:[I

    move-object/from16 v0, p0

    move-object v1, v7

    move-object v2, v6

    move-object/from16 v3, p3

    move-object/from16 v18, v4

    move-object/from16 v4, p2

    move-object/from16 v5, p1

    move-object/from16 v19, v6

    move-object/from16 v6, v18

    move-object/from16 v18, v7

    move/from16 v7, v17

    invoke-direct/range {v0 .. v7}, Lcom/android/launcher3/Workspace;->a([I[FLcom/android/launcher3/dragndrop/DragView;Lcom/android/launcher3/CellLayout;Lcom/android/launcher3/aa;[IZ)V

    .line 3654
    iget-object v0, v15, Lcom/android/launcher3/Workspace;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 3655
    sget v1, Lcom/android/launcher3/ba$k;->config_dropAnimMaxDuration:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v0

    add-int/lit16 v7, v0, -0xc8

    .line 3657
    iget v0, v8, Lcom/android/launcher3/aa;->ze:I

    const/4 v1, 0x4

    if-eq v0, v1, :cond_2

    iget v0, v8, Lcom/android/launcher3/aa;->ze:I

    const/4 v2, 0x5

    if-ne v0, v2, :cond_1

    goto :goto_1

    :cond_1
    const/4 v0, 0x0

    goto :goto_2

    :cond_2
    :goto_1
    const/4 v0, 0x1

    :goto_2
    if-eq v10, v14, :cond_3

    if-eqz p7, :cond_4

    :cond_3
    if-eqz v11, :cond_4

    .line 3660
    invoke-virtual {v15, v8, v11}, Lcom/android/launcher3/Workspace;->b(Lcom/android/launcher3/aa;Landroid/view/View;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 3661
    invoke-virtual {v9, v0}, Lcom/android/launcher3/dragndrop/DragView;->setCrossFadeBitmap(Landroid/graphics/Bitmap;)V

    int-to-float v0, v7

    const v2, 0x3f4ccccd    # 0.8f

    mul-float v0, v0, v2

    float-to-int v0, v0

    .line 3662
    invoke-virtual {v9, v0}, Lcom/android/launcher3/dragndrop/DragView;->ba(I)V

    goto :goto_3

    :cond_4
    if-eqz v0, :cond_5

    if-eqz p7, :cond_5

    .line 3664
    aget v0, v19, v16

    const/4 v2, 0x1

    aget v3, v19, v2

    invoke-static {v0, v3}, Ljava/lang/Math;->min(FF)F

    move-result v0

    aput v0, v19, v2

    aput v0, v19, v16

    goto :goto_4

    :cond_5
    :goto_3
    const/4 v2, 0x1

    .line 3667
    :goto_4
    iget-object v0, v15, Lcom/android/launcher3/Workspace;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->jq()Lcom/android/launcher3/dragndrop/DragLayer;

    move-result-object v0

    if-ne v10, v1, :cond_6

    .line 3669
    iget-object v0, v15, Lcom/android/launcher3/Workspace;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->jq()Lcom/android/launcher3/dragndrop/DragLayer;

    move-result-object v0

    const/4 v3, 0x0

    const v4, 0x3dcccccd    # 0.1f

    const v5, 0x3dcccccd    # 0.1f

    const/4 v6, 0x0

    move-object/from16 v1, p3

    move-object/from16 v2, v18

    move/from16 v17, v7

    move-object/from16 v7, p4

    move/from16 v8, v17

    invoke-virtual/range {v0 .. v8}, Lcom/android/launcher3/dragndrop/DragLayer;->a(Lcom/android/launcher3/dragndrop/DragView;[IFFFILjava/lang/Runnable;I)V

    goto :goto_6

    :cond_6
    move/from16 v17, v7

    if-ne v10, v2, :cond_7

    const/4 v12, 0x2

    goto :goto_5

    :cond_7
    const/4 v12, 0x0

    .line 3679
    :goto_5
    new-instance v14, Lcom/android/launcher3/Workspace$4;

    move-object/from16 v1, p4

    invoke-direct {v14, v15, v11, v1}, Lcom/android/launcher3/Workspace$4;-><init>(Lcom/android/launcher3/Workspace;Landroid/view/View;Ljava/lang/Runnable;)V

    .line 3690
    iget v3, v13, Landroid/graphics/Rect;->left:I

    iget v4, v13, Landroid/graphics/Rect;->top:I

    aget v5, v18, v16

    aget v6, v18, v2

    const/high16 v7, 0x3f800000    # 1.0f

    const/high16 v8, 0x3f800000    # 1.0f

    const/high16 v10, 0x3f800000    # 1.0f

    aget v11, v19, v16

    aget v13, v19, v2

    move-object/from16 v1, p3

    move v2, v3

    move v3, v4

    move v4, v5

    move v5, v6

    move v6, v7

    move v7, v8

    move v8, v10

    move v9, v11

    move v10, v13

    move-object v11, v14

    move/from16 v13, v17

    move-object/from16 v14, p0

    invoke-virtual/range {v0 .. v14}, Lcom/android/launcher3/dragndrop/DragLayer;->a(Lcom/android/launcher3/dragndrop/DragView;IIIIFFFFFLjava/lang/Runnable;IILandroid/view/View;)V

    :goto_6
    return-void
.end method

.method public a(Lcom/android/launcher3/graphics/DragPreviewProvider;)V
    .locals 0

    .line 2037
    iput-object p1, p0, Lcom/android/launcher3/Workspace;->Lc:Lcom/android/launcher3/graphics/DragPreviewProvider;

    return-void
.end method

.method public a(Lcom/android/launcher3/m$a;)V
    .locals 3

    const/4 v0, 0x0

    .line 2932
    iput-boolean v0, p0, Lcom/android/launcher3/Workspace;->Lo:Z

    .line 2933
    iput-boolean v0, p0, Lcom/android/launcher3/Workspace;->Lp:Z

    const/4 v1, 0x0

    .line 2935
    iput-object v1, p0, Lcom/android/launcher3/Workspace;->KL:Lcom/android/launcher3/CellLayout;

    .line 2936
    iget-object v1, p0, Lcom/android/launcher3/Workspace;->KO:[F

    invoke-virtual {p1, v1}, Lcom/android/launcher3/m$a;->a([F)[F

    move-result-object v1

    iput-object v1, p0, Lcom/android/launcher3/Workspace;->KO:[F

    .line 2937
    iget-object v1, p0, Lcom/android/launcher3/Workspace;->KO:[F

    aget v0, v1, v0

    iget-object v1, p0, Lcom/android/launcher3/Workspace;->KO:[F

    const/4 v2, 0x1

    aget v1, v1, v2

    invoke-virtual {p0, p1, v0, v1}, Lcom/android/launcher3/Workspace;->a(Lcom/android/launcher3/m$a;FF)Z

    return-void
.end method

.method public a(Lcom/android/launcher3/m$a;Lcom/android/launcher3/dragndrop/d;)V
    .locals 2

    .line 486
    iget-object v0, p0, Lcom/android/launcher3/Workspace;->Kz:Lcom/android/launcher3/CellLayout$a;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/android/launcher3/Workspace;->Kz:Lcom/android/launcher3/CellLayout$a;

    iget-object v0, v0, Lcom/android/launcher3/CellLayout$a;->tF:Landroid/view/View;

    if-eqz v0, :cond_0

    .line 487
    iget-object v0, p0, Lcom/android/launcher3/Workspace;->Kz:Lcom/android/launcher3/CellLayout$a;

    iget-object v0, v0, Lcom/android/launcher3/CellLayout$a;->tF:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    invoke-interface {v0}, Landroid/view/ViewParent;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Lcom/android/launcher3/CellLayout;

    .line 488
    iget-object v1, p0, Lcom/android/launcher3/Workspace;->Kz:Lcom/android/launcher3/CellLayout$a;

    iget-object v1, v1, Lcom/android/launcher3/CellLayout$a;->tF:Landroid/view/View;

    invoke-virtual {v0, v1}, Lcom/android/launcher3/CellLayout;->c(Landroid/view/View;)V

    .line 491
    :cond_0
    iget-object v0, p0, Lcom/android/launcher3/Workspace;->Lc:Lcom/android/launcher3/graphics/DragPreviewProvider;

    if-eqz v0, :cond_1

    .line 493
    iget-object v0, p0, Lcom/android/launcher3/Workspace;->Lc:Lcom/android/launcher3/graphics/DragPreviewProvider;

    iget-object v1, p0, Lcom/android/launcher3/Workspace;->mCanvas:Landroid/graphics/Canvas;

    invoke-virtual {v0, v1}, Lcom/android/launcher3/graphics/DragPreviewProvider;->generateDragOutline(Landroid/graphics/Canvas;)V

    :cond_1
    const/4 v0, 0x0

    .line 496
    invoke-virtual {p0, v0}, Lcom/android/launcher3/Workspace;->av(Z)V

    .line 497
    iget-object v1, p0, Lcom/android/launcher3/Workspace;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v1}, Lcom/android/launcher3/Launcher;->jI()V

    .line 498
    iget-object v1, p0, Lcom/android/launcher3/Workspace;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v1}, Lcom/android/launcher3/Launcher;->kg()V

    .line 499
    iget-object v1, p0, Lcom/android/launcher3/Workspace;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v1}, Lcom/android/launcher3/Launcher;->jK()V

    const/4 v1, 0x4

    .line 501
    invoke-static {v1}, Lcom/android/launcher3/InstallShortcutReceiver;->W(I)V

    .line 508
    iget-boolean p2, p2, Lcom/android/launcher3/dragndrop/d;->VL:Z

    if-eqz p2, :cond_3

    iget-object p2, p1, Lcom/android/launcher3/m$a;->wn:Lcom/android/launcher3/l;

    if-ne p2, p0, :cond_2

    goto :goto_0

    :cond_2
    const/4 p2, 0x0

    goto :goto_1

    :cond_3
    :goto_0
    const/4 p2, 0x1

    :goto_1
    if-eqz p2, :cond_4

    .line 511
    iput-boolean v0, p0, Lcom/android/launcher3/Workspace;->Ky:Z

    .line 512
    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->mM()V

    .line 514
    iget-object p2, p1, Lcom/android/launcher3/m$a;->wl:Lcom/android/launcher3/aa;

    iget p2, p2, Lcom/android/launcher3/aa;->ze:I

    if-ne p2, v1, :cond_4

    iget-object p2, p1, Lcom/android/launcher3/m$a;->wn:Lcom/android/launcher3/l;

    .line 534
    :cond_4
    iget-object p2, p0, Lcom/android/launcher3/Workspace;->pD:Lcom/android/launcher3/Launcher;

    invoke-static {p2}, Lcom/android/launcher3/AbstractFloatingView;->c(Lcom/android/launcher3/Launcher;)Lcom/android/launcher3/AbstractFloatingView;

    move-result-object p2

    if-nez p2, :cond_6

    .line 535
    iget-object p1, p1, Lcom/android/launcher3/m$a;->wn:Lcom/android/launcher3/l;

    if-ne p1, p0, :cond_5

    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->ns()Z

    move-result p1

    if-nez p1, :cond_6

    .line 536
    :cond_5
    iget-object p1, p0, Lcom/android/launcher3/Workspace;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {p1}, Lcom/android/launcher3/Launcher;->jP()V

    :cond_6
    return-void
.end method

.method protected a(Ljava/lang/String;II)V
    .locals 2

    .line 2963
    invoke-direct {p0, p0, p1, p2, p3}, Lcom/android/launcher3/Workspace;->a(Landroid/view/View;Ljava/lang/String;II)V

    const/4 v0, 0x0

    .line 2964
    :goto_0
    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_0

    .line 2965
    invoke-virtual {p0, v0}, Lcom/android/launcher3/Workspace;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-direct {p0, v1, p1, p2, p3}, Lcom/android/launcher3/Workspace;->a(Landroid/view/View;Ljava/lang/String;II)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method protected a(ZLcom/android/launcher3/Workspace$c;)V
    .locals 12

    .line 4092
    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->getAllShortcutAndWidgetContainers()Ljava/util/ArrayList;

    move-result-object v0

    .line 4093
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_5

    .line 4095
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/launcher3/ShortcutAndWidgetContainer;

    .line 4097
    invoke-virtual {v4}, Lcom/android/launcher3/ShortcutAndWidgetContainer;->getChildCount()I

    move-result v5

    const/4 v6, 0x0

    :goto_1
    if-ge v6, v5, :cond_4

    .line 4099
    invoke-virtual {v4, v6}, Lcom/android/launcher3/ShortcutAndWidgetContainer;->getChildAt(I)Landroid/view/View;

    move-result-object v7

    .line 4100
    invoke-virtual {v7}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/android/launcher3/aa;

    if-eqz p1, :cond_2

    .line 4101
    instance-of v9, v8, Lcom/android/launcher3/q;

    if-eqz v9, :cond_2

    instance-of v9, v7, Lcom/android/launcher3/folder/FolderIcon;

    if-eqz v9, :cond_2

    .line 4102
    check-cast v7, Lcom/android/launcher3/folder/FolderIcon;

    .line 4103
    invoke-interface {p2, v8, v7}, Lcom/android/launcher3/Workspace$c;->evaluate(Lcom/android/launcher3/aa;Landroid/view/View;)Z

    move-result v8

    if-eqz v8, :cond_0

    return-void

    .line 4106
    :cond_0
    invoke-virtual {v7}, Lcom/android/launcher3/folder/FolderIcon;->getFolder()Lcom/android/launcher3/folder/Folder;

    move-result-object v7

    invoke-virtual {v7}, Lcom/android/launcher3/folder/Folder;->getItemsInReadingOrder()Ljava/util/ArrayList;

    move-result-object v7

    .line 4108
    invoke-virtual {v7}, Ljava/util/ArrayList;->size()I

    move-result v8

    const/4 v9, 0x0

    :goto_2
    if-ge v9, v8, :cond_3

    .line 4110
    invoke-virtual {v7, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Landroid/view/View;

    .line 4111
    invoke-virtual {v10}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lcom/android/launcher3/aa;

    .line 4112
    invoke-interface {p2, v11, v10}, Lcom/android/launcher3/Workspace$c;->evaluate(Lcom/android/launcher3/aa;Landroid/view/View;)Z

    move-result v10

    if-eqz v10, :cond_1

    return-void

    :cond_1
    add-int/lit8 v9, v9, 0x1

    goto :goto_2

    .line 4117
    :cond_2
    invoke-interface {p2, v8, v7}, Lcom/android/launcher3/Workspace$c;->evaluate(Lcom/android/launcher3/aa;Landroid/view/View;)Z

    move-result v7

    if-eqz v7, :cond_3

    return-void

    :cond_3
    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    :cond_4
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_5
    return-void
.end method

.method public a(ZLjava/lang/Runnable;IZ)V
    .locals 2

    .line 939
    iget-object v0, p0, Lcom/android/launcher3/Workspace;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->jG()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    if-lez p3, :cond_1

    .line 945
    new-instance v0, Lcom/android/launcher3/Workspace$19;

    invoke-direct {v0, p0, p1, p2, p4}, Lcom/android/launcher3/Workspace$19;-><init>(Lcom/android/launcher3/Workspace;ZLjava/lang/Runnable;Z)V

    int-to-long p1, p3

    invoke-virtual {p0, v0, p1, p2}, Lcom/android/launcher3/Workspace;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    .line 957
    :cond_1
    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->mR()Z

    move-result p1

    if-eqz p1, :cond_3

    .line 958
    iget-object p1, p0, Lcom/android/launcher3/Workspace;->Kw:Ljava/util/ArrayList;

    const-wide/16 v0, -0xc9

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p3

    invoke-virtual {p1, p3}, Ljava/util/ArrayList;->indexOf(Ljava/lang/Object;)I

    move-result p1

    .line 959
    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->getNextPage()I

    move-result p3

    const/16 v0, 0x96

    if-ne p3, p1, :cond_2

    .line 960
    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->getNextPage()I

    move-result p1

    add-int/lit8 p1, p1, -0x1

    const/16 p3, 0x190

    invoke-virtual {p0, p1, p3}, Lcom/android/launcher3/Workspace;->u(II)V

    .line 961
    invoke-virtual {p0, p3, v0, p2, p4}, Lcom/android/launcher3/Workspace;->b(IILjava/lang/Runnable;Z)V

    goto :goto_0

    .line 964
    :cond_2
    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->getNextPage()I

    move-result p1

    const/4 p3, 0x0

    invoke-virtual {p0, p1, p3}, Lcom/android/launcher3/Workspace;->u(II)V

    .line 965
    invoke-virtual {p0, p3, v0, p2, p4}, Lcom/android/launcher3/Workspace;->b(IILjava/lang/Runnable;Z)V

    :goto_0
    return-void

    :cond_3
    if-eqz p2, :cond_4

    .line 976
    invoke-interface {p2}, Ljava/lang/Runnable;->run()V

    :cond_4
    return-void
.end method

.method protected a([I)V
    .locals 0

    .line 2047
    invoke-direct {p0, p1}, Lcom/android/launcher3/Workspace;->b([I)V

    return-void
.end method

.method protected a(Landroid/view/View;JLcom/android/launcher3/CellLayout;[IFZLcom/android/launcher3/dragndrop/DragView;Ljava/lang/Runnable;)Z
    .locals 19

    move-object/from16 v0, p0

    move-object/from16 v2, p4

    .line 2585
    iget v3, v0, Lcom/android/launcher3/Workspace;->Lq:F

    const/4 v9, 0x0

    cmpl-float v3, p6, v3

    if-lez v3, :cond_0

    return v9

    .line 2587
    :cond_0
    aget v3, p5, v9

    const/4 v10, 0x1

    aget v4, p5, v10

    invoke-virtual {v2, v3, v4}, Lcom/android/launcher3/CellLayout;->i(II)Landroid/view/View;

    move-result-object v13

    .line 2590
    iget-object v3, v0, Lcom/android/launcher3/Workspace;->Kz:Lcom/android/launcher3/CellLayout$a;

    if-eqz v3, :cond_1

    .line 2591
    iget-object v3, v0, Lcom/android/launcher3/Workspace;->Kz:Lcom/android/launcher3/CellLayout$a;

    iget-object v3, v3, Lcom/android/launcher3/CellLayout$a;->tF:Landroid/view/View;

    invoke-virtual {v0, v3}, Lcom/android/launcher3/Workspace;->F(Landroid/view/View;)Lcom/android/launcher3/CellLayout;

    move-result-object v3

    .line 2592
    iget-object v4, v0, Lcom/android/launcher3/Workspace;->Kz:Lcom/android/launcher3/CellLayout$a;

    iget v4, v4, Lcom/android/launcher3/CellLayout$a;->tN:I

    aget v5, p5, v9

    if-ne v4, v5, :cond_1

    iget-object v4, v0, Lcom/android/launcher3/Workspace;->Kz:Lcom/android/launcher3/CellLayout$a;

    iget v4, v4, Lcom/android/launcher3/CellLayout$a;->tO:I

    aget v5, p5, v10

    if-ne v4, v5, :cond_1

    if-ne v3, v2, :cond_1

    const/4 v3, 0x1

    goto :goto_0

    :cond_1
    const/4 v3, 0x0

    :goto_0
    if-eqz v13, :cond_7

    if-nez v3, :cond_7

    .line 2596
    iget-boolean v3, v0, Lcom/android/launcher3/Workspace;->Lo:Z

    if-nez v3, :cond_2

    goto/16 :goto_2

    .line 2598
    :cond_2
    iput-boolean v9, v0, Lcom/android/launcher3/Workspace;->Lo:Z

    .line 2599
    invoke-virtual {v0, v2}, Lcom/android/launcher3/Workspace;->c(Lcom/android/launcher3/CellLayout;)J

    move-result-wide v5

    .line 2601
    invoke-virtual {v13}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v3

    instance-of v3, v3, Lcom/android/launcher3/bb;

    .line 2602
    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v4

    instance-of v4, v4, Lcom/android/launcher3/bb;

    if-eqz v3, :cond_6

    if-eqz v4, :cond_6

    .line 2605
    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v3

    move-object v14, v3

    check-cast v14, Lcom/android/launcher3/bb;

    .line 2606
    invoke-virtual {v13}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v3

    move-object v12, v3

    check-cast v12, Lcom/android/launcher3/bb;

    if-nez p7, :cond_3

    .line 2609
    iget-object v3, v0, Lcom/android/launcher3/Workspace;->Kz:Lcom/android/launcher3/CellLayout$a;

    iget-object v3, v3, Lcom/android/launcher3/CellLayout$a;->tF:Landroid/view/View;

    invoke-virtual {v0, v3}, Lcom/android/launcher3/Workspace;->F(Landroid/view/View;)Lcom/android/launcher3/CellLayout;

    move-result-object v3

    iget-object v4, v0, Lcom/android/launcher3/Workspace;->Kz:Lcom/android/launcher3/CellLayout$a;

    iget-object v4, v4, Lcom/android/launcher3/CellLayout$a;->tF:Landroid/view/View;

    invoke-virtual {v3, v4}, Lcom/android/launcher3/CellLayout;->removeView(Landroid/view/View;)V

    .line 2612
    :cond_3
    new-instance v15, Landroid/graphics/Rect;

    invoke-direct {v15}, Landroid/graphics/Rect;-><init>()V

    .line 2613
    iget-object v3, v0, Lcom/android/launcher3/Workspace;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v3}, Lcom/android/launcher3/Launcher;->jq()Lcom/android/launcher3/dragndrop/DragLayer;

    move-result-object v3

    invoke-virtual {v3, v13, v15}, Lcom/android/launcher3/dragndrop/DragLayer;->a(Landroid/view/View;Landroid/graphics/Rect;)F

    move-result v17

    .line 2614
    invoke-virtual {v2, v13}, Lcom/android/launcher3/CellLayout;->removeView(Landroid/view/View;)V

    .line 2616
    iget-object v3, v0, Lcom/android/launcher3/Workspace;->pD:Lcom/android/launcher3/Launcher;

    aget v7, p5, v9

    aget v8, p5, v10

    move-object v1, v3

    move-object/from16 v2, p4

    move-wide/from16 v3, p2

    .line 2617
    invoke-virtual/range {v1 .. v8}, Lcom/android/launcher3/Launcher;->a(Lcom/android/launcher3/CellLayout;JJII)Lcom/android/launcher3/folder/FolderIcon;

    move-result-object v11

    const/4 v1, -0x1

    .line 2618
    iput v1, v12, Lcom/android/launcher3/bb;->tN:I

    .line 2619
    iput v1, v12, Lcom/android/launcher3/bb;->tO:I

    .line 2620
    iput v1, v14, Lcom/android/launcher3/bb;->tN:I

    .line 2621
    iput v1, v14, Lcom/android/launcher3/bb;->tO:I

    if-eqz p8, :cond_4

    const/4 v9, 0x1

    :cond_4
    if-eqz v9, :cond_5

    .line 2628
    iget-object v2, v0, Lcom/android/launcher3/Workspace;->Lm:Lcom/android/launcher3/folder/f;

    invoke-virtual {v11, v2}, Lcom/android/launcher3/folder/FolderIcon;->setFolderBackground(Lcom/android/launcher3/folder/f;)V

    .line 2629
    new-instance v2, Lcom/android/launcher3/folder/f;

    invoke-direct {v2}, Lcom/android/launcher3/folder/f;-><init>()V

    iput-object v2, v0, Lcom/android/launcher3/Workspace;->Lm:Lcom/android/launcher3/folder/f;

    move-object v2, v15

    move-object/from16 v15, p8

    move-object/from16 v16, v2

    move-object/from16 v18, p9

    .line 2630
    invoke-virtual/range {v11 .. v18}, Lcom/android/launcher3/folder/FolderIcon;->a(Lcom/android/launcher3/bb;Landroid/view/View;Lcom/android/launcher3/bb;Lcom/android/launcher3/dragndrop/DragView;Landroid/graphics/Rect;FLjava/lang/Runnable;)V

    goto :goto_1

    .line 2633
    :cond_5
    invoke-virtual {v11, v13}, Lcom/android/launcher3/folder/FolderIcon;->J(Landroid/view/View;)Landroid/graphics/drawable/Drawable;

    .line 2634
    invoke-virtual {v11, v12}, Lcom/android/launcher3/folder/FolderIcon;->g(Lcom/android/launcher3/bb;)V

    .line 2635
    invoke-virtual {v11, v14}, Lcom/android/launcher3/folder/FolderIcon;->g(Lcom/android/launcher3/bb;)V

    :goto_1
    return v10

    :cond_6
    return v9

    :cond_7
    :goto_2
    return v9
.end method

.method protected a(Landroid/view/View;Lcom/android/launcher3/CellLayout;[IFLcom/android/launcher3/m$a;Z)Z
    .locals 1

    .line 2644
    iget p1, p0, Lcom/android/launcher3/Workspace;->Lq:F

    const/4 v0, 0x0

    cmpl-float p1, p4, p1

    if-lez p1, :cond_0

    return v0

    .line 2647
    :cond_0
    aget p1, p3, v0

    const/4 p4, 0x1

    aget p3, p3, p4

    invoke-virtual {p2, p1, p3}, Lcom/android/launcher3/CellLayout;->i(II)Landroid/view/View;

    move-result-object p1

    .line 2648
    iget-boolean p2, p0, Lcom/android/launcher3/Workspace;->Lp:Z

    if-nez p2, :cond_1

    return v0

    .line 2650
    :cond_1
    iput-boolean v0, p0, Lcom/android/launcher3/Workspace;->Lp:Z

    .line 2652
    instance-of p2, p1, Lcom/android/launcher3/folder/FolderIcon;

    if-eqz p2, :cond_3

    .line 2653
    check-cast p1, Lcom/android/launcher3/folder/FolderIcon;

    .line 2654
    iget-object p2, p5, Lcom/android/launcher3/m$a;->wl:Lcom/android/launcher3/aa;

    invoke-virtual {p1, p2}, Lcom/android/launcher3/folder/FolderIcon;->g(Lcom/android/launcher3/aa;)Z

    move-result p2

    if-eqz p2, :cond_3

    .line 2655
    invoke-virtual {p1, p5}, Lcom/android/launcher3/folder/FolderIcon;->e(Lcom/android/launcher3/m$a;)V

    if-nez p6, :cond_2

    .line 2659
    iget-object p1, p0, Lcom/android/launcher3/Workspace;->Kz:Lcom/android/launcher3/CellLayout$a;

    iget-object p1, p1, Lcom/android/launcher3/CellLayout$a;->tF:Landroid/view/View;

    invoke-virtual {p0, p1}, Lcom/android/launcher3/Workspace;->F(Landroid/view/View;)Lcom/android/launcher3/CellLayout;

    move-result-object p1

    iget-object p2, p0, Lcom/android/launcher3/Workspace;->Kz:Lcom/android/launcher3/CellLayout$a;

    iget-object p2, p2, Lcom/android/launcher3/CellLayout$a;->tF:Landroid/view/View;

    invoke-virtual {p1, p2}, Lcom/android/launcher3/CellLayout;->removeView(Landroid/view/View;)V

    :cond_2
    return p4

    :cond_3
    return v0
.end method

.method a(Lcom/android/launcher3/aa;Landroid/view/View;)Z
    .locals 4

    const/4 v0, 0x0

    if-eqz p2, :cond_1

    .line 2567
    invoke-virtual {p2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    check-cast v1, Lcom/android/launcher3/CellLayout$LayoutParams;

    .line 2568
    iget-boolean v2, v1, Lcom/android/launcher3/CellLayout$LayoutParams;->tR:Z

    if-eqz v2, :cond_1

    iget v2, v1, Lcom/android/launcher3/CellLayout$LayoutParams;->tP:I

    iget v3, v1, Lcom/android/launcher3/CellLayout$LayoutParams;->tN:I

    if-ne v2, v3, :cond_0

    iget v2, v1, Lcom/android/launcher3/CellLayout$LayoutParams;->tQ:I

    iget v1, v1, Lcom/android/launcher3/CellLayout$LayoutParams;->tO:I

    if-eq v2, v1, :cond_1

    :cond_0
    return v0

    .line 2573
    :cond_1
    instance-of v1, p2, Lcom/android/launcher3/folder/FolderIcon;

    if-eqz v1, :cond_2

    .line 2574
    check-cast p2, Lcom/android/launcher3/folder/FolderIcon;

    .line 2575
    invoke-virtual {p2, p1}, Lcom/android/launcher3/folder/FolderIcon;->g(Lcom/android/launcher3/aa;)Z

    move-result p1

    if-eqz p1, :cond_2

    const/4 p1, 0x1

    return p1

    :cond_2
    return v0
.end method

.method a(Lcom/android/launcher3/aa;Landroid/view/View;Z)Z
    .locals 4

    const/4 v0, 0x0

    if-eqz p2, :cond_1

    .line 2532
    invoke-virtual {p2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    check-cast v1, Lcom/android/launcher3/CellLayout$LayoutParams;

    .line 2533
    iget-boolean v2, v1, Lcom/android/launcher3/CellLayout$LayoutParams;->tR:Z

    if-eqz v2, :cond_1

    iget v2, v1, Lcom/android/launcher3/CellLayout$LayoutParams;->tP:I

    iget v3, v1, Lcom/android/launcher3/CellLayout$LayoutParams;->tN:I

    if-ne v2, v3, :cond_0

    iget v2, v1, Lcom/android/launcher3/CellLayout$LayoutParams;->tQ:I

    iget v1, v1, Lcom/android/launcher3/CellLayout$LayoutParams;->tO:I

    if-eq v2, v1, :cond_1

    :cond_0
    return v0

    .line 2539
    :cond_1
    iget-object v1, p0, Lcom/android/launcher3/Workspace;->Kz:Lcom/android/launcher3/CellLayout$a;

    const/4 v2, 0x1

    if-eqz v1, :cond_2

    .line 2540
    iget-object v1, p0, Lcom/android/launcher3/Workspace;->Kz:Lcom/android/launcher3/CellLayout$a;

    iget-object v1, v1, Lcom/android/launcher3/CellLayout$a;->tF:Landroid/view/View;

    if-ne p2, v1, :cond_2

    const/4 v1, 0x1

    goto :goto_0

    :cond_2
    const/4 v1, 0x0

    :goto_0
    if-eqz p2, :cond_7

    if-nez v1, :cond_7

    if-eqz p3, :cond_3

    .line 2543
    iget-boolean p3, p0, Lcom/android/launcher3/Workspace;->Lo:Z

    if-nez p3, :cond_3

    goto :goto_3

    .line 2547
    :cond_3
    invoke-virtual {p2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p2

    instance-of p2, p2, Lcom/android/launcher3/bb;

    .line 2548
    iget p3, p1, Lcom/android/launcher3/aa;->ze:I

    if-eqz p3, :cond_5

    iget p3, p1, Lcom/android/launcher3/aa;->ze:I

    if-eq p3, v2, :cond_5

    iget p1, p1, Lcom/android/launcher3/aa;->ze:I

    const/4 p3, 0x6

    if-ne p1, p3, :cond_4

    goto :goto_1

    :cond_4
    const/4 p1, 0x0

    goto :goto_2

    :cond_5
    :goto_1
    const/4 p1, 0x1

    :goto_2
    if-eqz p2, :cond_6

    if-eqz p1, :cond_6

    const/4 v0, 0x1

    :cond_6
    return v0

    :cond_7
    :goto_3
    return v0
.end method

.method a(Lcom/android/launcher3/aa;Lcom/android/launcher3/CellLayout;[IF)Z
    .locals 2

    .line 2558
    iget v0, p0, Lcom/android/launcher3/Workspace;->Lq:F

    const/4 v1, 0x0

    cmpl-float p4, p4, v0

    if-lez p4, :cond_0

    return v1

    .line 2560
    :cond_0
    aget p4, p3, v1

    const/4 v0, 0x1

    aget p3, p3, v0

    invoke-virtual {p2, p4, p3}, Lcom/android/launcher3/CellLayout;->i(II)Landroid/view/View;

    move-result-object p2

    .line 2561
    invoke-virtual {p0, p1, p2}, Lcom/android/launcher3/Workspace;->a(Lcom/android/launcher3/aa;Landroid/view/View;)Z

    move-result p1

    return p1
.end method

.method a(Lcom/android/launcher3/aa;Lcom/android/launcher3/CellLayout;[IFZ)Z
    .locals 2

    .line 2524
    iget v0, p0, Lcom/android/launcher3/Workspace;->Lq:F

    const/4 v1, 0x0

    cmpl-float p4, p4, v0

    if-lez p4, :cond_0

    return v1

    .line 2526
    :cond_0
    aget p4, p3, v1

    const/4 v0, 0x1

    aget p3, p3, v0

    invoke-virtual {p2, p4, p3}, Lcom/android/launcher3/CellLayout;->i(II)Landroid/view/View;

    move-result-object p2

    .line 2527
    invoke-virtual {p0, p1, p2, p5}, Lcom/android/launcher3/Workspace;->a(Lcom/android/launcher3/aa;Landroid/view/View;Z)Z

    move-result p1

    return p1
.end method

.method protected a(Lcom/android/launcher3/m$a;FF)Z
    .locals 5

    .line 3216
    iget-object p3, p0, Lcom/android/launcher3/Workspace;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {p3}, Lcom/android/launcher3/Launcher;->ju()Lcom/android/launcher3/Hotseat;

    move-result-object p3

    if-eqz p3, :cond_0

    invoke-virtual {p0, p1}, Lcom/android/launcher3/Workspace;->h(Lcom/android/launcher3/m$a;)Z

    move-result p3

    if-nez p3, :cond_0

    .line 3217
    iget p3, p1, Lcom/android/launcher3/m$a;->x:I

    iget v0, p1, Lcom/android/launcher3/m$a;->y:I

    invoke-virtual {p0, p3, v0}, Lcom/android/launcher3/Workspace;->w(II)Z

    move-result p3

    if-eqz p3, :cond_0

    .line 3218
    iget-object p3, p0, Lcom/android/launcher3/Workspace;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {p3}, Lcom/android/launcher3/Launcher;->ju()Lcom/android/launcher3/Hotseat;

    move-result-object p3

    invoke-virtual {p3}, Lcom/android/launcher3/Hotseat;->getLayout()Lcom/android/launcher3/CellLayout;

    move-result-object p3

    goto :goto_0

    :cond_0
    const/4 p3, 0x0

    .line 3222
    :goto_0
    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->getNextPage()I

    move-result v0

    const/4 v1, -0x1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-nez p3, :cond_2

    .line 3223
    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->lB()Z

    move-result v4

    if-nez v4, :cond_2

    .line 3225
    iget-object p3, p0, Lcom/android/launcher3/Workspace;->KP:[F

    iget v4, p1, Lcom/android/launcher3/m$a;->x:I

    int-to-float v4, v4

    invoke-static {p2, v4}, Ljava/lang/Math;->min(FF)F

    move-result v4

    aput v4, p3, v2

    .line 3226
    iget-object p3, p0, Lcom/android/launcher3/Workspace;->KP:[F

    iget v4, p1, Lcom/android/launcher3/m$a;->y:I

    int-to-float v4, v4

    aput v4, p3, v3

    .line 3227
    iget-boolean p3, p0, Lcom/android/launcher3/Workspace;->mIsRtl:Z

    if-eqz p3, :cond_1

    const/4 p3, 0x1

    goto :goto_1

    :cond_1
    const/4 p3, -0x1

    :goto_1
    add-int/2addr p3, v0

    iget-object v4, p0, Lcom/android/launcher3/Workspace;->KP:[F

    invoke-virtual {p0, p3, v4}, Lcom/android/launcher3/Workspace;->b(I[F)Lcom/android/launcher3/CellLayout;

    move-result-object p3

    :cond_2
    if-nez p3, :cond_4

    .line 3230
    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->lB()Z

    move-result v4

    if-nez v4, :cond_4

    .line 3232
    iget-object p3, p0, Lcom/android/launcher3/Workspace;->KP:[F

    iget v4, p1, Lcom/android/launcher3/m$a;->x:I

    int-to-float v4, v4

    invoke-static {p2, v4}, Ljava/lang/Math;->max(FF)F

    move-result p2

    aput p2, p3, v2

    .line 3233
    iget-object p2, p0, Lcom/android/launcher3/Workspace;->KP:[F

    iget p1, p1, Lcom/android/launcher3/m$a;->y:I

    int-to-float p1, p1

    aput p1, p2, v3

    .line 3234
    iget-boolean p1, p0, Lcom/android/launcher3/Workspace;->mIsRtl:Z

    if-eqz p1, :cond_3

    goto :goto_2

    :cond_3
    const/4 v1, 0x1

    :goto_2
    add-int/2addr v1, v0

    iget-object p1, p0, Lcom/android/launcher3/Workspace;->KP:[F

    invoke-virtual {p0, v1, p1}, Lcom/android/launcher3/Workspace;->b(I[F)Lcom/android/launcher3/CellLayout;

    move-result-object p3

    :cond_4
    if-nez p3, :cond_5

    .line 3238
    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->nj()I

    move-result p1

    if-lt v0, p1, :cond_5

    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->getPageCount()I

    move-result p1

    if-ge v0, p1, :cond_5

    .line 3239
    invoke-virtual {p0, v0}, Lcom/android/launcher3/Workspace;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    move-object p3, p1

    check-cast p3, Lcom/android/launcher3/CellLayout;

    .line 3241
    :cond_5
    iget-object p1, p0, Lcom/android/launcher3/Workspace;->KJ:Lcom/android/launcher3/CellLayout;

    if-eq p3, p1, :cond_6

    if-eqz p3, :cond_6

    invoke-virtual {p3}, Lcom/android/launcher3/CellLayout;->hr()Z

    move-result p1

    if-eqz p1, :cond_6

    .line 3242
    invoke-virtual {p0, p3}, Lcom/android/launcher3/Workspace;->setCurrentDropLayout(Lcom/android/launcher3/CellLayout;)V

    .line 3243
    invoke-virtual {p0, p3}, Lcom/android/launcher3/Workspace;->setCurrentDragOverlappingLayout(Lcom/android/launcher3/CellLayout;)V

    return v3

    :cond_6
    return v2
.end method

.method a(IIIILcom/android/launcher3/CellLayout;[I)[I
    .locals 6

    move-object v0, p5

    move v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move-object v5, p6

    .line 3736
    invoke-virtual/range {v0 .. v5}, Lcom/android/launcher3/CellLayout;->b(IIII[I)[I

    move-result-object p1

    return-object p1
.end method

.method public a(Lcom/android/launcher3/aa;ZZ)[I
    .locals 11

    .line 434
    iget-object v0, p0, Lcom/android/launcher3/Workspace;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->gT()Lcom/android/launcher3/k;

    move-result-object v0

    iget v0, v0, Lcom/android/launcher3/k;->vs:F

    const/4 v1, 0x2

    .line 435
    new-array v1, v1, [I

    .line 436
    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->getChildCount()I

    move-result v2

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-lez v2, :cond_6

    .line 438
    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->nj()I

    move-result v2

    invoke-virtual {p0, v2}, Lcom/android/launcher3/Workspace;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    move-object v6, v2

    check-cast v6, Lcom/android/launcher3/CellLayout;

    .line 439
    iget v2, p1, Lcom/android/launcher3/aa;->ze:I

    const/4 v5, 0x4

    if-ne v2, v5, :cond_0

    const/4 v2, 0x1

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    const/4 v7, 0x0

    const/4 v8, 0x0

    .line 441
    iget v9, p1, Lcom/android/launcher3/aa;->spanX:I

    iget v10, p1, Lcom/android/launcher3/aa;->spanY:I

    move-object v5, p0

    invoke-virtual/range {v5 .. v10}, Lcom/android/launcher3/Workspace;->a(Lcom/android/launcher3/CellLayout;IIII)Landroid/graphics/Rect;

    move-result-object p1

    const/high16 v5, 0x3f800000    # 1.0f

    if-eqz v2, :cond_1

    .line 445
    iget-object v5, p0, Lcom/android/launcher3/Workspace;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v5}, Lcom/android/launcher3/Launcher;->gT()Lcom/android/launcher3/k;

    move-result-object v5

    .line 446
    iget-object v6, v5, Lcom/android/launcher3/k;->we:Landroid/graphics/PointF;

    iget v6, v6, Landroid/graphics/PointF;->x:F

    iget-object v5, v5, Lcom/android/launcher3/k;->we:Landroid/graphics/PointF;

    iget v5, v5, Landroid/graphics/PointF;->y:F

    invoke-static {p1, v6, v5}, Lcom/android/launcher3/bf;->a(Landroid/graphics/Rect;FF)F

    move-result v5

    .line 448
    :cond_1
    invoke-virtual {p1}, Landroid/graphics/Rect;->width()I

    move-result v6

    aput v6, v1, v4

    .line 449
    invoke-virtual {p1}, Landroid/graphics/Rect;->height()I

    move-result p1

    aput p1, v1, v3

    if-eqz v2, :cond_2

    if-eqz p3, :cond_2

    .line 452
    aget p1, v1, v4

    int-to-float p1, p1

    div-float/2addr p1, v5

    float-to-int p1, p1

    aput p1, v1, v4

    .line 453
    aget p1, v1, v3

    int-to-float p1, p1

    div-float/2addr p1, v5

    float-to-int p1, p1

    aput p1, v1, v3

    :cond_2
    if-eqz p2, :cond_3

    .line 457
    aget p1, v1, v4

    int-to-float p1, p1

    mul-float p1, p1, v0

    float-to-int p1, p1

    aput p1, v1, v4

    .line 458
    aget p1, v1, v3

    int-to-float p1, p1

    mul-float p1, p1, v0

    float-to-int p1, p1

    aput p1, v1, v3

    .line 460
    :cond_3
    aget p1, v1, v4

    const/4 p2, 0x5

    if-gtz p1, :cond_4

    aput p2, v1, v4

    .line 463
    :cond_4
    aget p1, v1, v3

    if-gtz p1, :cond_5

    aput p2, v1, v3

    :cond_5
    return-object v1

    :cond_6
    const p1, 0x7fffffff

    aput p1, v1, v4

    aput p1, v1, v3

    return-object v1
.end method

.method public aA(I)Lcom/android/launcher3/LauncherAppWidgetHostView;
    .locals 1

    .line 3987
    new-instance v0, Lcom/android/launcher3/Workspace$9;

    invoke-direct {v0, p0, p1}, Lcom/android/launcher3/Workspace$9;-><init>(Lcom/android/launcher3/Workspace;I)V

    invoke-virtual {p0, v0}, Lcom/android/launcher3/Workspace;->a(Lcom/android/launcher3/Workspace$c;)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/android/launcher3/LauncherAppWidgetHostView;

    return-object p1
.end method

.method protected aA(Z)V
    .locals 1

    .line 4298
    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->getServicePage()Lcom/android/launcher3/CellLayout;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 4300
    invoke-virtual {p0, v0}, Lcom/android/launcher3/Workspace;->indexOfChild(Landroid/view/View;)I

    move-result v0

    if-eqz p1, :cond_0

    .line 4302
    invoke-virtual {p0, v0}, Lcom/android/launcher3/Workspace;->ar(I)V

    goto :goto_0

    .line 4304
    :cond_0
    invoke-virtual {p0, v0}, Lcom/android/launcher3/Workspace;->setCurrentPage(I)V

    .line 4306
    :goto_0
    invoke-virtual {p0, v0}, Lcom/android/launcher3/Workspace;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 4308
    invoke-virtual {p1}, Landroid/view/View;->requestFocus()Z

    :cond_1
    return-void
.end method

.method protected aB(Z)V
    .locals 1

    .line 4314
    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->getServantPage()Lcom/android/launcher3/CellLayout;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 4316
    invoke-virtual {p0, v0}, Lcom/android/launcher3/Workspace;->indexOfChild(Landroid/view/View;)I

    move-result v0

    if-eqz p1, :cond_0

    .line 4318
    invoke-virtual {p0, v0}, Lcom/android/launcher3/Workspace;->ar(I)V

    goto :goto_0

    .line 4320
    :cond_0
    invoke-virtual {p0, v0}, Lcom/android/launcher3/Workspace;->setCurrentPage(I)V

    .line 4322
    :goto_0
    invoke-virtual {p0, v0}, Lcom/android/launcher3/Workspace;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 4324
    invoke-virtual {p1}, Landroid/view/View;->requestFocus()Z

    :cond_1
    return-void
.end method

.method protected ab(Z)V
    .locals 2

    .line 4282
    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->ni()Z

    move-result v0

    if-eqz v0, :cond_1

    const-wide/16 v0, -0x12d

    .line 4283
    invoke-virtual {p0, v0, v1}, Lcom/android/launcher3/Workspace;->v(J)I

    move-result v0

    if-eqz p1, :cond_0

    .line 4285
    invoke-virtual {p0, v0}, Lcom/android/launcher3/Workspace;->ar(I)V

    goto :goto_0

    .line 4287
    :cond_0
    invoke-virtual {p0, v0}, Lcom/android/launcher3/Workspace;->setCurrentPage(I)V

    .line 4289
    :goto_0
    invoke-virtual {p0, v0}, Lcom/android/launcher3/Workspace;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 4291
    invoke-virtual {p1}, Landroid/view/View;->requestFocus()Z

    .line 4294
    :cond_1
    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->nq()V

    return-void
.end method

.method protected ak(I)V
    .locals 4

    .line 1686
    invoke-super {p0, p1}, Lcom/android/launcher3/PagedView;->ak(I)V

    .line 1687
    iget v0, p0, Lcom/android/launcher3/Workspace;->FN:I

    const/4 v1, 0x1

    if-eq p1, v0, :cond_1

    .line 1688
    iget v0, p0, Lcom/android/launcher3/Workspace;->FN:I

    const/4 v2, 0x3

    if-ge p1, v0, :cond_0

    const/4 v0, 0x4

    goto :goto_0

    :cond_0
    const/4 v0, 0x3

    .line 1689
    :goto_0
    iget-object v3, p0, Lcom/android/launcher3/Workspace;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v3}, Lcom/android/launcher3/Launcher;->gV()Ldef/he;

    move-result-object v3

    invoke-virtual {v3, v2, v0, v1, p1}, Ldef/he;->c(IIII)V

    .line 1692
    :cond_1
    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->ni()Z

    move-result p1

    const/4 v0, 0x0

    if-eqz p1, :cond_2

    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->getNextPage()I

    move-result p1

    if-nez p1, :cond_2

    iget-boolean p1, p0, Lcom/android/launcher3/Workspace;->KG:Z

    if-nez p1, :cond_2

    .line 1693
    iput-boolean v1, p0, Lcom/android/launcher3/Workspace;->KG:Z

    .line 1694
    iget-object p1, p0, Lcom/android/launcher3/Workspace;->KF:Lcom/android/launcher3/Launcher$a;

    if-eqz p1, :cond_3

    .line 1695
    iget-object p1, p0, Lcom/android/launcher3/Workspace;->KF:Lcom/android/launcher3/Launcher$a;

    invoke-interface {p1, v0}, Lcom/android/launcher3/Launcher$a;->ag(Z)V

    .line 1696
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/android/launcher3/Workspace;->Ks:J

    goto :goto_1

    .line 1698
    :cond_2
    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->ni()Z

    move-result p1

    if-eqz p1, :cond_3

    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->getNextPage()I

    move-result p1

    if-eqz p1, :cond_3

    iget-boolean p1, p0, Lcom/android/launcher3/Workspace;->KG:Z

    if-eqz p1, :cond_3

    .line 1699
    iput-boolean v0, p0, Lcom/android/launcher3/Workspace;->KG:Z

    .line 1700
    iget-object p1, p0, Lcom/android/launcher3/Workspace;->KF:Lcom/android/launcher3/Launcher$a;

    if-eqz p1, :cond_3

    .line 1701
    iget-object p1, p0, Lcom/android/launcher3/Workspace;->KF:Lcom/android/launcher3/Launcher$a;

    invoke-interface {p1}, Lcom/android/launcher3/Launcher$a;->onHide()V

    :cond_3
    :goto_1
    return-void
.end method

.method public announceForAccessibility(Ljava/lang/CharSequence;)V
    .locals 1

    .line 1794
    iget-object v0, p0, Lcom/android/launcher3/Workspace;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->jM()Z

    move-result v0

    if-nez v0, :cond_0

    .line 1795
    invoke-super {p0, p1}, Lcom/android/launcher3/PagedView;->announceForAccessibility(Ljava/lang/CharSequence;)V

    :cond_0
    return-void
.end method

.method protected ap(I)Z
    .locals 2

    .line 1548
    iget v0, p0, Lcom/android/launcher3/Workspace;->LW:F

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Ljava/lang/Float;->compare(FF)I

    move-result v0

    if-nez v0, :cond_0

    .line 1549
    invoke-super {p0, p1}, Lcom/android/launcher3/PagedView;->ap(I)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public au(Z)V
    .locals 1

    const/4 v0, 0x0

    .line 3844
    iput-boolean v0, p0, Lcom/android/launcher3/Workspace;->LN:Z

    .line 3845
    iput-boolean p1, p0, Lcom/android/launcher3/Workspace;->LO:Z

    .line 3846
    iget-object p1, p0, Lcom/android/launcher3/Workspace;->LM:Ljava/lang/Runnable;

    if-eqz p1, :cond_0

    .line 3847
    iget-object p1, p0, Lcom/android/launcher3/Workspace;->LM:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    :cond_0
    return-void
.end method

.method protected av(Z)V
    .locals 4

    .line 1941
    iget-object v0, p0, Lcom/android/launcher3/Workspace;->KX:Lcom/android/launcher3/Workspace$State;

    sget-object v1, Lcom/android/launcher3/Workspace$State;->OVERVIEW:Lcom/android/launcher3/Workspace$State;

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eq v0, v1, :cond_1

    iget-boolean v0, p0, Lcom/android/launcher3/Workspace;->KY:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    if-nez p1, :cond_3

    if-nez v0, :cond_3

    .line 1942
    iget-boolean p1, p0, Lcom/android/launcher3/Workspace;->KZ:Z

    if-nez p1, :cond_3

    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->lB()Z

    move-result p1

    if-eqz p1, :cond_2

    goto :goto_2

    :cond_2
    const/4 v2, 0x0

    .line 1944
    :cond_3
    :goto_2
    iget-boolean p1, p0, Lcom/android/launcher3/Workspace;->La:Z

    if-eq v2, p1, :cond_5

    .line 1945
    iput-boolean v2, p0, Lcom/android/launcher3/Workspace;->La:Z

    .line 1946
    iget-boolean p1, p0, Lcom/android/launcher3/Workspace;->La:Z

    if-eqz p1, :cond_4

    .line 1947
    invoke-direct {p0}, Lcom/android/launcher3/Workspace;->no()V

    goto :goto_4

    :cond_4
    const/4 p1, 0x0

    .line 1949
    :goto_3
    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->getPageCount()I

    move-result v0

    if-ge p1, v0, :cond_5

    .line 1950
    invoke-virtual {p0, p1}, Lcom/android/launcher3/Workspace;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/android/launcher3/CellLayout;

    .line 1951
    invoke-virtual {v0, v3}, Lcom/android/launcher3/CellLayout;->U(Z)V

    add-int/lit8 p1, p1, 0x1

    goto :goto_3

    :cond_5
    :goto_4
    return-void
.end method

.method public aw(Z)V
    .locals 2

    const/4 v0, 0x1

    .line 2277
    iput-boolean v0, p0, Lcom/android/launcher3/Workspace;->KY:Z

    const/4 v1, 0x0

    .line 2278
    iput v1, p0, Lcom/android/launcher3/Workspace;->LL:F

    if-eqz p1, :cond_0

    .line 2281
    iput-boolean v0, p0, Lcom/android/launcher3/Workspace;->LV:Z

    .line 2283
    :cond_0
    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->invalidate()V

    const/4 p1, 0x0

    .line 2285
    invoke-virtual {p0, p1}, Lcom/android/launcher3/Workspace;->av(Z)V

    .line 2286
    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->nx()V

    return-void
.end method

.method public ax(I)J
    .locals 2

    if-ltz p1, :cond_0

    .line 1074
    iget-object v0, p0, Lcom/android/launcher3/Workspace;->Kw:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge p1, v0, :cond_0

    .line 1075
    iget-object v0, p0, Lcom/android/launcher3/Workspace;->Kw:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    return-wide v0

    :cond_0
    const-wide/16 v0, -0x1

    return-wide v0
.end method

.method public ay(I)V
    .locals 1

    .line 2118
    iget-object v0, p0, Lcom/android/launcher3/Workspace;->LX:Lcom/android/launcher3/bi;

    invoke-virtual {v0, p1}, Lcom/android/launcher3/bi;->ay(I)V

    return-void
.end method

.method public az(I)V
    .locals 2

    .line 3879
    iget-object v0, p0, Lcom/android/launcher3/Workspace;->LI:Landroid/util/SparseArray;

    if-eqz v0, :cond_0

    .line 3880
    iget-object v0, p0, Lcom/android/launcher3/Workspace;->LJ:Ljava/util/ArrayList;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 3881
    invoke-virtual {p0, p1}, Lcom/android/launcher3/Workspace;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/android/launcher3/CellLayout;

    if-eqz p1, :cond_0

    .line 3883
    iget-object v0, p0, Lcom/android/launcher3/Workspace;->LI:Landroid/util/SparseArray;

    invoke-virtual {p1, v0}, Lcom/android/launcher3/CellLayout;->b(Landroid/util/SparseArray;)V

    :cond_0
    return-void
.end method

.method protected az(Z)V
    .locals 2

    .line 4267
    invoke-direct {p0}, Lcom/android/launcher3/Workspace;->getDefaultPage()I

    move-result v0

    .line 4268
    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->nm()Z

    move-result v1

    if-nez v1, :cond_1

    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->getNextPage()I

    move-result v1

    if-eq v1, v0, :cond_1

    if-eqz p1, :cond_0

    .line 4270
    invoke-virtual {p0, v0}, Lcom/android/launcher3/Workspace;->ar(I)V

    goto :goto_0

    .line 4272
    :cond_0
    invoke-virtual {p0, v0}, Lcom/android/launcher3/Workspace;->setCurrentPage(I)V

    .line 4275
    :cond_1
    :goto_0
    invoke-virtual {p0, v0}, Lcom/android/launcher3/Workspace;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_2

    .line 4277
    invoke-virtual {p1}, Landroid/view/View;->requestFocus()Z

    :cond_2
    return-void
.end method

.method public b(Lcom/android/launcher3/Workspace$State;ZLdef/gl;)Landroid/animation/Animator;
    .locals 2

    .line 2192
    iget-object v0, p0, Lcom/android/launcher3/Workspace;->KX:Lcom/android/launcher3/Workspace$State;

    .line 2195
    iput-object p1, p0, Lcom/android/launcher3/Workspace;->KX:Lcom/android/launcher3/Workspace$State;

    .line 2198
    iget-object v1, p0, Lcom/android/launcher3/Workspace;->LX:Lcom/android/launcher3/bi;

    invoke-virtual {v1, v0, p1, p2, p3}, Lcom/android/launcher3/bi;->a(Lcom/android/launcher3/Workspace$State;Lcom/android/launcher3/Workspace$State;ZLdef/gl;)Landroid/animation/AnimatorSet;

    move-result-object p3

    .line 2201
    iget-boolean v0, v0, Lcom/android/launcher3/Workspace$State;->shouldUpdateWidget:Z

    if-nez v0, :cond_0

    iget-boolean p1, p1, Lcom/android/launcher3/Workspace$State;->shouldUpdateWidget:Z

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 2204
    :goto_0
    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->nt()V

    if-eqz p1, :cond_1

    .line 2207
    iget-object p1, p0, Lcom/android/launcher3/Workspace;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {p1}, Lcom/android/launcher3/Launcher;->kf()V

    .line 2210
    :cond_1
    iget-object p1, p0, Lcom/android/launcher3/Workspace;->KX:Lcom/android/launcher3/Workspace$State;

    iget-boolean p1, p1, Lcom/android/launcher3/Workspace$State;->hasMultipleVisiblePages:Z

    invoke-virtual {p0, p1}, Lcom/android/launcher3/Workspace;->aw(Z)V

    .line 2212
    new-instance p1, Lcom/android/launcher3/Workspace$e;

    const/4 v0, 0x0

    invoke-direct {p1, p0, v0}, Lcom/android/launcher3/Workspace$e;-><init>(Lcom/android/launcher3/Workspace;Lcom/android/launcher3/Workspace$1;)V

    if-eqz p2, :cond_2

    const/4 p2, 0x2

    .line 2214
    new-array p2, p2, [F

    fill-array-data p2, :array_0

    invoke-static {p2}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object p2

    .line 2215
    invoke-virtual {p2, p1}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 2217
    invoke-virtual {p3, p2}, Landroid/animation/AnimatorSet;->play(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    .line 2218
    invoke-virtual {p3, p1}, Landroid/animation/AnimatorSet;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    goto :goto_1

    .line 2220
    :cond_2
    invoke-virtual {p1, v0}, Lcom/android/launcher3/Workspace$e;->onAnimationStart(Landroid/animation/Animator;)V

    .line 2221
    invoke-virtual {p1, v0}, Lcom/android/launcher3/Workspace$e;->onAnimationEnd(Landroid/animation/Animator;)V

    :goto_1
    return-object p3

    nop

    :array_0
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method public b(Lcom/android/launcher3/aa;Landroid/view/View;)Landroid/graphics/Bitmap;
    .locals 8

    .line 3576
    iget-object v0, p0, Lcom/android/launcher3/Workspace;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->jt()Lcom/android/launcher3/Workspace;

    move-result-object v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-virtual {v0, p1, v2, v1}, Lcom/android/launcher3/Workspace;->a(Lcom/android/launcher3/aa;ZZ)[I

    move-result-object p1

    .line 3577
    invoke-virtual {p2}, Landroid/view/View;->getVisibility()I

    move-result v0

    .line 3578
    invoke-virtual {p2, v2}, Landroid/view/View;->setVisibility(I)V

    .line 3580
    aget v3, p1, v2

    const/high16 v4, 0x40000000    # 2.0f

    invoke-static {v3, v4}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v3

    .line 3581
    aget v5, p1, v1

    invoke-static {v5, v4}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v4

    .line 3582
    aget v5, p1, v2

    aget v6, p1, v1

    sget-object v7, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v5, v6, v7}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v5

    .line 3584
    iget-object v6, p0, Lcom/android/launcher3/Workspace;->mCanvas:Landroid/graphics/Canvas;

    invoke-virtual {v6, v5}, Landroid/graphics/Canvas;->setBitmap(Landroid/graphics/Bitmap;)V

    .line 3586
    invoke-virtual {p2, v3, v4}, Landroid/view/View;->measure(II)V

    .line 3587
    aget v3, p1, v2

    aget p1, p1, v1

    invoke-virtual {p2, v2, v2, v3, p1}, Landroid/view/View;->layout(IIII)V

    .line 3588
    iget-object p1, p0, Lcom/android/launcher3/Workspace;->mCanvas:Landroid/graphics/Canvas;

    invoke-virtual {p2, p1}, Landroid/view/View;->draw(Landroid/graphics/Canvas;)V

    .line 3589
    iget-object p1, p0, Lcom/android/launcher3/Workspace;->mCanvas:Landroid/graphics/Canvas;

    const/4 v1, 0x0

    invoke-virtual {p1, v1}, Landroid/graphics/Canvas;->setBitmap(Landroid/graphics/Bitmap;)V

    .line 3590
    invoke-virtual {p2, v0}, Landroid/view/View;->setVisibility(I)V

    return-object v5
.end method

.method public b(I[F)Lcom/android/launcher3/CellLayout;
    .locals 3

    .line 3253
    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->nj()I

    move-result v0

    if-lt p1, v0, :cond_0

    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->getPageCount()I

    move-result v0

    if-ge p1, v0, :cond_0

    .line 3254
    invoke-virtual {p0, p1}, Lcom/android/launcher3/Workspace;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/android/launcher3/CellLayout;

    .line 3255
    invoke-virtual {p0, p1, p2}, Lcom/android/launcher3/Workspace;->a(Landroid/view/View;[F)V

    const/4 v0, 0x0

    .line 3256
    aget v1, p2, v0

    const/4 v2, 0x0

    cmpl-float v1, v1, v2

    if-ltz v1, :cond_0

    aget v0, p2, v0

    invoke-virtual {p1}, Lcom/android/launcher3/CellLayout;->getWidth()I

    move-result v1

    int-to-float v1, v1

    cmpg-float v0, v0, v1

    if-gtz v0, :cond_0

    const/4 v0, 0x1

    aget v1, p2, v0

    cmpl-float v1, v1, v2

    if-ltz v1, :cond_0

    aget p2, p2, v0

    .line 3257
    invoke-virtual {p1}, Lcom/android/launcher3/CellLayout;->getHeight()I

    move-result v0

    int-to-float v0, v0

    cmpg-float p2, p2, v0

    if-gtz p2, :cond_0

    return-object p1

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method protected b(IILjava/lang/Runnable;Z)V
    .locals 7

    const-string v0, "alpha"

    const/4 v1, 0x1

    .line 983
    new-array v2, v1, [F

    const/4 v3, 0x0

    const/4 v4, 0x0

    aput v3, v2, v4

    invoke-static {v0, v2}, Landroid/animation/PropertyValuesHolder;->ofFloat(Ljava/lang/String;[F)Landroid/animation/PropertyValuesHolder;

    move-result-object v0

    const-string v2, "backgroundAlpha"

    .line 984
    new-array v5, v1, [F

    aput v3, v5, v4

    invoke-static {v2, v5}, Landroid/animation/PropertyValuesHolder;->ofFloat(Ljava/lang/String;[F)Landroid/animation/PropertyValuesHolder;

    move-result-object v2

    .line 986
    iget-object v3, p0, Lcom/android/launcher3/Workspace;->Kv:Lcom/android/launcher3/util/n;

    const-wide/16 v5, -0xc9

    invoke-virtual {v3, v5, v6}, Lcom/android/launcher3/util/n;->get(J)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/launcher3/CellLayout;

    .line 988
    new-instance v5, Lcom/android/launcher3/Workspace$20;

    invoke-direct {v5, p0, v3, p4}, Lcom/android/launcher3/Workspace$20;-><init>(Lcom/android/launcher3/Workspace;Lcom/android/launcher3/CellLayout;Z)V

    iput-object v5, p0, Lcom/android/launcher3/Workspace;->Kx:Ljava/lang/Runnable;

    const/4 p4, 0x2

    .line 1004
    new-array p4, p4, [Landroid/animation/PropertyValuesHolder;

    aput-object v0, p4, v4

    aput-object v2, p4, v1

    invoke-static {v3, p4}, Landroid/animation/ObjectAnimator;->ofPropertyValuesHolder(Ljava/lang/Object;[Landroid/animation/PropertyValuesHolder;)Landroid/animation/ObjectAnimator;

    move-result-object p4

    int-to-long v0, p2

    .line 1005
    invoke-virtual {p4, v0, v1}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    int-to-long p1, p1

    .line 1006
    invoke-virtual {p4, p1, p2}, Landroid/animation/ObjectAnimator;->setStartDelay(J)V

    .line 1007
    new-instance p1, Lcom/android/launcher3/Workspace$21;

    invoke-direct {p1, p0, p3}, Lcom/android/launcher3/Workspace$21;-><init>(Lcom/android/launcher3/Workspace;Ljava/lang/Runnable;)V

    invoke-virtual {p4, p1}, Landroid/animation/ObjectAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 1018
    invoke-virtual {p4}, Landroid/animation/ObjectAnimator;->start()V

    return-void
.end method

.method public b(Landroid/view/View;Lcom/android/launcher3/aa;)V
    .locals 10

    .line 1166
    iget-wide v2, p2, Lcom/android/launcher3/aa;->tH:J

    iget-wide v4, p2, Lcom/android/launcher3/aa;->tG:J

    iget v6, p2, Lcom/android/launcher3/aa;->tN:I

    iget v7, p2, Lcom/android/launcher3/aa;->tO:I

    iget v8, p2, Lcom/android/launcher3/aa;->spanX:I

    iget v9, p2, Lcom/android/launcher3/aa;->spanY:I

    move-object v0, p0

    move-object v1, p1

    invoke-virtual/range {v0 .. v9}, Lcom/android/launcher3/Workspace;->a(Landroid/view/View;JJIIII)V

    return-void
.end method

.method b(Landroid/view/View;[F)V
    .locals 3

    const/4 v0, 0x0

    .line 3104
    aget v1, p2, v0

    invoke-virtual {p1}, Landroid/view/View;->getLeft()I

    move-result v2

    int-to-float v2, v2

    add-float/2addr v1, v2

    aput v1, p2, v0

    const/4 v0, 0x1

    .line 3105
    aget v1, p2, v0

    invoke-virtual {p1}, Landroid/view/View;->getTop()I

    move-result p1

    int-to-float p1, p1

    add-float/2addr v1, p1

    aput v1, p2, v0

    return-void
.end method

.method public b(Lcom/android/launcher3/Workspace$c;)V
    .locals 4
    .param p1    # Lcom/android/launcher3/Workspace$c;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 4606
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 4607
    new-instance v1, Lcom/android/launcher3/-$$Lambda$Workspace$oJ3fU2Ew1ErnrcVzfN4OLmxkACg;

    invoke-direct {v1, p1, v0}, Lcom/android/launcher3/-$$Lambda$Workspace$oJ3fU2Ew1ErnrcVzfN4OLmxkACg;-><init>(Lcom/android/launcher3/Workspace$c;Ljava/util/List;)V

    const/4 p1, 0x1

    invoke-virtual {p0, p1, v1}, Lcom/android/launcher3/Workspace;->a(ZLcom/android/launcher3/Workspace$c;)V

    .line 4613
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/support/v4/util/Pair;

    .line 4614
    iget-object v2, p0, Lcom/android/launcher3/Workspace;->pD:Lcom/android/launcher3/Launcher;

    iget-object v3, v1, Landroid/support/v4/util/Pair;->second:Ljava/lang/Object;

    check-cast v3, Landroid/view/View;

    iget-object v1, v1, Landroid/support/v4/util/Pair;->first:Ljava/lang/Object;

    check-cast v1, Lcom/android/launcher3/aa;

    invoke-virtual {v2, v3, v1, p1}, Lcom/android/launcher3/Launcher;->a(Landroid/view/View;Lcom/android/launcher3/aa;Z)Z

    goto :goto_0

    :cond_0
    return-void
.end method

.method public b(Lcom/android/launcher3/m$a;)V
    .locals 25

    move-object/from16 v9, p0

    move-object/from16 v8, p1

    .line 3115
    invoke-direct/range {p0 .. p0}, Lcom/android/launcher3/Workspace;->ny()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 3118
    :cond_0
    iget-object v7, v8, Lcom/android/launcher3/m$a;->wl:Lcom/android/launcher3/aa;

    if-nez v7, :cond_1

    return-void

    .line 3127
    :cond_1
    iget v0, v7, Lcom/android/launcher3/aa;->spanX:I

    if-ltz v0, :cond_d

    iget v0, v7, Lcom/android/launcher3/aa;->spanY:I

    if-ltz v0, :cond_d

    .line 3129
    iget-object v0, v9, Lcom/android/launcher3/Workspace;->KO:[F

    invoke-virtual {v8, v0}, Lcom/android/launcher3/m$a;->a([F)[F

    move-result-object v0

    iput-object v0, v9, Lcom/android/launcher3/Workspace;->KO:[F

    .line 3131
    iget-object v0, v9, Lcom/android/launcher3/Workspace;->Kz:Lcom/android/launcher3/CellLayout$a;

    if-nez v0, :cond_2

    const/4 v0, 0x0

    :goto_0
    move-object/from16 v21, v0

    goto :goto_1

    :cond_2
    iget-object v0, v9, Lcom/android/launcher3/Workspace;->Kz:Lcom/android/launcher3/CellLayout$a;

    iget-object v0, v0, Lcom/android/launcher3/CellLayout$a;->tF:Landroid/view/View;

    goto :goto_0

    .line 3132
    :goto_1
    iget-object v0, v9, Lcom/android/launcher3/Workspace;->KO:[F

    const/16 v17, 0x0

    aget v0, v0, v17

    iget-object v1, v9, Lcom/android/launcher3/Workspace;->KO:[F

    const/4 v15, 0x1

    aget v1, v1, v15

    invoke-virtual {v9, v8, v0, v1}, Lcom/android/launcher3/Workspace;->a(Lcom/android/launcher3/m$a;FF)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 3133
    iget-object v0, v9, Lcom/android/launcher3/Workspace;->pD:Lcom/android/launcher3/Launcher;

    iget-object v1, v9, Lcom/android/launcher3/Workspace;->KJ:Lcom/android/launcher3/CellLayout;

    invoke-virtual {v0, v1}, Lcom/android/launcher3/Launcher;->k(Landroid/view/View;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 3134
    iget-object v0, v9, Lcom/android/launcher3/Workspace;->KQ:Lcom/android/launcher3/dragndrop/i;

    invoke-virtual {v0}, Lcom/android/launcher3/dragndrop/i;->cancel()V

    goto :goto_2

    .line 3136
    :cond_3
    iget-object v0, v9, Lcom/android/launcher3/Workspace;->KQ:Lcom/android/launcher3/dragndrop/i;

    iget-object v1, v9, Lcom/android/launcher3/Workspace;->KJ:Lcom/android/launcher3/CellLayout;

    invoke-virtual {v0, v1}, Lcom/android/launcher3/dragndrop/i;->f(Lcom/android/launcher3/CellLayout;)V

    .line 3141
    :cond_4
    :goto_2
    iget-object v0, v9, Lcom/android/launcher3/Workspace;->KJ:Lcom/android/launcher3/CellLayout;

    if-eqz v0, :cond_c

    .line 3143
    iget-object v0, v9, Lcom/android/launcher3/Workspace;->pD:Lcom/android/launcher3/Launcher;

    iget-object v1, v9, Lcom/android/launcher3/Workspace;->KJ:Lcom/android/launcher3/CellLayout;

    invoke-virtual {v0, v1}, Lcom/android/launcher3/Launcher;->k(Landroid/view/View;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 3144
    iget-object v0, v9, Lcom/android/launcher3/Workspace;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->ju()Lcom/android/launcher3/Hotseat;

    move-result-object v0

    iget-object v1, v9, Lcom/android/launcher3/Workspace;->KO:[F

    invoke-virtual {v9, v0, v1}, Lcom/android/launcher3/Workspace;->a(Lcom/android/launcher3/Hotseat;[F)V

    goto :goto_3

    .line 3146
    :cond_5
    iget-object v0, v9, Lcom/android/launcher3/Workspace;->KJ:Lcom/android/launcher3/CellLayout;

    iget-object v1, v9, Lcom/android/launcher3/Workspace;->KO:[F

    invoke-virtual {v9, v0, v1}, Lcom/android/launcher3/Workspace;->a(Landroid/view/View;[F)V

    .line 3149
    :goto_3
    iget v0, v7, Lcom/android/launcher3/aa;->spanX:I

    .line 3150
    iget v1, v7, Lcom/android/launcher3/aa;->spanY:I

    .line 3151
    iget v2, v7, Lcom/android/launcher3/aa;->zf:I

    if-lez v2, :cond_6

    iget v2, v7, Lcom/android/launcher3/aa;->zg:I

    if-lez v2, :cond_6

    .line 3152
    iget v0, v7, Lcom/android/launcher3/aa;->zf:I

    .line 3153
    iget v1, v7, Lcom/android/launcher3/aa;->zg:I

    :cond_6
    move/from16 v22, v0

    move/from16 v23, v1

    .line 3156
    iget-object v0, v9, Lcom/android/launcher3/Workspace;->KO:[F

    aget v0, v0, v17

    float-to-int v1, v0

    iget-object v0, v9, Lcom/android/launcher3/Workspace;->KO:[F

    aget v0, v0, v15

    float-to-int v2, v0

    iget-object v5, v9, Lcom/android/launcher3/Workspace;->KJ:Lcom/android/launcher3/CellLayout;

    iget-object v6, v9, Lcom/android/launcher3/Workspace;->KC:[I

    move-object/from16 v0, p0

    move/from16 v3, v22

    move/from16 v4, v23

    invoke-virtual/range {v0 .. v6}, Lcom/android/launcher3/Workspace;->a(IIIILcom/android/launcher3/CellLayout;[I)[I

    move-result-object v0

    iput-object v0, v9, Lcom/android/launcher3/Workspace;->KC:[I

    .line 3159
    iget-object v0, v9, Lcom/android/launcher3/Workspace;->KC:[I

    aget v0, v0, v17

    .line 3160
    iget-object v1, v9, Lcom/android/launcher3/Workspace;->KC:[I

    aget v1, v1, v15

    .line 3162
    iget-object v2, v9, Lcom/android/launcher3/Workspace;->KC:[I

    aget v2, v2, v17

    iget-object v3, v9, Lcom/android/launcher3/Workspace;->KC:[I

    aget v3, v3, v15

    invoke-virtual {v9, v2, v3}, Lcom/android/launcher3/Workspace;->v(II)V

    .line 3164
    iget-object v2, v9, Lcom/android/launcher3/Workspace;->KJ:Lcom/android/launcher3/CellLayout;

    iget-object v3, v9, Lcom/android/launcher3/Workspace;->KO:[F

    aget v3, v3, v17

    iget-object v4, v9, Lcom/android/launcher3/Workspace;->KO:[F

    aget v4, v4, v15

    iget-object v5, v9, Lcom/android/launcher3/Workspace;->KC:[I

    invoke-virtual {v2, v3, v4, v5}, Lcom/android/launcher3/CellLayout;->a(FF[I)F

    move-result v2

    .line 3167
    iget-object v3, v9, Lcom/android/launcher3/Workspace;->KJ:Lcom/android/launcher3/CellLayout;

    iget-object v4, v9, Lcom/android/launcher3/Workspace;->KC:[I

    invoke-direct {v9, v3, v4, v2, v8}, Lcom/android/launcher3/Workspace;->a(Lcom/android/launcher3/CellLayout;[IFLcom/android/launcher3/m$a;)V

    .line 3169
    iget-object v10, v9, Lcom/android/launcher3/Workspace;->KJ:Lcom/android/launcher3/CellLayout;

    iget-object v2, v9, Lcom/android/launcher3/Workspace;->KO:[F

    aget v2, v2, v17

    float-to-int v11, v2

    iget-object v2, v9, Lcom/android/launcher3/Workspace;->KO:[F

    aget v2, v2, v15

    float-to-int v12, v2

    iget v13, v7, Lcom/android/launcher3/aa;->spanX:I

    iget v14, v7, Lcom/android/launcher3/aa;->spanY:I

    iget-object v2, v9, Lcom/android/launcher3/Workspace;->KC:[I

    const/4 v6, 0x1

    move-object/from16 v15, v21

    move-object/from16 v16, v2

    invoke-virtual/range {v10 .. v16}, Lcom/android/launcher3/CellLayout;->b(IIIILandroid/view/View;[I)Z

    move-result v24

    const/4 v15, 0x2

    if-nez v24, :cond_8

    .line 3174
    iget-object v0, v9, Lcom/android/launcher3/Workspace;->KJ:Lcom/android/launcher3/CellLayout;

    iget-object v2, v9, Lcom/android/launcher3/Workspace;->Lc:Lcom/android/launcher3/graphics/DragPreviewProvider;

    iget-object v1, v9, Lcom/android/launcher3/Workspace;->KC:[I

    aget v3, v1, v17

    iget-object v1, v9, Lcom/android/launcher3/Workspace;->KC:[I

    aget v4, v1, v6

    iget v5, v7, Lcom/android/launcher3/aa;->spanX:I

    iget v7, v7, Lcom/android/launcher3/aa;->spanY:I

    const/4 v10, 0x0

    move-object/from16 v1, v21

    const/4 v14, 0x1

    move v6, v7

    move v7, v10

    move-object/from16 v8, p1

    invoke-virtual/range {v0 .. v8}, Lcom/android/launcher3/CellLayout;->a(Landroid/view/View;Lcom/android/launcher3/graphics/DragPreviewProvider;IIIIZLcom/android/launcher3/m$a;)V

    :cond_7
    const/4 v11, 0x1

    const/4 v12, 0x2

    goto/16 :goto_4

    :cond_8
    const/4 v14, 0x1

    .line 3176
    iget v2, v9, Lcom/android/launcher3/Workspace;->LF:I

    if-eqz v2, :cond_9

    iget v2, v9, Lcom/android/launcher3/Workspace;->LF:I

    const/4 v3, 0x3

    if-ne v2, v3, :cond_7

    :cond_9
    iget-object v2, v9, Lcom/android/launcher3/Workspace;->Ll:Lcom/android/launcher3/a;

    .line 3177
    invoke-virtual {v2}, Lcom/android/launcher3/a;->gG()Z

    move-result v2

    if-nez v2, :cond_7

    iget v2, v9, Lcom/android/launcher3/Workspace;->LG:I

    if-ne v2, v0, :cond_a

    iget v0, v9, Lcom/android/launcher3/Workspace;->LH:I

    if-eq v0, v1, :cond_7

    .line 3180
    :cond_a
    new-array v0, v15, [I

    .line 3181
    iget-object v10, v9, Lcom/android/launcher3/Workspace;->KJ:Lcom/android/launcher3/CellLayout;

    iget-object v1, v9, Lcom/android/launcher3/Workspace;->KO:[F

    aget v1, v1, v17

    float-to-int v11, v1

    iget-object v1, v9, Lcom/android/launcher3/Workspace;->KO:[F

    aget v1, v1, v14

    float-to-int v12, v1

    iget v1, v7, Lcom/android/launcher3/aa;->spanX:I

    iget v2, v7, Lcom/android/launcher3/aa;->spanY:I

    iget-object v3, v9, Lcom/android/launcher3/Workspace;->KC:[I

    const/16 v20, 0x0

    move/from16 v13, v22

    const/4 v6, 0x1

    move/from16 v14, v23

    const/4 v5, 0x2

    move v15, v1

    move/from16 v16, v2

    move-object/from16 v17, v21

    move-object/from16 v18, v3

    move-object/from16 v19, v0

    invoke-virtual/range {v10 .. v20}, Lcom/android/launcher3/CellLayout;->a(IIIIIILandroid/view/View;[I[II)[I

    .line 3187
    new-instance v10, Lcom/android/launcher3/Workspace$d;

    iget-object v2, v9, Lcom/android/launcher3/Workspace;->KO:[F

    iget v11, v7, Lcom/android/launcher3/aa;->spanX:I

    iget v7, v7, Lcom/android/launcher3/aa;->spanY:I

    move-object v0, v10

    move-object/from16 v1, p0

    move/from16 v3, v22

    move/from16 v4, v23

    const/4 v12, 0x2

    move v5, v11

    const/4 v11, 0x1

    move v6, v7

    move-object/from16 v7, p1

    move-object/from16 v8, v21

    invoke-direct/range {v0 .. v8}, Lcom/android/launcher3/Workspace$d;-><init>(Lcom/android/launcher3/Workspace;[FIIIILcom/android/launcher3/m$a;Landroid/view/View;)V

    .line 3189
    iget-object v0, v9, Lcom/android/launcher3/Workspace;->Ll:Lcom/android/launcher3/a;

    invoke-virtual {v0, v10}, Lcom/android/launcher3/a;->a(Lcom/android/launcher3/aq;)V

    .line 3190
    iget-object v0, v9, Lcom/android/launcher3/Workspace;->Ll:Lcom/android/launcher3/a;

    const-wide/16 v1, 0x15e

    invoke-virtual {v0, v1, v2}, Lcom/android/launcher3/a;->o(J)V

    .line 3193
    :goto_4
    iget v0, v9, Lcom/android/launcher3/Workspace;->LF:I

    if-eq v0, v11, :cond_b

    iget v0, v9, Lcom/android/launcher3/Workspace;->LF:I

    if-eq v0, v12, :cond_b

    if-nez v24, :cond_c

    .line 3195
    :cond_b
    iget-object v0, v9, Lcom/android/launcher3/Workspace;->KJ:Lcom/android/launcher3/CellLayout;

    if-eqz v0, :cond_c

    .line 3196
    iget-object v0, v9, Lcom/android/launcher3/Workspace;->KJ:Lcom/android/launcher3/CellLayout;

    invoke-virtual {v0}, Lcom/android/launcher3/CellLayout;->hE()V

    :cond_c
    return-void

    .line 3128
    :cond_d
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "Improper spans found"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public b(Lcom/android/launcher3/util/k;)V
    .locals 11

    .line 4031
    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->getWorkspaceAndHotseatCellLayouts()Ljava/util/ArrayList;

    move-result-object v0

    .line 4032
    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_5

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/launcher3/CellLayout;

    .line 4033
    invoke-virtual {v1}, Lcom/android/launcher3/CellLayout;->getShortcutsAndWidgets()Lcom/android/launcher3/ShortcutAndWidgetContainer;

    move-result-object v2

    .line 4035
    new-instance v3, Lcom/android/launcher3/util/n;

    invoke-direct {v3}, Lcom/android/launcher3/util/n;-><init>()V

    .line 4036
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    const/4 v5, 0x0

    const/4 v6, 0x0

    .line 4037
    :goto_0
    invoke-virtual {v2}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v7

    if-ge v6, v7, :cond_2

    .line 4038
    invoke-virtual {v2, v6}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v7

    .line 4039
    invoke-virtual {v7}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v8

    instance-of v8, v8, Lcom/android/launcher3/aa;

    if-eqz v8, :cond_1

    .line 4040
    invoke-virtual {v7}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/android/launcher3/aa;

    .line 4041
    invoke-virtual {v4, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 4042
    iget-wide v8, v8, Lcom/android/launcher3/aa;->id:J

    invoke-virtual {v3, v8, v9, v7}, Lcom/android/launcher3/util/n;->put(JLjava/lang/Object;)V

    :cond_1
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 4046
    :cond_2
    invoke-virtual {p1, v4}, Lcom/android/launcher3/util/k;->b(Ljava/lang/Iterable;)Ljava/util/HashSet;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_3
    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_0

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/launcher3/aa;

    .line 4047
    iget-wide v6, v4, Lcom/android/launcher3/aa;->id:J

    invoke-virtual {v3, v6, v7}, Lcom/android/launcher3/util/n;->get(J)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/view/View;

    if-eqz v6, :cond_4

    .line 4052
    invoke-virtual {v1, v6}, Lcom/android/launcher3/CellLayout;->removeViewInLayout(Landroid/view/View;)V

    .line 4053
    instance-of v4, v6, Lcom/android/launcher3/m;

    if-eqz v4, :cond_3

    .line 4054
    iget-object v4, p0, Lcom/android/launcher3/Workspace;->zS:Lcom/android/launcher3/dragndrop/b;

    check-cast v6, Lcom/android/launcher3/m;

    invoke-virtual {v4, v6}, Lcom/android/launcher3/dragndrop/b;->c(Lcom/android/launcher3/m;)V

    goto :goto_1

    .line 4056
    :cond_4
    iget-wide v6, v4, Lcom/android/launcher3/aa;->tH:J

    const-wide/16 v8, 0x0

    cmp-long v10, v6, v8

    if-ltz v10, :cond_3

    .line 4058
    iget-wide v6, v4, Lcom/android/launcher3/aa;->tH:J

    invoke-virtual {v3, v6, v7}, Lcom/android/launcher3/util/n;->get(J)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/view/View;

    if-eqz v6, :cond_3

    .line 4060
    invoke-virtual {v6}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/android/launcher3/q;

    .line 4061
    invoke-virtual {v6}, Lcom/android/launcher3/q;->iw()V

    .line 4062
    check-cast v4, Lcom/android/launcher3/bb;

    invoke-virtual {v6, v4, v5}, Lcom/android/launcher3/q;->c(Lcom/android/launcher3/bb;Z)V

    goto :goto_1

    :cond_5
    return-void
.end method

.method public c(Lcom/android/launcher3/CellLayout;)J
    .locals 5

    .line 1062
    iget-object v0, p0, Lcom/android/launcher3/Workspace;->Kv:Lcom/android/launcher3/util/n;

    invoke-virtual {v0, p1}, Lcom/android/launcher3/util/n;->indexOfValue(Ljava/lang/Object;)I

    move-result p1

    int-to-long v0, p1

    const-wide/16 v2, -0x1

    cmp-long v4, v0, v2

    if-eqz v4, :cond_0

    .line 1064
    iget-object v0, p0, Lcom/android/launcher3/Workspace;->Kv:Lcom/android/launcher3/util/n;

    invoke-virtual {v0, p1}, Lcom/android/launcher3/util/n;->keyAt(I)J

    move-result-wide v0

    return-wide v0

    :cond_0
    return-wide v2
.end method

.method public c(Landroid/graphics/Rect;)V
    .locals 1

    .line 3389
    iget-object v0, p0, Lcom/android/launcher3/Workspace;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->jq()Lcom/android/launcher3/dragndrop/DragLayer;

    move-result-object v0

    invoke-virtual {v0, p0, p1}, Lcom/android/launcher3/dragndrop/DragLayer;->a(Landroid/view/View;Landroid/graphics/Rect;)F

    return-void
.end method

.method public c(Lcom/android/launcher3/m$a;)V
    .locals 2

    .line 2948
    iget-object p1, p0, Lcom/android/launcher3/Workspace;->KJ:Lcom/android/launcher3/CellLayout;

    iput-object p1, p0, Lcom/android/launcher3/Workspace;->KL:Lcom/android/launcher3/CellLayout;

    .line 2949
    iget p1, p0, Lcom/android/launcher3/Workspace;->LF:I

    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    .line 2950
    iput-boolean v0, p0, Lcom/android/launcher3/Workspace;->Lo:Z

    goto :goto_0

    .line 2951
    :cond_0
    iget p1, p0, Lcom/android/launcher3/Workspace;->LF:I

    const/4 v1, 0x2

    if-ne p1, v1, :cond_1

    .line 2952
    iput-boolean v0, p0, Lcom/android/launcher3/Workspace;->Lp:Z

    :cond_1
    :goto_0
    const/4 p1, 0x0

    .line 2956
    invoke-virtual {p0, p1}, Lcom/android/launcher3/Workspace;->setCurrentDropLayout(Lcom/android/launcher3/CellLayout;)V

    .line 2957
    invoke-virtual {p0, p1}, Lcom/android/launcher3/Workspace;->setCurrentDragOverlappingLayout(Lcom/android/launcher3/CellLayout;)V

    .line 2959
    iget-object p1, p0, Lcom/android/launcher3/Workspace;->KQ:Lcom/android/launcher3/dragndrop/i;

    invoke-virtual {p1}, Lcom/android/launcher3/dragndrop/i;->cancel()V

    return-void
.end method

.method public c(Ljava/util/HashSet;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/HashSet<",
            "Lcom/android/launcher3/aa;",
            ">;)V"
        }
    .end annotation

    .line 4212
    new-instance v0, Lcom/android/launcher3/Workspace$16;

    invoke-direct {v0, p0, p1}, Lcom/android/launcher3/Workspace$16;-><init>(Lcom/android/launcher3/Workspace;Ljava/util/HashSet;)V

    const/4 p1, 0x1

    invoke-virtual {p0, p1, v0}, Lcom/android/launcher3/Workspace;->a(ZLcom/android/launcher3/Workspace$c;)V

    return-void
.end method

.method public c(Ljava/util/Set;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Lcom/android/launcher3/util/u;",
            ">;)V"
        }
    .end annotation

    .line 4167
    new-instance v0, Lcom/android/launcher3/util/u;

    const/4 v1, 0x0

    invoke-direct {v0, v1, v1}, Lcom/android/launcher3/util/u;-><init>(Ljava/lang/String;Landroid/os/UserHandle;)V

    .line 4168
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    .line 4169
    new-instance v2, Lcom/android/launcher3/Workspace$14;

    invoke-direct {v2, p0, v0, p1, v1}, Lcom/android/launcher3/Workspace$14;-><init>(Lcom/android/launcher3/Workspace;Lcom/android/launcher3/util/u;Ljava/util/Set;Ljava/util/HashSet;)V

    const/4 p1, 0x1

    invoke-virtual {p0, p1, v2}, Lcom/android/launcher3/Workspace;->a(ZLcom/android/launcher3/Workspace$c;)V

    .line 4185
    new-instance p1, Lcom/android/launcher3/Workspace$15;

    invoke-direct {p1, p0, v1}, Lcom/android/launcher3/Workspace$15;-><init>(Lcom/android/launcher3/Workspace;Ljava/util/HashSet;)V

    const/4 v0, 0x0

    invoke-virtual {p0, v0, p1}, Lcom/android/launcher3/Workspace;->a(ZLcom/android/launcher3/Workspace$c;)V

    return-void
.end method

.method public computeScroll()V
    .locals 1

    .line 1774
    invoke-super {p0}, Lcom/android/launcher3/PagedView;->computeScroll()V

    .line 1775
    iget-boolean v0, p0, Lcom/android/launcher3/Workspace;->LZ:Z

    if-eqz v0, :cond_0

    .line 1776
    iget-object v0, p0, Lcom/android/launcher3/Workspace;->Le:Lcom/android/launcher3/util/ai;

    invoke-virtual {v0}, Lcom/android/launcher3/util/ai;->tm()V

    :cond_0
    return-void
.end method

.method public d(Lcom/android/launcher3/CellLayout;)V
    .locals 0

    .line 3705
    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->mV()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 3706
    iget p1, p0, Lcom/android/launcher3/Workspace;->LK:F

    invoke-virtual {p0, p1}, Lcom/android/launcher3/Workspace;->setScaleX(F)V

    .line 3707
    iget p1, p0, Lcom/android/launcher3/Workspace;->LK:F

    invoke-virtual {p0, p1}, Lcom/android/launcher3/Workspace;->setScaleY(F)V

    :cond_0
    return-void
.end method

.method public d(Lcom/android/launcher3/m$a;)Z
    .locals 21

    move-object/from16 v7, p0

    move-object/from16 v8, p1

    .line 2450
    iget-object v15, v7, Lcom/android/launcher3/Workspace;->KL:Lcom/android/launcher3/CellLayout;

    .line 2451
    iget-object v0, v8, Lcom/android/launcher3/m$a;->wn:Lcom/android/launcher3/l;

    const/16 v19, 0x1

    if-eq v0, v7, :cond_8

    const/16 v20, 0x0

    if-nez v15, :cond_0

    return v20

    .line 2456
    :cond_0
    invoke-direct/range {p0 .. p0}, Lcom/android/launcher3/Workspace;->ny()Z

    move-result v0

    if-nez v0, :cond_1

    return v20

    .line 2459
    :cond_1
    iget-object v0, v7, Lcom/android/launcher3/Workspace;->KO:[F

    invoke-virtual {v8, v0}, Lcom/android/launcher3/m$a;->a([F)[F

    move-result-object v0

    iput-object v0, v7, Lcom/android/launcher3/Workspace;->KO:[F

    .line 2462
    iget-object v0, v7, Lcom/android/launcher3/Workspace;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v0, v15}, Lcom/android/launcher3/Launcher;->k(Landroid/view/View;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 2463
    iget-object v0, v7, Lcom/android/launcher3/Workspace;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->ju()Lcom/android/launcher3/Hotseat;

    move-result-object v0

    iget-object v1, v7, Lcom/android/launcher3/Workspace;->KO:[F

    invoke-virtual {v7, v0, v1}, Lcom/android/launcher3/Workspace;->a(Lcom/android/launcher3/Hotseat;[F)V

    goto :goto_0

    .line 2465
    :cond_2
    iget-object v0, v7, Lcom/android/launcher3/Workspace;->KO:[F

    invoke-virtual {v7, v15, v0}, Lcom/android/launcher3/Workspace;->a(Landroid/view/View;[F)V

    .line 2470
    :goto_0
    iget-object v0, v7, Lcom/android/launcher3/Workspace;->Kz:Lcom/android/launcher3/CellLayout$a;

    if-eqz v0, :cond_3

    .line 2471
    iget-object v0, v7, Lcom/android/launcher3/Workspace;->Kz:Lcom/android/launcher3/CellLayout$a;

    .line 2472
    iget v1, v0, Lcom/android/launcher3/CellLayout$a;->spanX:I

    .line 2473
    iget v0, v0, Lcom/android/launcher3/CellLayout$a;->spanY:I

    move v14, v0

    move v13, v1

    goto :goto_1

    .line 2475
    :cond_3
    iget-object v0, v8, Lcom/android/launcher3/m$a;->wl:Lcom/android/launcher3/aa;

    iget v0, v0, Lcom/android/launcher3/aa;->spanX:I

    .line 2476
    iget-object v1, v8, Lcom/android/launcher3/m$a;->wl:Lcom/android/launcher3/aa;

    iget v1, v1, Lcom/android/launcher3/aa;->spanY:I

    move v13, v0

    move v14, v1

    .line 2481
    :goto_1
    iget-object v0, v8, Lcom/android/launcher3/m$a;->wl:Lcom/android/launcher3/aa;

    instance-of v0, v0, Lcom/android/launcher3/widget/b;

    if-eqz v0, :cond_4

    .line 2482
    iget-object v0, v8, Lcom/android/launcher3/m$a;->wl:Lcom/android/launcher3/aa;

    check-cast v0, Lcom/android/launcher3/widget/b;

    iget v0, v0, Lcom/android/launcher3/widget/b;->zf:I

    .line 2483
    iget-object v1, v8, Lcom/android/launcher3/m$a;->wl:Lcom/android/launcher3/aa;

    check-cast v1, Lcom/android/launcher3/widget/b;

    iget v1, v1, Lcom/android/launcher3/widget/b;->zg:I

    move v11, v0

    move v12, v1

    goto :goto_2

    :cond_4
    move v11, v13

    move v12, v14

    .line 2486
    :goto_2
    iget-object v0, v7, Lcom/android/launcher3/Workspace;->KO:[F

    aget v0, v0, v20

    float-to-int v1, v0

    iget-object v0, v7, Lcom/android/launcher3/Workspace;->KO:[F

    aget v0, v0, v19

    float-to-int v2, v0

    iget-object v6, v7, Lcom/android/launcher3/Workspace;->KC:[I

    move-object/from16 v0, p0

    move v3, v11

    move v4, v12

    move-object v5, v15

    invoke-virtual/range {v0 .. v6}, Lcom/android/launcher3/Workspace;->a(IIIILcom/android/launcher3/CellLayout;[I)[I

    move-result-object v0

    iput-object v0, v7, Lcom/android/launcher3/Workspace;->KC:[I

    .line 2489
    iget-object v0, v7, Lcom/android/launcher3/Workspace;->KO:[F

    aget v0, v0, v20

    iget-object v1, v7, Lcom/android/launcher3/Workspace;->KO:[F

    aget v1, v1, v19

    iget-object v2, v7, Lcom/android/launcher3/Workspace;->KC:[I

    invoke-virtual {v15, v0, v1, v2}, Lcom/android/launcher3/CellLayout;->a(FF[I)F

    move-result v6

    .line 2491
    iget-boolean v0, v7, Lcom/android/launcher3/Workspace;->Lo:Z

    if-eqz v0, :cond_5

    iget-object v1, v8, Lcom/android/launcher3/m$a;->wl:Lcom/android/launcher3/aa;

    iget-object v3, v7, Lcom/android/launcher3/Workspace;->KC:[I

    const/4 v5, 0x1

    move-object/from16 v0, p0

    move-object v2, v15

    move v4, v6

    invoke-virtual/range {v0 .. v5}, Lcom/android/launcher3/Workspace;->a(Lcom/android/launcher3/aa;Lcom/android/launcher3/CellLayout;[IFZ)Z

    move-result v0

    if-eqz v0, :cond_5

    return v19

    .line 2496
    :cond_5
    iget-boolean v0, v7, Lcom/android/launcher3/Workspace;->Lp:Z

    if-eqz v0, :cond_6

    iget-object v0, v8, Lcom/android/launcher3/m$a;->wl:Lcom/android/launcher3/aa;

    iget-object v1, v7, Lcom/android/launcher3/Workspace;->KC:[I

    invoke-virtual {v7, v0, v15, v1, v6}, Lcom/android/launcher3/Workspace;->a(Lcom/android/launcher3/aa;Lcom/android/launcher3/CellLayout;[IF)Z

    move-result v0

    if-eqz v0, :cond_6

    return v19

    :cond_6
    const/4 v0, 0x2

    .line 2501
    new-array v0, v0, [I

    .line 2502
    iget-object v1, v7, Lcom/android/launcher3/Workspace;->KO:[F

    aget v1, v1, v20

    float-to-int v9, v1

    iget-object v1, v7, Lcom/android/launcher3/Workspace;->KO:[F

    aget v1, v1, v19

    float-to-int v10, v1

    const/4 v1, 0x0

    iget-object v2, v7, Lcom/android/launcher3/Workspace;->KC:[I

    const/16 v18, 0x4

    move-object v8, v15

    move-object v3, v15

    move-object v15, v1

    move-object/from16 v16, v2

    move-object/from16 v17, v0

    invoke-virtual/range {v8 .. v18}, Lcom/android/launcher3/CellLayout;->a(IIIIIILandroid/view/View;[I[II)[I

    move-result-object v0

    iput-object v0, v7, Lcom/android/launcher3/Workspace;->KC:[I

    .line 2505
    iget-object v0, v7, Lcom/android/launcher3/Workspace;->KC:[I

    aget v0, v0, v20

    if-ltz v0, :cond_7

    iget-object v0, v7, Lcom/android/launcher3/Workspace;->KC:[I

    aget v0, v0, v19

    if-ltz v0, :cond_7

    const/4 v0, 0x1

    goto :goto_3

    :cond_7
    const/4 v0, 0x0

    :goto_3
    if-nez v0, :cond_9

    .line 2509
    invoke-virtual {v7, v3}, Lcom/android/launcher3/Workspace;->D(Landroid/view/View;)V

    return v20

    :cond_8
    move-object v3, v15

    .line 2514
    :cond_9
    invoke-virtual {v7, v3}, Lcom/android/launcher3/Workspace;->c(Lcom/android/launcher3/CellLayout;)J

    move-result-wide v0

    const-wide/16 v2, -0xc9

    cmp-long v4, v0, v2

    if-nez v4, :cond_a

    .line 2516
    invoke-virtual/range {p0 .. p0}, Lcom/android/launcher3/Workspace;->mS()J

    :cond_a
    return v19
.end method

.method protected dispatchRestoreInstanceState(Landroid/util/SparseArray;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/util/SparseArray<",
            "Landroid/os/Parcelable;",
            ">;)V"
        }
    .end annotation

    .line 3875
    iput-object p1, p0, Lcom/android/launcher3/Workspace;->LI:Landroid/util/SparseArray;

    return-void
.end method

.method public dispatchUnhandledMove(Landroid/view/View;I)Z
    .locals 1

    .line 1286
    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->nm()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->mW()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 1290
    :cond_0
    invoke-super {p0, p1, p2}, Lcom/android/launcher3/PagedView;->dispatchUnhandledMove(Landroid/view/View;I)Z

    move-result p1

    return p1

    :cond_1
    :goto_0
    const/4 p1, 0x0

    return p1
.end method

.method public e(JI)Lcom/android/launcher3/CellLayout;
    .locals 4

    .line 746
    iget-object v0, p0, Lcom/android/launcher3/Workspace;->Kv:Lcom/android/launcher3/util/n;

    invoke-virtual {v0, p1, p2}, Lcom/android/launcher3/util/n;->containsKey(J)Z

    move-result v0

    if-nez v0, :cond_1

    .line 751
    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    sget v1, Lcom/android/launcher3/ba$m;->workspace_screen:I

    const/4 v2, 0x0

    invoke-virtual {v0, v1, p0, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/android/launcher3/CellLayout;

    .line 753
    iget-object v1, p0, Lcom/android/launcher3/Workspace;->mLongClickListener:Landroid/view/View$OnLongClickListener;

    invoke-virtual {v0, v1}, Lcom/android/launcher3/CellLayout;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 754
    iget-object v1, p0, Lcom/android/launcher3/Workspace;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v0, v1}, Lcom/android/launcher3/CellLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 755
    invoke-virtual {v0, v2}, Lcom/android/launcher3/CellLayout;->setSoundEffectsEnabled(Z)V

    .line 757
    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->ns()Z

    move-result v1

    if-eqz v1, :cond_0

    const/high16 v1, 0x3f800000    # 1.0f

    .line 759
    invoke-virtual {v0, v1}, Lcom/android/launcher3/CellLayout;->setBackgroundAlpha(F)V

    .line 762
    :cond_0
    iget-object v1, p0, Lcom/android/launcher3/Workspace;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v1}, Lcom/android/launcher3/Launcher;->gT()Lcom/android/launcher3/k;

    move-result-object v1

    iget v1, v1, Lcom/android/launcher3/k;->vm:I

    .line 763
    iget-object v3, p0, Lcom/android/launcher3/Workspace;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v3}, Lcom/android/launcher3/Launcher;->gT()Lcom/android/launcher3/k;

    move-result-object v3

    iget v3, v3, Lcom/android/launcher3/k;->vn:I

    .line 764
    invoke-virtual {v0, v1, v2, v1, v3}, Lcom/android/launcher3/CellLayout;->setPadding(IIII)V

    .line 766
    iget-object v1, p0, Lcom/android/launcher3/Workspace;->Kv:Lcom/android/launcher3/util/n;

    invoke-virtual {v1, p1, p2, v0}, Lcom/android/launcher3/util/n;->put(JLjava/lang/Object;)V

    .line 767
    iget-object v1, p0, Lcom/android/launcher3/Workspace;->Kw:Ljava/util/ArrayList;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {v1, p3, p1}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    .line 768
    invoke-virtual {p0, v0, p3}, Lcom/android/launcher3/Workspace;->addView(Landroid/view/View;I)V

    return-object v0

    .line 747
    :cond_1
    new-instance p3, Ljava/lang/RuntimeException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Screen id "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p1, " already exists!"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p3, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p3
.end method

.method public e(Lcom/android/launcher3/CellLayout;)V
    .locals 5
    .param p1    # Lcom/android/launcher3/CellLayout;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 4521
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 4522
    invoke-virtual {p1}, Lcom/android/launcher3/CellLayout;->getShortcutsAndWidgets()Lcom/android/launcher3/ShortcutAndWidgetContainer;

    move-result-object v1

    const/4 v2, 0x0

    .line 4523
    :goto_0
    invoke-virtual {v1}, Lcom/android/launcher3/ShortcutAndWidgetContainer;->getChildCount()I

    move-result v3

    if-ge v2, v3, :cond_1

    .line 4524
    invoke-virtual {v1, v2}, Lcom/android/launcher3/ShortcutAndWidgetContainer;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    .line 4525
    invoke-virtual {v3}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v4

    instance-of v4, v4, Lcom/android/launcher3/aa;

    if-eqz v4, :cond_0

    .line 4526
    invoke-virtual {v3}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/launcher3/aa;

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 4529
    :cond_1
    invoke-virtual {p0, p1}, Lcom/android/launcher3/Workspace;->c(Lcom/android/launcher3/CellLayout;)J

    move-result-wide v1

    .line 4530
    invoke-virtual {p0, v1, v2}, Lcom/android/launcher3/Workspace;->v(J)I

    move-result v3

    .line 4531
    iget-object v4, p0, Lcom/android/launcher3/Workspace;->Kv:Lcom/android/launcher3/util/n;

    invoke-virtual {v4, v1, v2}, Lcom/android/launcher3/util/n;->remove(J)V

    .line 4532
    iget-object v4, p0, Lcom/android/launcher3/Workspace;->Kw:Ljava/util/ArrayList;

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v4, v1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 4533
    invoke-virtual {p0, p1}, Lcom/android/launcher3/Workspace;->removeView(Landroid/view/View;)V

    if-gez v3, :cond_2

    return-void

    .line 4536
    :cond_2
    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->getChildCount()I

    move-result p1

    if-lt v3, p1, :cond_3

    if-lez v3, :cond_3

    add-int/lit8 v3, v3, -0x1

    .line 4539
    :cond_3
    invoke-virtual {p0, v3}, Lcom/android/launcher3/Workspace;->ar(I)V

    .line 4540
    iget-object p1, p0, Lcom/android/launcher3/Workspace;->pD:Lcom/android/launcher3/Launcher;

    iget-object v1, p0, Lcom/android/launcher3/Workspace;->Kw:Ljava/util/ArrayList;

    invoke-static {p1, v1}, Lcom/android/launcher3/LauncherModel;->a(Landroid/content/Context;Ljava/util/ArrayList;)V

    .line 4541
    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_4
    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_5

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/launcher3/aa;

    .line 4542
    instance-of v2, v1, Lcom/android/launcher3/af;

    if-eqz v2, :cond_4

    .line 4543
    iget-object v2, p0, Lcom/android/launcher3/Workspace;->pD:Lcom/android/launcher3/Launcher;

    const/4 v3, 0x0

    const/4 v4, 0x1

    invoke-virtual {v2, v3, v1, v4}, Lcom/android/launcher3/Launcher;->a(Landroid/view/View;Lcom/android/launcher3/aa;Z)Z

    goto :goto_1

    .line 4547
    :cond_5
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_6

    .line 4548
    iget-object p1, p0, Lcom/android/launcher3/Workspace;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {p1}, Lcom/android/launcher3/Launcher;->jz()Lcom/android/launcher3/model/j;

    move-result-object p1

    invoke-virtual {p1, v0}, Lcom/android/launcher3/model/j;->a(Ljava/lang/Iterable;)V

    .line 4552
    :cond_6
    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->ns()Z

    move-result p1

    if-eqz p1, :cond_7

    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->mJ()Z

    move-result p1

    if-nez p1, :cond_7

    iget-object p1, p0, Lcom/android/launcher3/Workspace;->Kv:Lcom/android/launcher3/util/n;

    const-wide/16 v0, -0xc8

    invoke-virtual {p1, v0, v1}, Lcom/android/launcher3/util/n;->containsKey(J)Z

    move-result p1

    if-eqz p1, :cond_7

    .line 4553
    iget-object p1, p0, Lcom/android/launcher3/Workspace;->Kv:Lcom/android/launcher3/util/n;

    invoke-virtual {p1, v0, v1}, Lcom/android/launcher3/util/n;->get(J)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/launcher3/CellLayout;

    .line 4554
    instance-of v0, p1, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoCellLayout;

    if-eqz v0, :cond_7

    .line 4555
    check-cast p1, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoCellLayout;

    sget-object v0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoCellLayout$State;->EDIT_ADD_SERVANT:Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoCellLayout$State;

    invoke-virtual {p1, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoCellLayout;->setState(Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoCellLayout$State;)V

    :cond_7
    return-void
.end method

.method public e(Lcom/android/launcher3/m$a;)V
    .locals 48

    move-object/from16 v10, p0

    move-object/from16 v11, p1

    .line 2672
    iget-object v0, v10, Lcom/android/launcher3/Workspace;->KO:[F

    invoke-virtual {v11, v0}, Lcom/android/launcher3/m$a;->a([F)[F

    move-result-object v0

    iput-object v0, v10, Lcom/android/launcher3/Workspace;->KO:[F

    .line 2673
    iget-object v15, v10, Lcom/android/launcher3/Workspace;->KL:Lcom/android/launcher3/CellLayout;

    if-eqz v15, :cond_1

    .line 2677
    iget-object v0, v10, Lcom/android/launcher3/Workspace;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v0, v15}, Lcom/android/launcher3/Launcher;->k(Landroid/view/View;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2678
    iget-object v0, v10, Lcom/android/launcher3/Workspace;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->ju()Lcom/android/launcher3/Hotseat;

    move-result-object v0

    iget-object v1, v10, Lcom/android/launcher3/Workspace;->KO:[F

    invoke-virtual {v10, v0, v1}, Lcom/android/launcher3/Workspace;->a(Lcom/android/launcher3/Hotseat;[F)V

    goto :goto_0

    .line 2680
    :cond_0
    iget-object v0, v10, Lcom/android/launcher3/Workspace;->KO:[F

    invoke-virtual {v10, v15, v0}, Lcom/android/launcher3/Workspace;->a(Landroid/view/View;[F)V

    .line 2688
    :cond_1
    :goto_0
    iget-object v0, v11, Lcom/android/launcher3/m$a;->wn:Lcom/android/launcher3/l;

    const/4 v14, 0x2

    const/4 v13, 0x1

    const/4 v12, 0x0

    if-eq v0, v10, :cond_3

    .line 2689
    new-array v0, v14, [I

    iget-object v1, v10, Lcom/android/launcher3/Workspace;->KO:[F

    aget v1, v1, v12

    float-to-int v1, v1

    aput v1, v0, v12

    iget-object v1, v10, Lcom/android/launcher3/Workspace;->KO:[F

    aget v1, v1, v13

    float-to-int v1, v1

    aput v1, v0, v13

    .line 2691
    invoke-direct {v10, v0, v15, v11}, Lcom/android/launcher3/Workspace;->a([ILcom/android/launcher3/CellLayout;Lcom/android/launcher3/m$a;)V

    :cond_2
    move-object v8, v11

    const/4 v11, 0x0

    goto/16 :goto_15

    .line 2692
    :cond_3
    iget-object v0, v10, Lcom/android/launcher3/Workspace;->Kz:Lcom/android/launcher3/CellLayout$a;

    if-eqz v0, :cond_2

    .line 2693
    iget-object v0, v10, Lcom/android/launcher3/Workspace;->Kz:Lcom/android/launcher3/CellLayout$a;

    iget-object v9, v0, Lcom/android/launcher3/CellLayout$a;->tF:Landroid/view/View;

    const/16 v23, -0x1

    if-eqz v15, :cond_1c

    .line 2696
    iget-boolean v0, v11, Lcom/android/launcher3/m$a;->cancelled:Z

    if-nez v0, :cond_1c

    .line 2698
    invoke-virtual {v10, v9}, Lcom/android/launcher3/Workspace;->F(Landroid/view/View;)Lcom/android/launcher3/CellLayout;

    move-result-object v0

    if-eq v0, v15, :cond_4

    const/16 v24, 0x1

    goto :goto_1

    :cond_4
    const/16 v24, 0x0

    .line 2699
    :goto_1
    iget-object v0, v10, Lcom/android/launcher3/Workspace;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v0, v15}, Lcom/android/launcher3/Launcher;->k(Landroid/view/View;)Z

    move-result v25

    const-wide/16 v26, -0x65

    if-eqz v25, :cond_5

    move-wide/from16 v30, v26

    goto :goto_2

    :cond_5
    const-wide/16 v0, -0x64

    move-wide/from16 v30, v0

    .line 2703
    :goto_2
    iget-object v0, v10, Lcom/android/launcher3/Workspace;->KC:[I

    aget v0, v0, v12

    if-gez v0, :cond_6

    iget-object v0, v10, Lcom/android/launcher3/Workspace;->Kz:Lcom/android/launcher3/CellLayout$a;

    iget-wide v0, v0, Lcom/android/launcher3/CellLayout$a;->tG:J

    :goto_3
    move-wide v7, v0

    goto :goto_4

    .line 2704
    :cond_6
    invoke-virtual {v10, v15}, Lcom/android/launcher3/Workspace;->c(Lcom/android/launcher3/CellLayout;)J

    move-result-wide v0

    goto :goto_3

    .line 2705
    :goto_4
    iget-object v0, v10, Lcom/android/launcher3/Workspace;->Kz:Lcom/android/launcher3/CellLayout$a;

    if-eqz v0, :cond_7

    iget-object v0, v10, Lcom/android/launcher3/Workspace;->Kz:Lcom/android/launcher3/CellLayout$a;

    iget v0, v0, Lcom/android/launcher3/CellLayout$a;->spanX:I

    move v6, v0

    goto :goto_5

    :cond_7
    const/4 v6, 0x1

    .line 2706
    :goto_5
    iget-object v0, v10, Lcom/android/launcher3/Workspace;->Kz:Lcom/android/launcher3/CellLayout$a;

    if-eqz v0, :cond_8

    iget-object v0, v10, Lcom/android/launcher3/Workspace;->Kz:Lcom/android/launcher3/CellLayout$a;

    iget v0, v0, Lcom/android/launcher3/CellLayout$a;->spanY:I

    move v5, v0

    goto :goto_6

    :cond_8
    const/4 v5, 0x1

    .line 2710
    :goto_6
    iget-object v0, v10, Lcom/android/launcher3/Workspace;->KO:[F

    aget v0, v0, v12

    float-to-int v1, v0

    iget-object v0, v10, Lcom/android/launcher3/Workspace;->KO:[F

    aget v0, v0, v13

    float-to-int v2, v0

    iget-object v4, v10, Lcom/android/launcher3/Workspace;->KC:[I

    move-object/from16 v0, p0

    move v3, v6

    move-object/from16 v16, v4

    move v4, v5

    move v14, v5

    move-object v5, v15

    move/from16 v39, v6

    move-object/from16 v6, v16

    invoke-virtual/range {v0 .. v6}, Lcom/android/launcher3/Workspace;->a(IIIILcom/android/launcher3/CellLayout;[I)[I

    move-result-object v0

    iput-object v0, v10, Lcom/android/launcher3/Workspace;->KC:[I

    .line 2712
    iget-object v0, v10, Lcom/android/launcher3/Workspace;->KO:[F

    aget v0, v0, v12

    iget-object v1, v10, Lcom/android/launcher3/Workspace;->KO:[F

    aget v1, v1, v13

    iget-object v2, v10, Lcom/android/launcher3/Workspace;->KC:[I

    invoke-virtual {v15, v0, v1, v2}, Lcom/android/launcher3/CellLayout;->a(FF[I)F

    move-result v16

    .line 2717
    iget-object v5, v10, Lcom/android/launcher3/Workspace;->KC:[I

    const/16 v17, 0x0

    iget-object v6, v11, Lcom/android/launcher3/m$a;->wk:Lcom/android/launcher3/dragndrop/DragView;

    const/16 v18, 0x0

    move-object/from16 v0, p0

    move-object v1, v9

    move-wide/from16 v2, v30

    move-object v4, v15

    move-object/from16 v19, v6

    move/from16 v6, v16

    move/from16 v40, v14

    move-wide v13, v7

    move/from16 v7, v17

    move-object/from16 v8, v19

    move-object/from16 v41, v9

    move-object/from16 v9, v18

    invoke-virtual/range {v0 .. v9}, Lcom/android/launcher3/Workspace;->a(Landroid/view/View;JLcom/android/launcher3/CellLayout;[IFZLcom/android/launcher3/dragndrop/DragView;Ljava/lang/Runnable;)Z

    move-result v0

    if-eqz v0, :cond_9

    return-void

    .line 2722
    :cond_9
    iget-object v3, v10, Lcom/android/launcher3/Workspace;->KC:[I

    const/4 v6, 0x0

    move-object/from16 v0, p0

    move-object/from16 v1, v41

    move-object v2, v15

    move/from16 v4, v16

    move-object/from16 v5, p1

    invoke-virtual/range {v0 .. v6}, Lcom/android/launcher3/Workspace;->a(Landroid/view/View;Lcom/android/launcher3/CellLayout;[IFLcom/android/launcher3/m$a;Z)Z

    move-result v0

    if-eqz v0, :cond_a

    return-void

    .line 2729
    :cond_a
    iget-object v9, v11, Lcom/android/launcher3/m$a;->wl:Lcom/android/launcher3/aa;

    .line 2730
    iget v0, v9, Lcom/android/launcher3/aa;->spanX:I

    .line 2731
    iget v1, v9, Lcom/android/launcher3/aa;->spanY:I

    .line 2732
    iget v2, v9, Lcom/android/launcher3/aa;->zf:I

    if-lez v2, :cond_b

    iget v2, v9, Lcom/android/launcher3/aa;->zg:I

    if-lez v2, :cond_b

    .line 2733
    iget v0, v9, Lcom/android/launcher3/aa;->zf:I

    .line 2734
    iget v1, v9, Lcom/android/launcher3/aa;->zg:I

    :cond_b
    move/from16 v16, v1

    .line 2737
    iget-wide v1, v9, Lcom/android/launcher3/aa;->tG:J

    cmp-long v3, v1, v13

    if-nez v3, :cond_c

    iget-wide v1, v9, Lcom/android/launcher3/aa;->tH:J

    cmp-long v3, v1, v30

    if-nez v3, :cond_c

    iget v1, v9, Lcom/android/launcher3/aa;->tN:I

    iget-object v2, v10, Lcom/android/launcher3/Workspace;->KC:[I

    aget v2, v2, v12

    if-ne v1, v2, :cond_c

    iget v1, v9, Lcom/android/launcher3/aa;->tO:I

    iget-object v2, v10, Lcom/android/launcher3/Workspace;->KC:[I

    const/4 v3, 0x1

    aget v2, v2, v3

    if-ne v1, v2, :cond_c

    const/16 v42, 0x1

    goto :goto_7

    :cond_c
    const/16 v42, 0x0

    :goto_7
    if-eqz v42, :cond_d

    .line 2739
    iget-boolean v1, v10, Lcom/android/launcher3/Workspace;->KY:Z

    if-eqz v1, :cond_d

    const/16 v43, 0x1

    goto :goto_8

    :cond_d
    const/16 v43, 0x0

    .line 2743
    :goto_8
    invoke-virtual/range {p0 .. p0}, Lcom/android/launcher3/Workspace;->mW()Z

    move-result v1

    if-nez v1, :cond_e

    if-nez v43, :cond_e

    iget-object v1, v10, Lcom/android/launcher3/Workspace;->KC:[I

    aget v1, v1, v12

    iget-object v2, v10, Lcom/android/launcher3/Workspace;->KC:[I

    const/4 v3, 0x1

    aget v2, v2, v3

    move/from16 v3, v39

    move/from16 v4, v40

    .line 2745
    invoke-virtual {v15, v1, v2, v3, v4}, Lcom/android/launcher3/CellLayout;->b(IIII)Z

    move-result v1

    if-nez v1, :cond_f

    const/4 v1, 0x1

    goto :goto_9

    :cond_e
    move/from16 v3, v39

    move/from16 v4, v40

    :cond_f
    const/4 v1, 0x0

    :goto_9
    const/4 v2, 0x2

    .line 2746
    new-array v5, v2, [I

    if-eqz v1, :cond_10

    .line 2748
    iget-object v0, v10, Lcom/android/launcher3/Workspace;->KC:[I

    iget-object v3, v10, Lcom/android/launcher3/Workspace;->KC:[I

    const/4 v6, 0x1

    aput v23, v3, v6

    aput v23, v0, v12

    move-wide/from16 v44, v13

    move-object v8, v15

    const/4 v11, 0x0

    const/16 v38, 0x2

    goto :goto_a

    :cond_10
    const/4 v6, 0x1

    .line 2750
    iget-object v7, v10, Lcom/android/launcher3/Workspace;->KO:[F

    aget v7, v7, v12

    float-to-int v7, v7

    iget-object v8, v10, Lcom/android/launcher3/Workspace;->KO:[F

    aget v8, v8, v6

    float-to-int v8, v8

    iget-object v2, v10, Lcom/android/launcher3/Workspace;->KC:[I

    const/16 v22, 0x2

    const/4 v11, 0x0

    move-object v12, v15

    move-wide/from16 v44, v13

    move v13, v7

    const/16 v38, 0x2

    move v14, v8

    move-object v8, v15

    move v15, v0

    move/from16 v17, v3

    move/from16 v18, v4

    move-object/from16 v19, v41

    move-object/from16 v20, v2

    move-object/from16 v21, v5

    invoke-virtual/range {v12 .. v22}, Lcom/android/launcher3/CellLayout;->a(IIIIIILandroid/view/View;[I[II)[I

    move-result-object v0

    iput-object v0, v10, Lcom/android/launcher3/Workspace;->KC:[I

    .line 2755
    :goto_a
    iget-object v0, v10, Lcom/android/launcher3/Workspace;->KC:[I

    aget v0, v0, v11

    if-ltz v0, :cond_11

    iget-object v0, v10, Lcom/android/launcher3/Workspace;->KC:[I

    aget v0, v0, v6

    if-ltz v0, :cond_11

    const/4 v0, 0x1

    goto :goto_b

    :cond_11
    const/4 v0, 0x0

    :goto_b
    if-eqz v0, :cond_13

    move-object/from16 v12, v41

    .line 2758
    instance-of v2, v12, Landroid/appwidget/AppWidgetHostView;

    if-eqz v2, :cond_14

    aget v2, v5, v11

    iget v3, v9, Lcom/android/launcher3/aa;->spanX:I

    if-ne v2, v3, :cond_12

    aget v2, v5, v6

    iget v3, v9, Lcom/android/launcher3/aa;->spanY:I

    if-eq v2, v3, :cond_14

    .line 2761
    :cond_12
    aget v2, v5, v11

    iput v2, v9, Lcom/android/launcher3/aa;->spanX:I

    .line 2762
    aget v2, v5, v6

    iput v2, v9, Lcom/android/launcher3/aa;->spanY:I

    .line 2763
    move-object v2, v12

    check-cast v2, Landroid/appwidget/AppWidgetHostView;

    .line 2764
    iget-object v3, v10, Lcom/android/launcher3/Workspace;->pD:Lcom/android/launcher3/Launcher;

    aget v4, v5, v11

    aget v5, v5, v6

    invoke-static {v2, v3, v4, v5}, Lcom/android/launcher3/AppWidgetResizeFrame;->a(Landroid/appwidget/AppWidgetHostView;Lcom/android/launcher3/Launcher;II)V

    const/4 v13, 0x1

    goto :goto_c

    :cond_13
    move-object/from16 v12, v41

    :cond_14
    const/4 v13, 0x0

    :goto_c
    if-eqz v0, :cond_1a

    .line 2769
    iget v0, v10, Lcom/android/launcher3/Workspace;->FN:I

    invoke-virtual {v10, v0}, Lcom/android/launcher3/Workspace;->ax(I)J

    move-result-wide v0

    move-wide/from16 v14, v44

    cmp-long v2, v0, v14

    if-eqz v2, :cond_15

    if-nez v25, :cond_15

    .line 2770
    invoke-virtual {v10, v14, v15}, Lcom/android/launcher3/Workspace;->v(J)I

    move-result v0

    .line 2771
    invoke-virtual {v10, v0}, Lcom/android/launcher3/Workspace;->ar(I)V

    move/from16 v16, v0

    goto :goto_d

    :cond_15
    const/16 v16, -0x1

    .line 2774
    :goto_d
    invoke-virtual {v12}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    move-object v7, v0

    check-cast v7, Lcom/android/launcher3/aa;

    if-eqz v24, :cond_17

    .line 2777
    invoke-virtual {v10, v12}, Lcom/android/launcher3/Workspace;->F(Landroid/view/View;)Lcom/android/launcher3/CellLayout;

    move-result-object v0

    if-eqz v0, :cond_16

    .line 2779
    invoke-virtual {v0, v12}, Lcom/android/launcher3/CellLayout;->removeView(Landroid/view/View;)V

    .line 2783
    :cond_16
    iget-object v0, v10, Lcom/android/launcher3/Workspace;->KC:[I

    aget v17, v0, v11

    iget-object v0, v10, Lcom/android/launcher3/Workspace;->KC:[I

    aget v18, v0, v6

    iget v4, v7, Lcom/android/launcher3/aa;->spanX:I

    iget v5, v7, Lcom/android/launcher3/aa;->spanY:I

    move-object/from16 v0, p0

    move-object v1, v12

    move-wide/from16 v2, v30

    move/from16 v19, v4

    move/from16 v20, v5

    move-wide v4, v14

    move/from16 v6, v17

    move-object/from16 v17, v7

    move/from16 v7, v18

    move-object/from16 v46, v8

    move/from16 v8, v19

    move-object/from16 v47, v9

    move/from16 v9, v20

    invoke-virtual/range {v0 .. v9}, Lcom/android/launcher3/Workspace;->a(Landroid/view/View;JJIIII)V

    goto :goto_e

    :cond_17
    move-object/from16 v17, v7

    move-object/from16 v46, v8

    move-object/from16 v47, v9

    .line 2788
    :goto_e
    invoke-virtual {v12}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Lcom/android/launcher3/CellLayout$LayoutParams;

    .line 2789
    iget-object v1, v10, Lcom/android/launcher3/Workspace;->KC:[I

    aget v1, v1, v11

    iput v1, v0, Lcom/android/launcher3/CellLayout$LayoutParams;->tP:I

    iput v1, v0, Lcom/android/launcher3/CellLayout$LayoutParams;->tN:I

    .line 2790
    iget-object v1, v10, Lcom/android/launcher3/Workspace;->KC:[I

    const/4 v2, 0x1

    aget v1, v1, v2

    iput v1, v0, Lcom/android/launcher3/CellLayout$LayoutParams;->tQ:I

    iput v1, v0, Lcom/android/launcher3/CellLayout$LayoutParams;->tO:I

    move-object/from16 v1, v47

    .line 2791
    iget v3, v1, Lcom/android/launcher3/aa;->spanX:I

    iput v3, v0, Lcom/android/launcher3/CellLayout$LayoutParams;->tS:I

    .line 2792
    iget v3, v1, Lcom/android/launcher3/aa;->spanY:I

    iput v3, v0, Lcom/android/launcher3/CellLayout$LayoutParams;->tT:I

    .line 2793
    iput-boolean v2, v0, Lcom/android/launcher3/CellLayout$LayoutParams;->tU:Z

    cmp-long v3, v30, v26

    if-eqz v3, :cond_18

    .line 2795
    instance-of v3, v12, Lcom/android/launcher3/LauncherAppWidgetHostView;

    if-eqz v3, :cond_18

    .line 2801
    move-object v9, v12

    check-cast v9, Lcom/android/launcher3/LauncherAppWidgetHostView;

    .line 2802
    invoke-virtual {v9}, Lcom/android/launcher3/LauncherAppWidgetHostView;->getAppWidgetInfo()Landroid/appwidget/AppWidgetProviderInfo;

    move-result-object v3

    if-eqz v3, :cond_18

    .line 2803
    iget v3, v3, Landroid/appwidget/AppWidgetProviderInfo;->resizeMode:I

    if-eqz v3, :cond_18

    move-object/from16 v8, p1

    iget-boolean v3, v8, Lcom/android/launcher3/m$a;->wo:Z

    if-nez v3, :cond_19

    .line 2805
    new-instance v3, Lcom/android/launcher3/Workspace$24;

    move-object/from16 v4, v46

    invoke-direct {v3, v10, v9, v4}, Lcom/android/launcher3/Workspace$24;-><init>(Lcom/android/launcher3/Workspace;Lcom/android/launcher3/LauncherAppWidgetHostView;Lcom/android/launcher3/CellLayout;)V

    iput-object v3, v10, Lcom/android/launcher3/Workspace;->Lg:Ljava/lang/Runnable;

    goto :goto_f

    :cond_18
    move-object/from16 v8, p1

    .line 2816
    :cond_19
    :goto_f
    iget-object v3, v10, Lcom/android/launcher3/Workspace;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v3}, Lcom/android/launcher3/Launcher;->jz()Lcom/android/launcher3/model/j;

    move-result-object v28

    iget v3, v0, Lcom/android/launcher3/CellLayout$LayoutParams;->tN:I

    iget v0, v0, Lcom/android/launcher3/CellLayout$LayoutParams;->tO:I

    iget v4, v1, Lcom/android/launcher3/aa;->spanX:I

    iget v1, v1, Lcom/android/launcher3/aa;->spanY:I

    move-object/from16 v29, v17

    move-wide/from16 v32, v14

    move/from16 v34, v3

    move/from16 v35, v0

    move/from16 v36, v4

    move/from16 v37, v1

    invoke-virtual/range {v28 .. v37}, Lcom/android/launcher3/model/j;->a(Lcom/android/launcher3/aa;JJIIII)V

    goto :goto_10

    :cond_1a
    move-object v4, v8

    const/4 v2, 0x1

    move-object/from16 v8, p1

    if-nez v1, :cond_1b

    .line 2820
    invoke-virtual {v10, v4}, Lcom/android/launcher3/Workspace;->D(Landroid/view/View;)V

    .line 2824
    :cond_1b
    invoke-virtual {v12}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Lcom/android/launcher3/CellLayout$LayoutParams;

    .line 2825
    iget-object v1, v10, Lcom/android/launcher3/Workspace;->KC:[I

    iget v3, v0, Lcom/android/launcher3/CellLayout$LayoutParams;->tN:I

    aput v3, v1, v11

    .line 2826
    iget-object v1, v10, Lcom/android/launcher3/Workspace;->KC:[I

    iget v0, v0, Lcom/android/launcher3/CellLayout$LayoutParams;->tO:I

    aput v0, v1, v2

    .line 2827
    invoke-virtual {v12}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    invoke-interface {v0}, Landroid/view/ViewParent;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Lcom/android/launcher3/CellLayout;

    .line 2828
    invoke-virtual {v0, v12}, Lcom/android/launcher3/CellLayout;->b(Landroid/view/View;)V

    const/16 v16, -0x1

    goto :goto_10

    :cond_1c
    move-object v12, v9

    move-object v8, v11

    const/4 v2, 0x1

    const/4 v11, 0x0

    const/16 v38, 0x2

    const/4 v13, 0x0

    const/16 v16, -0x1

    const/16 v42, 0x0

    const/16 v43, 0x0

    .line 2832
    :goto_10
    invoke-virtual {v12}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    invoke-interface {v0}, Landroid/view/ViewParent;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    move-object v9, v0

    check-cast v9, Lcom/android/launcher3/CellLayout;

    .line 2835
    new-instance v4, Lcom/android/launcher3/Workspace$25;

    invoke-direct {v4, v10}, Lcom/android/launcher3/Workspace$25;-><init>(Lcom/android/launcher3/Workspace;)V

    .line 2842
    iput-boolean v2, v10, Lcom/android/launcher3/Workspace;->KZ:Z

    .line 2843
    iget-object v0, v8, Lcom/android/launcher3/m$a;->wk:Lcom/android/launcher3/dragndrop/DragView;

    invoke-virtual {v0}, Lcom/android/launcher3/dragndrop/DragView;->pz()Z

    move-result v0

    if-eqz v0, :cond_23

    if-eqz v43, :cond_1d

    .line 2847
    iget-object v0, v10, Lcom/android/launcher3/Workspace;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->jC()Lcom/android/launcher3/dragndrop/b;

    move-result-object v0

    iget-object v1, v10, Lcom/android/launcher3/Workspace;->Lg:Ljava/lang/Runnable;

    iget-object v2, v10, Lcom/android/launcher3/Workspace;->LX:Lcom/android/launcher3/bi;

    iget v2, v2, Lcom/android/launcher3/bi;->MS:I

    invoke-virtual {v0, v1, v12, v2}, Lcom/android/launcher3/dragndrop/b;->a(Ljava/lang/Runnable;Landroid/view/View;I)V

    .line 2850
    iget-object v0, v10, Lcom/android/launcher3/Workspace;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->jR()V

    .line 2851
    iget-object v0, v10, Lcom/android/launcher3/Workspace;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->jw()Lcom/android/launcher3/DropTargetBar;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/launcher3/DropTargetBar;->hk()V

    .line 2852
    invoke-virtual {v9, v12}, Lcom/android/launcher3/CellLayout;->a(Landroid/view/View;)V

    return-void

    .line 2855
    :cond_1d
    invoke-virtual {v12}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Lcom/android/launcher3/aa;

    .line 2858
    iget v0, v1, Lcom/android/launcher3/aa;->ze:I

    const/4 v3, 0x4

    if-eq v0, v3, :cond_1f

    iget v0, v1, Lcom/android/launcher3/aa;->ze:I

    const/4 v3, 0x5

    if-eq v0, v3, :cond_1f

    iget v0, v1, Lcom/android/launcher3/aa;->ze:I

    const/16 v3, 0x2016

    if-eq v0, v3, :cond_1f

    iget v0, v1, Lcom/android/launcher3/aa;->ze:I

    const/16 v3, 0x2017

    if-ne v0, v3, :cond_1e

    goto :goto_11

    :cond_1e
    const/4 v2, 0x0

    :cond_1f
    :goto_11
    if-eqz v2, :cond_21

    if-eqz v13, :cond_20

    const/4 v5, 0x2

    goto :goto_12

    :cond_20
    const/4 v5, 0x0

    .line 2866
    :goto_12
    iget-object v3, v8, Lcom/android/launcher3/m$a;->wk:Lcom/android/launcher3/dragndrop/DragView;

    const/4 v7, 0x0

    move-object/from16 v0, p0

    move-object v2, v9

    move-object v6, v12

    invoke-virtual/range {v0 .. v7}, Lcom/android/launcher3/Workspace;->a(Lcom/android/launcher3/aa;Lcom/android/launcher3/CellLayout;Lcom/android/launcher3/dragndrop/DragView;Ljava/lang/Runnable;ILandroid/view/View;Z)V

    goto :goto_14

    :cond_21
    if-gez v16, :cond_22

    const/4 v3, -0x1

    goto :goto_13

    :cond_22
    const/16 v0, 0x12c

    const/16 v3, 0x12c

    .line 2870
    :goto_13
    iget-object v0, v10, Lcom/android/launcher3/Workspace;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->jq()Lcom/android/launcher3/dragndrop/DragLayer;

    move-result-object v0

    iget-object v1, v8, Lcom/android/launcher3/m$a;->wk:Lcom/android/launcher3/dragndrop/DragView;

    move-object v2, v12

    move-object/from16 v5, p0

    invoke-virtual/range {v0 .. v5}, Lcom/android/launcher3/dragndrop/DragLayer;->a(Lcom/android/launcher3/dragndrop/DragView;Landroid/view/View;ILjava/lang/Runnable;Landroid/view/View;)V

    goto :goto_14

    .line 2874
    :cond_23
    iput-boolean v11, v8, Lcom/android/launcher3/m$a;->wq:Z

    .line 2875
    invoke-virtual {v12, v11}, Landroid/view/View;->setVisibility(I)V

    .line 2877
    :goto_14
    invoke-virtual {v9, v12}, Lcom/android/launcher3/CellLayout;->a(Landroid/view/View;)V

    move/from16 v11, v42

    .line 2879
    :goto_15
    iget-object v0, v8, Lcom/android/launcher3/m$a;->wr:Lcom/android/launcher3/accessibility/c;

    if-eqz v0, :cond_24

    if-nez v11, :cond_24

    .line 2880
    iget-object v0, v8, Lcom/android/launcher3/m$a;->wr:Lcom/android/launcher3/accessibility/c;

    sget v1, Lcom/android/launcher3/ba$q;->item_moved:I

    invoke-virtual {v0, v1}, Lcom/android/launcher3/accessibility/c;->aG(I)V

    :cond_24
    return-void
.end method

.method public f(JI)Lcom/android/launcher3/CellLayout;
    .locals 0

    const/4 p1, 0x0

    return-object p1
.end method

.method public f(Ljava/lang/String;Landroid/os/UserHandle;)V
    .locals 2

    .line 4204
    new-instance v0, Ljava/util/HashSet;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(I)V

    .line 4205
    invoke-virtual {v0, p1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 4206
    invoke-static {v0, p2}, Lcom/android/launcher3/util/k;->c(Ljava/util/HashSet;Landroid/os/UserHandle;)Lcom/android/launcher3/util/k;

    move-result-object p1

    .line 4207
    iget-object p2, p0, Lcom/android/launcher3/Workspace;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {p2}, Lcom/android/launcher3/Launcher;->jz()Lcom/android/launcher3/model/j;

    move-result-object p2

    invoke-virtual {p2, p1}, Lcom/android/launcher3/model/j;->e(Lcom/android/launcher3/util/k;)V

    .line 4208
    invoke-virtual {p0, p1}, Lcom/android/launcher3/Workspace;->b(Lcom/android/launcher3/util/k;)V

    return-void
.end method

.method protected g(Landroid/view/MotionEvent;)V
    .locals 10

    .line 1350
    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->mW()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 1353
    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iget v1, p0, Lcom/android/launcher3/Workspace;->Lr:F

    sub-float/2addr v0, v1

    .line 1354
    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v1

    .line 1355
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    iget v3, p0, Lcom/android/launcher3/Workspace;->Ls:F

    sub-float/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    const/4 v3, 0x0

    .line 1357
    invoke-static {v1, v3}, Ljava/lang/Float;->compare(FF)I

    move-result v4

    if-nez v4, :cond_1

    return-void

    :cond_1
    div-float v4, v2, v1

    float-to-double v4, v4

    .line 1361
    invoke-static {v4, v5}, Ljava/lang/Math;->atan(D)D

    move-result-wide v4

    double-to-float v4, v4

    .line 1363
    iget v5, p0, Lcom/android/launcher3/Workspace;->mTouchSlop:I

    int-to-float v5, v5

    cmpl-float v1, v1, v5

    if-gtz v1, :cond_2

    iget v1, p0, Lcom/android/launcher3/Workspace;->mTouchSlop:I

    int-to-float v1, v1

    cmpl-float v1, v2, v1

    if-lez v1, :cond_3

    .line 1364
    :cond_2
    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->lK()V

    .line 1367
    :cond_3
    iget-wide v1, p0, Lcom/android/launcher3/Workspace;->Kr:J

    iget-wide v5, p0, Lcom/android/launcher3/Workspace;->Ks:J

    sub-long/2addr v1, v5

    const-wide/16 v5, 0xc8

    const/4 v7, 0x0

    const/4 v8, 0x1

    cmp-long v9, v1, v5

    if-lez v9, :cond_4

    const/4 v1, 0x1

    goto :goto_0

    :cond_4
    const/4 v1, 0x0

    .line 1370
    :goto_0
    iget-boolean v2, p0, Lcom/android/launcher3/Workspace;->mIsRtl:Z

    if-eqz v2, :cond_6

    cmpg-float v0, v0, v3

    if-gez v0, :cond_5

    :goto_1
    const/4 v0, 0x1

    goto :goto_2

    :cond_5
    const/4 v0, 0x0

    goto :goto_2

    :cond_6
    cmpl-float v0, v0, v3

    if-lez v0, :cond_5

    goto :goto_1

    .line 1371
    :goto_2
    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->getCurrentPage()I

    move-result v2

    invoke-virtual {p0, v2}, Lcom/android/launcher3/Workspace;->ax(I)J

    move-result-wide v2

    const-wide/16 v5, -0x12d

    cmp-long v9, v2, v5

    if-nez v9, :cond_7

    const/4 v7, 0x1

    :cond_7
    if-eqz v0, :cond_8

    if-eqz v7, :cond_8

    if-eqz v1, :cond_8

    return-void

    :cond_8
    if-eqz v7, :cond_9

    .line 1379
    iget-object v0, p0, Lcom/android/launcher3/Workspace;->KF:Lcom/android/launcher3/Launcher$a;

    if-eqz v0, :cond_9

    iget-object v0, p0, Lcom/android/launcher3/Workspace;->KF:Lcom/android/launcher3/Launcher$a;

    .line 1380
    invoke-interface {v0}, Lcom/android/launcher3/Launcher$a;->kp()Z

    move-result v0

    if-nez v0, :cond_9

    return-void

    :cond_9
    const v0, 0x3f860a92

    cmpl-float v0, v4, v0

    if-lez v0, :cond_a

    return-void

    :cond_a
    const v0, 0x3f060a92

    cmpl-float v1, v4, v0

    if-lez v1, :cond_b

    sub-float/2addr v4, v0

    div-float/2addr v4, v0

    float-to-double v0, v4

    .line 1396
    invoke-static {v0, v1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v0

    double-to-float v0, v0

    const/high16 v1, 0x3f800000    # 1.0f

    const/high16 v2, 0x40800000    # 4.0f

    mul-float v0, v0, v2

    add-float/2addr v0, v1

    .line 1397
    invoke-super {p0, p1, v0}, Lcom/android/launcher3/PagedView;->a(Landroid/view/MotionEvent;F)V

    goto :goto_3

    .line 1400
    :cond_b
    invoke-super {p0, p1}, Lcom/android/launcher3/PagedView;->g(Landroid/view/MotionEvent;)V

    :goto_3
    return-void
.end method

.method protected getAllShortcutAndWidgetContainers()Ljava/util/ArrayList;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Lcom/android/launcher3/ShortcutAndWidgetContainer;",
            ">;"
        }
    .end annotation

    .line 3955
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 3956
    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->getChildCount()I

    move-result v1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    .line 3958
    invoke-virtual {p0, v2}, Lcom/android/launcher3/Workspace;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Lcom/android/launcher3/CellLayout;

    invoke-virtual {v3}, Lcom/android/launcher3/CellLayout;->getShortcutsAndWidgets()Lcom/android/launcher3/ShortcutAndWidgetContainer;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 3960
    :cond_0
    iget-object v1, p0, Lcom/android/launcher3/Workspace;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v1}, Lcom/android/launcher3/Launcher;->ju()Lcom/android/launcher3/Hotseat;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 3961
    iget-object v1, p0, Lcom/android/launcher3/Workspace;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v1}, Lcom/android/launcher3/Launcher;->ju()Lcom/android/launcher3/Hotseat;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/launcher3/Hotseat;->getLayout()Lcom/android/launcher3/CellLayout;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/launcher3/CellLayout;->getShortcutsAndWidgets()Lcom/android/launcher3/ShortcutAndWidgetContainer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_1
    return-object v0
.end method

.method public getCurrentDragOverlappingLayout()Lcom/android/launcher3/CellLayout;
    .locals 1

    .line 3008
    iget-object v0, p0, Lcom/android/launcher3/Workspace;->KK:Lcom/android/launcher3/CellLayout;

    return-object v0
.end method

.method protected getCurrentPageDescription()Ljava/lang/String;
    .locals 2

    .line 4338
    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->ni()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->getNextPage()I

    move-result v0

    if-nez v0, :cond_0

    .line 4339
    iget-object v0, p0, Lcom/android/launcher3/Workspace;->KI:Ljava/lang/String;

    return-object v0

    .line 4341
    :cond_0
    iget v0, p0, Lcom/android/launcher3/Workspace;->FP:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_1

    iget v0, p0, Lcom/android/launcher3/Workspace;->FP:I

    goto :goto_0

    :cond_1
    iget v0, p0, Lcom/android/launcher3/Workspace;->FN:I

    .line 4342
    :goto_0
    invoke-direct {p0, v0}, Lcom/android/launcher3/Workspace;->aB(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getCurrentPageOffsetFromCustomContent()I
    .locals 2

    .line 3725
    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->getNextPage()I

    move-result v0

    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->nj()I

    move-result v1

    sub-int/2addr v0, v1

    return v0
.end method

.method protected getCustomContentCallbacks()Lcom/android/launcher3/Launcher$a;
    .locals 1

    .line 1707
    iget-object v0, p0, Lcom/android/launcher3/Workspace;->KF:Lcom/android/launcher3/Launcher$a;

    return-object v0
.end method

.method public getDescendantFocusability()I
    .locals 1

    .line 1922
    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->nm()Z

    move-result v0

    if-eqz v0, :cond_0

    const/high16 v0, 0x60000

    return v0

    .line 1925
    :cond_0
    invoke-super {p0}, Lcom/android/launcher3/PagedView;->getDescendantFocusability()I

    move-result v0

    return v0
.end method

.method public getDragInfo()Lcom/android/launcher3/CellLayout$a;
    .locals 1

    .line 3721
    iget-object v0, p0, Lcom/android/launcher3/Workspace;->Kz:Lcom/android/launcher3/CellLayout$a;

    return-object v0
.end method

.method public getIntrinsicIconScaleFactor()F
    .locals 1

    const/high16 v0, 0x3f800000    # 1.0f

    return v0
.end method

.method getOverviewModeShrinkFactor()F
    .locals 1

    .line 2183
    iget v0, p0, Lcom/android/launcher3/Workspace;->KR:F

    return v0
.end method

.method public getOverviewModeTranslationY()I
    .locals 7

    .line 2122
    iget-object v0, p0, Lcom/android/launcher3/Workspace;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->gT()Lcom/android/launcher3/k;

    move-result-object v0

    .line 2123
    invoke-virtual {v0}, Lcom/android/launcher3/k;->ig()I

    move-result v1

    .line 2126
    iget v2, p0, Lcom/android/launcher3/Workspace;->KR:F

    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->getNormalChildHeight()I

    move-result v3

    int-to-float v3, v3

    mul-float v2, v2, v3

    float-to-int v2, v2

    .line 2127
    sget-object v3, Lcom/android/launcher3/Workspace;->KM:Landroid/graphics/Rect;

    invoke-virtual {v0, v3}, Lcom/android/launcher3/k;->e(Landroid/graphics/Rect;)Landroid/graphics/Rect;

    move-result-object v0

    .line 2128
    iget-object v3, p0, Lcom/android/launcher3/Workspace;->wg:Landroid/graphics/Rect;

    iget v3, v3, Landroid/graphics/Rect;->top:I

    iget v4, v0, Landroid/graphics/Rect;->top:I

    add-int/2addr v3, v4

    .line 2130
    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->getViewportHeight()I

    move-result v4

    iget-object v5, p0, Lcom/android/launcher3/Workspace;->wg:Landroid/graphics/Rect;

    iget v5, v5, Landroid/graphics/Rect;->bottom:I

    sub-int/2addr v4, v5

    iget v0, v0, Landroid/graphics/Rect;->bottom:I

    sub-int/2addr v4, v0

    .line 2131
    iget-object v0, p0, Lcom/android/launcher3/Workspace;->wg:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->top:I

    iget v5, p0, Lcom/android/launcher3/Workspace;->KS:I

    add-int/2addr v0, v5

    .line 2132
    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->getViewportHeight()I

    move-result v5

    iget-object v6, p0, Lcom/android/launcher3/Workspace;->wg:Landroid/graphics/Rect;

    iget v6, v6, Landroid/graphics/Rect;->bottom:I

    sub-int/2addr v5, v6

    sub-int/2addr v5, v1

    sub-int/2addr v4, v3

    sub-int/2addr v4, v2

    .line 2133
    div-int/lit8 v4, v4, 0x2

    add-int/2addr v3, v4

    sub-int/2addr v5, v0

    sub-int/2addr v5, v2

    .line 2135
    div-int/lit8 v5, v5, 0x5

    add-int/2addr v0, v5

    neg-int v1, v3

    add-int/2addr v1, v0

    return v1
.end method

.method protected getPageIndicatorDescription()Ljava/lang/String;
    .locals 2

    .line 4333
    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/android/launcher3/ba$q;->all_apps_button_label:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getScreenOrder()Ljava/util/ArrayList;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 1081
    iget-object v0, p0, Lcom/android/launcher3/Workspace;->Kw:Ljava/util/ArrayList;

    return-object v0
.end method

.method protected getServantPage()Lcom/android/launcher3/CellLayout;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method protected getServicePage()Lcom/android/launcher3/CellLayout;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public getSpringLoadedTranslationY()F
    .locals 5

    .line 2140
    iget-object v0, p0, Lcom/android/launcher3/Workspace;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->gT()Lcom/android/launcher3/k;

    move-result-object v0

    .line 2141
    invoke-virtual {v0}, Lcom/android/launcher3/k;->ih()Z

    move-result v1

    if-nez v1, :cond_1

    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->getChildCount()I

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    .line 2145
    :cond_0
    iget v1, v0, Lcom/android/launcher3/k;->vs:F

    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->getNormalChildHeight()I

    move-result v2

    int-to-float v2, v2

    mul-float v1, v1, v2

    .line 2146
    iget-object v2, p0, Lcom/android/launcher3/Workspace;->wg:Landroid/graphics/Rect;

    iget v2, v2, Landroid/graphics/Rect;->top:I

    iget v3, v0, Lcom/android/launcher3/k;->wf:I

    add-int/2addr v2, v3

    int-to-float v2, v2

    .line 2147
    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->getViewportHeight()I

    move-result v3

    iget-object v4, p0, Lcom/android/launcher3/Workspace;->wg:Landroid/graphics/Rect;

    iget v4, v4, Landroid/graphics/Rect;->bottom:I

    sub-int/2addr v3, v4

    sget-object v4, Lcom/android/launcher3/Workspace;->KM:Landroid/graphics/Rect;

    .line 2148
    invoke-virtual {v0, v4}, Lcom/android/launcher3/k;->e(Landroid/graphics/Rect;)Landroid/graphics/Rect;

    move-result-object v4

    iget v4, v4, Landroid/graphics/Rect;->bottom:I

    sub-int/2addr v3, v4

    iget v4, v0, Lcom/android/launcher3/k;->vt:I

    sub-int/2addr v3, v4

    int-to-float v3, v3

    sub-float/2addr v3, v2

    sub-float/2addr v3, v1

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v3, v1

    add-float/2addr v2, v3

    .line 2154
    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->getHeight()I

    move-result v1

    div-int/lit8 v1, v1, 0x2

    int-to-float v1, v1

    .line 2155
    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->getTop()I

    move-result v3

    int-to-float v3, v3

    add-float/2addr v3, v1

    .line 2157
    invoke-direct {p0}, Lcom/android/launcher3/Workspace;->getNormalChildTop()I

    move-result v4

    int-to-float v4, v4

    sub-float/2addr v1, v4

    .line 2159
    iget v4, v0, Lcom/android/launcher3/k;->vs:F

    mul-float v1, v1, v4

    sub-float/2addr v3, v1

    sub-float/2addr v2, v3

    .line 2160
    iget v0, v0, Lcom/android/launcher3/k;->vs:F

    div-float/2addr v2, v0

    return v2

    :cond_1
    :goto_0
    const/4 v0, 0x0

    return v0
.end method

.method public getState()Lcom/android/launcher3/Workspace$State;
    .locals 1

    .line 2228
    iget-object v0, p0, Lcom/android/launcher3/Workspace;->KX:Lcom/android/launcher3/Workspace$State;

    return-object v0
.end method

.method public getStateTransitionAnimation()Lcom/android/launcher3/bi;
    .locals 1

    .line 3712
    iget-object v0, p0, Lcom/android/launcher3/Workspace;->LX:Lcom/android/launcher3/bi;

    return-object v0
.end method

.method protected getWorkspaceAndHotseatCellLayouts()Ljava/util/ArrayList;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Lcom/android/launcher3/CellLayout;",
            ">;"
        }
    .end annotation

    .line 3938
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 3939
    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->getChildCount()I

    move-result v1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    .line 3941
    invoke-virtual {p0, v2}, Lcom/android/launcher3/Workspace;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Lcom/android/launcher3/CellLayout;

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 3943
    :cond_0
    iget-object v1, p0, Lcom/android/launcher3/Workspace;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v1}, Lcom/android/launcher3/Launcher;->ju()Lcom/android/launcher3/Hotseat;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 3944
    iget-object v1, p0, Lcom/android/launcher3/Workspace;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v1}, Lcom/android/launcher3/Launcher;->ju()Lcom/android/launcher3/Hotseat;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/launcher3/Hotseat;->getLayout()Lcom/android/launcher3/CellLayout;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_1
    return-object v0
.end method

.method public h(Landroid/graphics/Rect;)V
    .locals 7

    .line 2908
    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->getNextPage()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/android/launcher3/Workspace;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/android/launcher3/CellLayout;

    if-nez v0, :cond_0

    return-void

    .line 2912
    :cond_0
    invoke-virtual {v0}, Lcom/android/launcher3/CellLayout;->getShortcutsAndWidgets()Lcom/android/launcher3/ShortcutAndWidgetContainer;

    move-result-object v1

    .line 2917
    iget-object v2, p0, Lcom/android/launcher3/Workspace;->KN:[I

    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->getViewportOffsetX()I

    move-result v3

    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->getPaddingLeft()I

    move-result v4

    add-int/2addr v3, v4

    invoke-virtual {v1}, Lcom/android/launcher3/ShortcutAndWidgetContainer;->getLeft()I

    move-result v4

    add-int/2addr v3, v4

    const/4 v4, 0x0

    aput v3, v2, v4

    .line 2918
    iget-object v2, p0, Lcom/android/launcher3/Workspace;->KN:[I

    invoke-virtual {v0}, Lcom/android/launcher3/CellLayout;->getTop()I

    move-result v0

    invoke-virtual {v1}, Lcom/android/launcher3/ShortcutAndWidgetContainer;->getTop()I

    move-result v3

    add-int/2addr v0, v3

    const/4 v3, 0x1

    aput v0, v2, v3

    .line 2920
    iget-object v0, p0, Lcom/android/launcher3/Workspace;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->jq()Lcom/android/launcher3/dragndrop/DragLayer;

    move-result-object v0

    iget-object v2, p0, Lcom/android/launcher3/Workspace;->KN:[I

    invoke-virtual {v0, p0, v2}, Lcom/android/launcher3/dragndrop/DragLayer;->b(Landroid/view/View;[I)F

    move-result v0

    .line 2921
    iget-object v2, p0, Lcom/android/launcher3/Workspace;->KN:[I

    aget v2, v2, v4

    iget-object v5, p0, Lcom/android/launcher3/Workspace;->KN:[I

    aget v5, v5, v3

    iget-object v6, p0, Lcom/android/launcher3/Workspace;->KN:[I

    aget v4, v6, v4

    int-to-float v4, v4

    .line 2922
    invoke-virtual {v1}, Lcom/android/launcher3/ShortcutAndWidgetContainer;->getMeasuredWidth()I

    move-result v6

    int-to-float v6, v6

    mul-float v6, v6, v0

    add-float/2addr v4, v6

    float-to-int v4, v4

    iget-object v6, p0, Lcom/android/launcher3/Workspace;->KN:[I

    aget v3, v6, v3

    int-to-float v3, v3

    .line 2923
    invoke-virtual {v1}, Lcom/android/launcher3/ShortcutAndWidgetContainer;->getMeasuredHeight()I

    move-result v1

    int-to-float v1, v1

    mul-float v0, v0, v1

    add-float/2addr v3, v0

    float-to-int v0, v3

    .line 2921
    invoke-virtual {p1, v2, v5, v4, v0}, Landroid/graphics/Rect;->set(IIII)V

    return-void
.end method

.method protected h(Ljava/util/ArrayList;)V
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Lcom/android/launcher3/bb;",
            ">;)V"
        }
    .end annotation

    .line 4126
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v0

    .line 4127
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1, v0}, Ljava/util/HashSet;-><init>(I)V

    .line 4128
    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v0, :cond_0

    .line 4131
    invoke-virtual {p1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/launcher3/bb;

    .line 4132
    invoke-virtual {v1, v5}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 4133
    iget-wide v5, v5, Lcom/android/launcher3/bb;->tH:J

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 4136
    :cond_0
    new-instance p1, Lcom/android/launcher3/Workspace$12;

    invoke-direct {p1, p0, v1}, Lcom/android/launcher3/Workspace$12;-><init>(Lcom/android/launcher3/Workspace;Ljava/util/HashSet;)V

    const/4 v0, 0x1

    invoke-virtual {p0, v0, p1}, Lcom/android/launcher3/Workspace;->a(ZLcom/android/launcher3/Workspace$c;)V

    .line 4154
    new-instance p1, Lcom/android/launcher3/Workspace$13;

    invoke-direct {p1, p0, v2}, Lcom/android/launcher3/Workspace$13;-><init>(Lcom/android/launcher3/Workspace;Ljava/util/HashSet;)V

    invoke-virtual {p0, v3, p1}, Lcom/android/launcher3/Workspace;->a(ZLcom/android/launcher3/Workspace$c;)V

    return-void
.end method

.method public h(ZZ)V
    .locals 2

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 934
    invoke-virtual {p0, p1, v0, v1, p2}, Lcom/android/launcher3/Workspace;->a(ZLjava/lang/Runnable;IZ)V

    return-void
.end method

.method public h(Lcom/android/launcher3/m$a;)Z
    .locals 1

    .line 3109
    iget-object v0, p1, Lcom/android/launcher3/m$a;->wl:Lcom/android/launcher3/aa;

    instance-of v0, v0, Lcom/android/launcher3/af;

    if-nez v0, :cond_1

    iget-object p1, p1, Lcom/android/launcher3/m$a;->wl:Lcom/android/launcher3/aa;

    instance-of p1, p1, Lcom/android/launcher3/widget/b;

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

.method public hj()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public hk()V
    .locals 6

    .line 550
    iget-boolean v0, p0, Lcom/android/launcher3/Workspace;->Ky:Z

    const/4 v1, 0x0

    if-nez v0, :cond_1

    .line 551
    iget-object v0, p0, Lcom/android/launcher3/Workspace;->Ku:Lcom/android/launcher3/ShortcutAndWidgetContainer;

    const/4 v2, 0x1

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p0, v2, v0}, Lcom/android/launcher3/Workspace;->h(ZZ)V

    .line 553
    :cond_1
    iget-wide v2, p0, Lcom/android/launcher3/Workspace;->KA:J

    const-wide/16 v4, 0x0

    cmp-long v0, v2, v4

    if-ltz v0, :cond_2

    .line 554
    iget-wide v2, p0, Lcom/android/launcher3/Workspace;->KA:J

    invoke-virtual {p0, v2, v3}, Lcom/android/launcher3/Workspace;->y(J)V

    const-wide/16 v2, -0x1

    .line 555
    iput-wide v2, p0, Lcom/android/launcher3/Workspace;->KA:J

    .line 558
    :cond_2
    invoke-virtual {p0, v1}, Lcom/android/launcher3/Workspace;->av(Z)V

    .line 559
    iget-object v0, p0, Lcom/android/launcher3/Workspace;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v0, v1}, Lcom/android/launcher3/Launcher;->ae(Z)V

    const/4 v0, 0x4

    .line 563
    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->getContext()Landroid/content/Context;

    move-result-object v1

    .line 562
    invoke-static {v0, v1}, Lcom/android/launcher3/InstallShortcutReceiver;->a(ILandroid/content/Context;)V

    const/4 v0, 0x0

    .line 565
    iput-object v0, p0, Lcom/android/launcher3/Workspace;->KL:Lcom/android/launcher3/CellLayout;

    .line 566
    iput-object v0, p0, Lcom/android/launcher3/Workspace;->Lc:Lcom/android/launcher3/graphics/DragPreviewProvider;

    .line 567
    iput-object v0, p0, Lcom/android/launcher3/Workspace;->Kz:Lcom/android/launcher3/CellLayout$a;

    .line 568
    iput-object v0, p0, Lcom/android/launcher3/Workspace;->Ku:Lcom/android/launcher3/ShortcutAndWidgetContainer;

    .line 569
    iget-object v0, p0, Lcom/android/launcher3/Workspace;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->jJ()V

    return-void
.end method

.method public hl()V
    .locals 0

    return-void
.end method

.method public i(Ljava/util/ArrayList;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Lcom/android/launcher3/af;",
            ">;)V"
        }
    .end annotation

    .line 4230
    invoke-virtual {p1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2

    .line 4231
    new-instance v0, Lcom/android/launcher3/Workspace$a;

    iget-object v1, p0, Lcom/android/launcher3/Workspace;->pD:Lcom/android/launcher3/Launcher;

    .line 4232
    invoke-virtual {v1}, Lcom/android/launcher3/Launcher;->jx()Lcom/android/launcher3/ae;

    move-result-object v1

    invoke-direct {v0, p0, p1, v1}, Lcom/android/launcher3/Workspace$a;-><init>(Lcom/android/launcher3/Workspace;Ljava/util/ArrayList;Lcom/android/launcher3/ae;)V

    const/4 v1, 0x0

    .line 4234
    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/launcher3/af;

    const/4 v3, 0x1

    .line 4236
    invoke-virtual {v2, v3}, Lcom/android/launcher3/af;->ac(I)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 4237
    iget-object v3, p0, Lcom/android/launcher3/Workspace;->pD:Lcom/android/launcher3/Launcher;

    .line 4238
    invoke-static {v3}, Lcom/android/launcher3/compat/b;->am(Landroid/content/Context;)Lcom/android/launcher3/compat/b;

    move-result-object v3

    iget-object v4, v2, Lcom/android/launcher3/af;->Cm:Landroid/content/ComponentName;

    iget-object v2, v2, Lcom/android/launcher3/af;->yl:Landroid/os/UserHandle;

    invoke-virtual {v3, v4, v2}, Lcom/android/launcher3/compat/b;->c(Landroid/content/ComponentName;Landroid/os/UserHandle;)Lcom/android/launcher3/LauncherAppWidgetProviderInfo;

    move-result-object v2

    goto :goto_0

    .line 4240
    :cond_0
    iget-object v3, p0, Lcom/android/launcher3/Workspace;->pD:Lcom/android/launcher3/Launcher;

    invoke-static {v3}, Lcom/android/launcher3/compat/b;->am(Landroid/content/Context;)Lcom/android/launcher3/compat/b;

    move-result-object v3

    iget v2, v2, Lcom/android/launcher3/af;->Cl:I

    .line 4241
    invoke-virtual {v3, v2}, Lcom/android/launcher3/compat/b;->getAppWidgetInfo(I)Landroid/appwidget/AppWidgetProviderInfo;

    move-result-object v2

    :goto_0
    if-eqz v2, :cond_1

    .line 4246
    invoke-virtual {v0}, Lcom/android/launcher3/Workspace$a;->run()V

    goto :goto_1

    .line 4250
    :cond_1
    new-instance v0, Lcom/android/launcher3/Workspace$17;

    invoke-direct {v0, p0, p1}, Lcom/android/launcher3/Workspace$17;-><init>(Lcom/android/launcher3/Workspace;Ljava/util/ArrayList;)V

    invoke-virtual {p0, v1, v0}, Lcom/android/launcher3/Workspace;->a(ZLcom/android/launcher3/Workspace$c;)V

    :cond_2
    :goto_1
    return-void
.end method

.method public ip()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public iq()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method protected kq()V
    .locals 1

    .line 1440
    invoke-super {p0}, Lcom/android/launcher3/PagedView;->kq()V

    const/4 v0, 0x1

    .line 1441
    iput-boolean v0, p0, Lcom/android/launcher3/Workspace;->LQ:Z

    return-void
.end method

.method protected kr()V
    .locals 2

    .line 1446
    invoke-super {p0}, Lcom/android/launcher3/PagedView;->kr()V

    const/4 v0, 0x0

    .line 1447
    iput-boolean v0, p0, Lcom/android/launcher3/Workspace;->LQ:Z

    .line 1448
    iget-boolean v1, p0, Lcom/android/launcher3/Workspace;->LR:Z

    if-eqz v1, :cond_0

    .line 1449
    iput-boolean v0, p0, Lcom/android/launcher3/Workspace;->LR:Z

    .line 1450
    iget-object v0, p0, Lcom/android/launcher3/Workspace;->LP:Lcom/android/launcher3/Launcher$b;

    invoke-interface {v0}, Lcom/android/launcher3/Launcher$b;->kr()V

    :cond_0
    return-void
.end method

.method protected lC()V
    .locals 1

    .line 1405
    invoke-super {p0}, Lcom/android/launcher3/PagedView;->lC()V

    const/4 v0, 0x0

    .line 1406
    invoke-virtual {p0, v0}, Lcom/android/launcher3/Workspace;->av(Z)V

    return-void
.end method

.method protected lD()V
    .locals 3

    .line 1410
    invoke-super {p0}, Lcom/android/launcher3/PagedView;->lD()V

    const/4 v0, 0x0

    .line 1411
    invoke-virtual {p0, v0}, Lcom/android/launcher3/Workspace;->av(Z)V

    .line 1413
    iget-object v1, p0, Lcom/android/launcher3/Workspace;->zS:Lcom/android/launcher3/dragndrop/b;

    invoke-virtual {v1}, Lcom/android/launcher3/dragndrop/b;->isDragging()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 1414
    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->nm()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 1417
    iget-object v1, p0, Lcom/android/launcher3/Workspace;->zS:Lcom/android/launcher3/dragndrop/b;

    invoke-virtual {v1}, Lcom/android/launcher3/dragndrop/b;->ps()V

    .line 1421
    :cond_0
    iget-object v1, p0, Lcom/android/launcher3/Workspace;->Lg:Ljava/lang/Runnable;

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    iget-boolean v1, p0, Lcom/android/launcher3/Workspace;->KY:Z

    if-nez v1, :cond_1

    .line 1422
    iget-object v1, p0, Lcom/android/launcher3/Workspace;->Lg:Ljava/lang/Runnable;

    invoke-interface {v1}, Ljava/lang/Runnable;->run()V

    .line 1423
    iput-object v2, p0, Lcom/android/launcher3/Workspace;->Lg:Ljava/lang/Runnable;

    .line 1426
    :cond_1
    iget-object v1, p0, Lcom/android/launcher3/Workspace;->Lh:Ljava/lang/Runnable;

    if-eqz v1, :cond_2

    .line 1427
    iget-object v1, p0, Lcom/android/launcher3/Workspace;->Lh:Ljava/lang/Runnable;

    invoke-interface {v1}, Ljava/lang/Runnable;->run()V

    .line 1428
    iput-object v2, p0, Lcom/android/launcher3/Workspace;->Lh:Ljava/lang/Runnable;

    .line 1430
    :cond_2
    iget-boolean v1, p0, Lcom/android/launcher3/Workspace;->Lb:Z

    if-eqz v1, :cond_3

    .line 1434
    iput-boolean v0, p0, Lcom/android/launcher3/Workspace;->Lb:Z

    :cond_3
    return-void
.end method

.method public lL()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method protected lP()V
    .locals 1

    .line 1478
    invoke-direct {p0}, Lcom/android/launcher3/Workspace;->mY()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 1481
    iput-boolean v0, p0, Lcom/android/launcher3/Workspace;->Gn:Z

    .line 1482
    invoke-virtual {p0, v0}, Lcom/android/launcher3/Workspace;->as(I)V

    goto :goto_0

    .line 1484
    :cond_0
    invoke-super {p0}, Lcom/android/launcher3/PagedView;->lP()V

    :goto_0
    return-void
.end method

.method public lR()V
    .locals 1

    .line 3901
    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->nm()Z

    move-result v0

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lcom/android/launcher3/Workspace;->KY:Z

    if-nez v0, :cond_0

    .line 3902
    invoke-super {p0}, Lcom/android/launcher3/PagedView;->lR()V

    .line 3904
    :cond_0
    iget-object v0, p0, Lcom/android/launcher3/Workspace;->pD:Lcom/android/launcher3/Launcher;

    invoke-static {v0}, Lcom/android/launcher3/folder/Folder;->g(Lcom/android/launcher3/Launcher;)Lcom/android/launcher3/folder/Folder;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 3906
    invoke-virtual {v0}, Lcom/android/launcher3/folder/Folder;->qd()V

    :cond_1
    return-void
.end method

.method public lS()V
    .locals 1

    .line 3912
    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->nm()Z

    move-result v0

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lcom/android/launcher3/Workspace;->KY:Z

    if-nez v0, :cond_0

    .line 3913
    invoke-super {p0}, Lcom/android/launcher3/PagedView;->lS()V

    .line 3915
    :cond_0
    iget-object v0, p0, Lcom/android/launcher3/Workspace;->pD:Lcom/android/launcher3/Launcher;

    invoke-static {v0}, Lcom/android/launcher3/folder/Folder;->g(Lcom/android/launcher3/Launcher;)Lcom/android/launcher3/folder/Folder;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 3917
    invoke-virtual {v0}, Lcom/android/launcher3/folder/Folder;->qd()V

    :cond_1
    return-void
.end method

.method public lU()V
    .locals 0

    .line 2059
    invoke-super {p0}, Lcom/android/launcher3/PagedView;->lU()V

    .line 2061
    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->mG()V

    return-void
.end method

.method public lW()V
    .locals 9

    .line 2066
    iget-object v0, p0, Lcom/android/launcher3/Workspace;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->jG()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2067
    invoke-super {p0}, Lcom/android/launcher3/PagedView;->lW()V

    return-void

    .line 2072
    :cond_0
    iget-object v0, p0, Lcom/android/launcher3/Workspace;->Kw:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    .line 2073
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 2074
    iget-object v2, p0, Lcom/android/launcher3/Workspace;->Kw:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->clear()V

    .line 2075
    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->getChildCount()I

    move-result v2

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v2, :cond_1

    .line 2077
    invoke-virtual {p0, v4}, Lcom/android/launcher3/Workspace;->getChildAt(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Lcom/android/launcher3/CellLayout;

    .line 2078
    invoke-virtual {p0, v5}, Lcom/android/launcher3/Workspace;->c(Lcom/android/launcher3/CellLayout;)J

    move-result-wide v5

    .line 2079
    iget-object v7, p0, Lcom/android/launcher3/Workspace;->Kw:Ljava/util/ArrayList;

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 2080
    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 2082
    :cond_1
    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_2

    const-string v2, "Launcher.Workspace"

    .line 2084
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "removed screen is="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4}, Ldef/bjm;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 2085
    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Long;

    .line 2086
    iget-object v4, p0, Lcom/android/launcher3/Workspace;->Kv:Lcom/android/launcher3/util/n;

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v5

    invoke-virtual {v4, v5, v6}, Lcom/android/launcher3/util/n;->remove(J)V

    goto :goto_1

    .line 2091
    :cond_2
    :goto_2
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v3, v1, :cond_4

    .line 2092
    iget-object v1, p0, Lcom/android/launcher3/Workspace;->Kw:Ljava/util/ArrayList;

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Long;

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/Long;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    .line 2093
    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->nr()V

    .line 2094
    iget-object v0, p0, Lcom/android/launcher3/Workspace;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->gV()Ldef/he;

    move-result-object v0

    invoke-virtual {v0}, Ldef/he;->rf()V

    goto :goto_3

    :cond_3
    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    .line 2098
    :cond_4
    :goto_3
    iget-object v0, p0, Lcom/android/launcher3/Workspace;->pD:Lcom/android/launcher3/Launcher;

    iget-object v1, p0, Lcom/android/launcher3/Workspace;->Kw:Ljava/util/ArrayList;

    invoke-static {v0, v1}, Lcom/android/launcher3/LauncherModel;->a(Landroid/content/Context;Ljava/util/ArrayList;)V

    .line 2101
    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->mF()V

    .line 2102
    invoke-super {p0}, Lcom/android/launcher3/PagedView;->lW()V

    return-void
.end method

.method public mC()V
    .locals 1

    const/4 v0, 0x1

    .line 541
    iput-boolean v0, p0, Lcom/android/launcher3/Workspace;->Ky:Z

    return-void
.end method

.method protected mD()V
    .locals 2

    const/4 v0, 0x1

    .line 576
    iput v0, p0, Lcom/android/launcher3/Workspace;->FN:I

    .line 577
    iget-object v0, p0, Lcom/android/launcher3/Workspace;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->gT()Lcom/android/launcher3/k;

    move-result-object v0

    const/4 v1, 0x0

    .line 578
    invoke-virtual {p0, v1}, Lcom/android/launcher3/Workspace;->setWillNotDraw(Z)V

    .line 579
    invoke-virtual {p0, v1}, Lcom/android/launcher3/Workspace;->setClipChildren(Z)V

    .line 580
    invoke-virtual {p0, v1}, Lcom/android/launcher3/Workspace;->setClipToPadding(Z)V

    .line 582
    iget v1, p0, Lcom/android/launcher3/Workspace;->KR:F

    invoke-virtual {p0, v1}, Lcom/android/launcher3/Workspace;->setMinScale(F)V

    .line 583
    invoke-direct {p0}, Lcom/android/launcher3/Workspace;->mE()V

    .line 585
    iget v0, v0, Lcom/android/launcher3/k;->vy:I

    int-to-float v0, v0

    const v1, 0x3f0ccccd    # 0.55f

    mul-float v0, v0, v1

    iput v0, p0, Lcom/android/launcher3/Workspace;->Lq:F

    .line 588
    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->na()V

    return-void
.end method

.method mF()V
    .locals 1

    .line 621
    iget-object v0, p0, Lcom/android/launcher3/Workspace;->Kt:Landroid/animation/LayoutTransition;

    invoke-virtual {p0, v0}, Lcom/android/launcher3/Workspace;->setLayoutTransition(Landroid/animation/LayoutTransition;)V

    return-void
.end method

.method mG()V
    .locals 1

    const/4 v0, 0x0

    .line 625
    invoke-virtual {p0, v0}, Lcom/android/launcher3/Workspace;->setLayoutTransition(Landroid/animation/LayoutTransition;)V

    return-void
.end method

.method public mH()Z
    .locals 1

    .line 641
    iget v0, p0, Lcom/android/launcher3/Workspace;->Gj:I

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public mI()V
    .locals 2

    .line 704
    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->mG()V

    .line 708
    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->ni()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 709
    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->mL()V

    .line 713
    :cond_0
    sget v0, Lcom/android/launcher3/ba$j;->search_container_workspace:I

    invoke-virtual {p0, v0}, Lcom/android/launcher3/Workspace;->findViewById(I)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 715
    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup;

    invoke-virtual {v1, v0}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 719
    :cond_1
    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->removeAllViews()V

    .line 720
    iget-object v1, p0, Lcom/android/launcher3/Workspace;->Kw:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    .line 721
    iget-object v1, p0, Lcom/android/launcher3/Workspace;->Kv:Lcom/android/launcher3/util/n;

    invoke-virtual {v1}, Lcom/android/launcher3/util/n;->clear()V

    .line 724
    invoke-virtual {p0, v0}, Lcom/android/launcher3/Workspace;->B(Landroid/view/View;)V

    .line 727
    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->mF()V

    return-void
.end method

.method public mJ()Z
    .locals 3

    .line 774
    iget-object v0, p0, Lcom/android/launcher3/Workspace;->Kv:Lcom/android/launcher3/util/n;

    const-wide/16 v1, 0x3e8

    invoke-virtual {v0, v1, v2}, Lcom/android/launcher3/util/n;->get(J)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public mK()V
    .locals 5

    .line 784
    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    sget v1, Lcom/android/launcher3/ba$m;->workspace_screen:I

    const/4 v2, 0x0

    invoke-virtual {v0, v1, p0, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/android/launcher3/CellLayout;

    .line 785
    invoke-virtual {v0}, Lcom/android/launcher3/CellLayout;->hp()V

    .line 786
    invoke-virtual {v0}, Lcom/android/launcher3/CellLayout;->hs()V

    .line 787
    invoke-virtual {v0}, Lcom/android/launcher3/CellLayout;->ht()V

    .line 789
    iget-object v1, p0, Lcom/android/launcher3/Workspace;->Kv:Lcom/android/launcher3/util/n;

    const-wide/16 v3, -0x12d

    invoke-virtual {v1, v3, v4, v0}, Lcom/android/launcher3/util/n;->put(JLjava/lang/Object;)V

    .line 790
    iget-object v1, p0, Lcom/android/launcher3/Workspace;->Kw:Ljava/util/ArrayList;

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    .line 793
    invoke-virtual {v0, v2, v2, v2, v2}, Lcom/android/launcher3/CellLayout;->setPadding(IIII)V

    .line 795
    invoke-virtual {p0, v0}, Lcom/android/launcher3/Workspace;->v(Landroid/view/View;)V

    .line 798
    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->getCurrentPage()I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {p0, v0}, Lcom/android/launcher3/Workspace;->setCurrentPage(I)V

    return-void
.end method

.method public mL()V
    .locals 4

    const-wide/16 v0, -0x12d

    .line 802
    invoke-virtual {p0, v0, v1}, Lcom/android/launcher3/Workspace;->u(J)Lcom/android/launcher3/CellLayout;

    move-result-object v2

    if-eqz v2, :cond_1

    .line 807
    iget-object v3, p0, Lcom/android/launcher3/Workspace;->Kv:Lcom/android/launcher3/util/n;

    invoke-virtual {v3, v0, v1}, Lcom/android/launcher3/util/n;->remove(J)V

    .line 808
    iget-object v3, p0, Lcom/android/launcher3/Workspace;->Kw:Ljava/util/ArrayList;

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 809
    invoke-virtual {p0, v2}, Lcom/android/launcher3/Workspace;->removeView(Landroid/view/View;)V

    .line 811
    iget-object v0, p0, Lcom/android/launcher3/Workspace;->KF:Lcom/android/launcher3/Launcher$a;

    if-eqz v0, :cond_0

    .line 812
    iget-object v0, p0, Lcom/android/launcher3/Workspace;->KF:Lcom/android/launcher3/Launcher$a;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Lcom/android/launcher3/Launcher$a;->p(F)V

    .line 813
    iget-object v0, p0, Lcom/android/launcher3/Workspace;->KF:Lcom/android/launcher3/Launcher$a;

    invoke-interface {v0}, Lcom/android/launcher3/Launcher$a;->onHide()V

    :cond_0
    const/4 v0, 0x0

    .line 816
    iput-object v0, p0, Lcom/android/launcher3/Workspace;->KF:Lcom/android/launcher3/Launcher$a;

    .line 819
    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->getCurrentPage()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {p0, v0}, Lcom/android/launcher3/Workspace;->setCurrentPage(I)V

    return-void

    .line 804
    :cond_1
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "Expected custom content screen to exist"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public mM()V
    .locals 5

    const/4 v0, 0x0

    .line 860
    iput-object v0, p0, Lcom/android/launcher3/Workspace;->Kx:Ljava/lang/Runnable;

    .line 862
    iget-object v0, p0, Lcom/android/launcher3/Workspace;->Ku:Lcom/android/launcher3/ShortcutAndWidgetContainer;

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_1

    .line 863
    iget-object v0, p0, Lcom/android/launcher3/Workspace;->Ku:Lcom/android/launcher3/ShortcutAndWidgetContainer;

    invoke-virtual {v0}, Lcom/android/launcher3/ShortcutAndWidgetContainer;->getChildCount()I

    move-result v0

    if-ne v0, v2, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 866
    :goto_0
    iget-object v3, p0, Lcom/android/launcher3/Workspace;->Ku:Lcom/android/launcher3/ShortcutAndWidgetContainer;

    invoke-virtual {v3}, Lcom/android/launcher3/ShortcutAndWidgetContainer;->getParent()Landroid/view/ViewParent;

    move-result-object v3

    check-cast v3, Lcom/android/launcher3/CellLayout;

    .line 867
    invoke-virtual {p0, v3}, Lcom/android/launcher3/Workspace;->indexOfChild(Landroid/view/View;)I

    move-result v3

    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->getChildCount()I

    move-result v4

    sub-int/2addr v4, v2

    if-ne v3, v4, :cond_2

    const/4 v1, 0x1

    goto :goto_1

    :cond_1
    const/4 v0, 0x0

    :cond_2
    :goto_1
    if-eqz v0, :cond_3

    if-eqz v1, :cond_3

    return-void

    .line 876
    :cond_3
    iget-object v0, p0, Lcom/android/launcher3/Workspace;->Kv:Lcom/android/launcher3/util/n;

    const-wide/16 v1, -0xc9

    invoke-virtual {v0, v1, v2}, Lcom/android/launcher3/util/n;->containsKey(J)Z

    move-result v0

    if-nez v0, :cond_4

    .line 877
    invoke-virtual {p0, v1, v2}, Lcom/android/launcher3/Workspace;->t(J)V

    :cond_4
    return-void
.end method

.method public mN()V
    .locals 0

    return-void
.end method

.method public mO()Z
    .locals 3

    .line 887
    iget-object v0, p0, Lcom/android/launcher3/Workspace;->Kv:Lcom/android/launcher3/util/n;

    const-wide/16 v1, -0xc9

    invoke-virtual {v0, v1, v2}, Lcom/android/launcher3/util/n;->containsKey(J)Z

    move-result v0

    if-nez v0, :cond_0

    .line 888
    invoke-virtual {p0, v1, v2}, Lcom/android/launcher3/Workspace;->t(J)V

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method protected mP()V
    .locals 5

    .line 895
    iget-object v0, p0, Lcom/android/launcher3/Workspace;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->jG()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 900
    :cond_0
    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->mR()Z

    move-result v0

    if-nez v0, :cond_4

    iget-object v0, p0, Lcom/android/launcher3/Workspace;->Kw:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-nez v0, :cond_1

    goto :goto_0

    .line 902
    :cond_1
    iget-object v0, p0, Lcom/android/launcher3/Workspace;->Kw:Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/android/launcher3/Workspace;->Kw:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    const-wide/16 v2, -0x12d

    cmp-long v4, v0, v2

    if-nez v4, :cond_2

    return-void

    .line 906
    :cond_2
    iget-object v2, p0, Lcom/android/launcher3/Workspace;->Kv:Lcom/android/launcher3/util/n;

    invoke-virtual {v2, v0, v1}, Lcom/android/launcher3/util/n;->get(J)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/launcher3/CellLayout;

    .line 909
    invoke-virtual {v2}, Lcom/android/launcher3/CellLayout;->getShortcutsAndWidgets()Lcom/android/launcher3/ShortcutAndWidgetContainer;

    move-result-object v3

    invoke-virtual {v3}, Lcom/android/launcher3/ShortcutAndWidgetContainer;->getChildCount()I

    move-result v3

    if-nez v3, :cond_3

    .line 910
    invoke-virtual {v2}, Lcom/android/launcher3/CellLayout;->ho()Z

    move-result v3

    if-nez v3, :cond_3

    invoke-virtual {v2}, Lcom/android/launcher3/CellLayout;->hw()Z

    move-result v3

    if-nez v3, :cond_3

    .line 911
    iget-object v3, p0, Lcom/android/launcher3/Workspace;->Kv:Lcom/android/launcher3/util/n;

    invoke-virtual {v3, v0, v1}, Lcom/android/launcher3/util/n;->remove(J)V

    .line 912
    iget-object v3, p0, Lcom/android/launcher3/Workspace;->Kw:Ljava/util/ArrayList;

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 915
    iget-object v0, p0, Lcom/android/launcher3/Workspace;->Kv:Lcom/android/launcher3/util/n;

    const-wide/16 v3, -0xc9

    invoke-virtual {v0, v3, v4, v2}, Lcom/android/launcher3/util/n;->put(JLjava/lang/Object;)V

    .line 916
    iget-object v0, p0, Lcom/android/launcher3/Workspace;->Kw:Ljava/util/ArrayList;

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 919
    iget-object v0, p0, Lcom/android/launcher3/Workspace;->pD:Lcom/android/launcher3/Launcher;

    iget-object v1, p0, Lcom/android/launcher3/Workspace;->Kw:Ljava/util/ArrayList;

    invoke-static {v0, v1}, Lcom/android/launcher3/LauncherModel;->a(Landroid/content/Context;Ljava/util/ArrayList;)V

    :cond_3
    return-void

    :cond_4
    :goto_0
    return-void
.end method

.method public mQ()V
    .locals 0

    return-void
.end method

.method public mR()Z
    .locals 4

    .line 1022
    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->getChildCount()I

    move-result v0

    .line 1023
    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->nj()I

    move-result v1

    sub-int/2addr v0, v1

    .line 1024
    iget-object v1, p0, Lcom/android/launcher3/Workspace;->Kv:Lcom/android/launcher3/util/n;

    const-wide/16 v2, -0xc9

    invoke-virtual {v1, v2, v3}, Lcom/android/launcher3/util/n;->containsKey(J)Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_0

    if-le v0, v2, :cond_0

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    return v2
.end method

.method public mS()J
    .locals 4

    .line 1028
    iget-object v0, p0, Lcom/android/launcher3/Workspace;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->jG()Z

    move-result v0

    if-eqz v0, :cond_0

    const-wide/16 v0, -0x1

    return-wide v0

    .line 1033
    :cond_0
    iget-object v0, p0, Lcom/android/launcher3/Workspace;->Kv:Lcom/android/launcher3/util/n;

    const-wide/16 v1, -0xc9

    invoke-virtual {v0, v1, v2}, Lcom/android/launcher3/util/n;->get(J)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/launcher3/CellLayout;

    .line 1034
    iget-object v3, p0, Lcom/android/launcher3/Workspace;->Kv:Lcom/android/launcher3/util/n;

    invoke-virtual {v3, v1, v2}, Lcom/android/launcher3/util/n;->remove(J)V

    .line 1035
    iget-object v3, p0, Lcom/android/launcher3/Workspace;->Kw:Ljava/util/ArrayList;

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 1037
    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const-string v2, "generate_new_screen_id"

    invoke-static {v1, v2}, Lcom/android/launcher3/al$e;->a(Landroid/content/ContentResolver;Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v1

    const-string v2, "value"

    .line 1039
    invoke-virtual {v1, v2}, Landroid/os/Bundle;->getLong(Ljava/lang/String;)J

    move-result-wide v1

    .line 1040
    iget-object v3, p0, Lcom/android/launcher3/Workspace;->Kv:Lcom/android/launcher3/util/n;

    invoke-virtual {v3, v1, v2, v0}, Lcom/android/launcher3/util/n;->put(JLjava/lang/Object;)V

    .line 1041
    iget-object v0, p0, Lcom/android/launcher3/Workspace;->Kw:Ljava/util/ArrayList;

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1044
    iget-object v0, p0, Lcom/android/launcher3/Workspace;->pD:Lcom/android/launcher3/Launcher;

    iget-object v3, p0, Lcom/android/launcher3/Workspace;->Kw:Ljava/util/ArrayList;

    invoke-static {v0, v3}, Lcom/android/launcher3/LauncherModel;->a(Landroid/content/Context;Ljava/util/ArrayList;)V

    return-wide v1
.end method

.method public mT()J
    .locals 3

    .line 1050
    iget-object v0, p0, Lcom/android/launcher3/Workspace;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->jG()Z

    move-result v0

    const-wide/16 v1, -0x1

    if-eqz v0, :cond_0

    return-wide v1

    :cond_0
    return-wide v1
.end method

.method public mU()V
    .locals 12

    .line 1086
    iget-object v0, p0, Lcom/android/launcher3/Workspace;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->jG()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 1092
    :cond_0
    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->lB()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    .line 1093
    iput-boolean v1, p0, Lcom/android/launcher3/Workspace;->Lb:Z

    return-void

    .line 1097
    :cond_1
    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->getNextPage()I

    move-result v0

    .line 1098
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 1099
    iget-object v3, p0, Lcom/android/launcher3/Workspace;->Kv:Lcom/android/launcher3/util/n;

    invoke-virtual {v3}, Lcom/android/launcher3/util/n;->size()I

    move-result v3

    const/4 v4, 0x0

    const/4 v5, 0x0

    :goto_0
    if-ge v5, v3, :cond_3

    .line 1101
    iget-object v6, p0, Lcom/android/launcher3/Workspace;->Kv:Lcom/android/launcher3/util/n;

    invoke-virtual {v6, v5}, Lcom/android/launcher3/util/n;->keyAt(I)J

    move-result-wide v6

    .line 1102
    iget-object v8, p0, Lcom/android/launcher3/Workspace;->Kv:Lcom/android/launcher3/util/n;

    invoke-virtual {v8, v5}, Lcom/android/launcher3/util/n;->valueAt(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/android/launcher3/CellLayout;

    const-wide/16 v9, 0x0

    cmp-long v11, v6, v9

    if-ltz v11, :cond_2

    .line 1105
    invoke-virtual {v8}, Lcom/android/launcher3/CellLayout;->getShortcutsAndWidgets()Lcom/android/launcher3/ShortcutAndWidgetContainer;

    move-result-object v9

    invoke-virtual {v9}, Lcom/android/launcher3/ShortcutAndWidgetContainer;->getChildCount()I

    move-result v9

    if-nez v9, :cond_2

    .line 1106
    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->getContext()Landroid/content/Context;

    move-result-object v9

    invoke-static {v9}, Lcom/android/launcher3/bf;->ak(Landroid/content/Context;)J

    move-result-wide v9

    cmp-long v11, v6, v9

    if-eqz v11, :cond_2

    .line 1107
    invoke-virtual {v8}, Lcom/android/launcher3/CellLayout;->hw()Z

    move-result v8

    if-nez v8, :cond_2

    .line 1108
    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    invoke-virtual {v2, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_2
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 1114
    :cond_3
    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->nj()I

    move-result v3

    add-int/2addr v3, v1

    .line 1117
    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_6

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Long;

    .line 1118
    iget-object v6, p0, Lcom/android/launcher3/Workspace;->Kv:Lcom/android/launcher3/util/n;

    invoke-virtual {v5}, Ljava/lang/Long;->longValue()J

    move-result-wide v7

    invoke-virtual {v6, v7, v8}, Lcom/android/launcher3/util/n;->get(J)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/android/launcher3/CellLayout;

    .line 1119
    iget-object v7, p0, Lcom/android/launcher3/Workspace;->Kv:Lcom/android/launcher3/util/n;

    invoke-virtual {v5}, Ljava/lang/Long;->longValue()J

    move-result-wide v8

    invoke-virtual {v7, v8, v9}, Lcom/android/launcher3/util/n;->remove(J)V

    .line 1120
    iget-object v7, p0, Lcom/android/launcher3/Workspace;->Kw:Ljava/util/ArrayList;

    invoke-virtual {v7, v5}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 1122
    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->getChildCount()I

    move-result v5

    if-le v5, v3, :cond_5

    .line 1123
    invoke-virtual {p0, v6}, Lcom/android/launcher3/Workspace;->indexOfChild(Landroid/view/View;)I

    move-result v5

    if-ge v5, v0, :cond_4

    add-int/lit8 v4, v4, 0x1

    .line 1127
    :cond_4
    invoke-virtual {p0, v6}, Lcom/android/launcher3/Workspace;->removeView(Landroid/view/View;)V

    goto :goto_1

    :cond_5
    const/4 v5, 0x0

    .line 1130
    iput-object v5, p0, Lcom/android/launcher3/Workspace;->Kx:Ljava/lang/Runnable;

    .line 1131
    iget-object v5, p0, Lcom/android/launcher3/Workspace;->Kv:Lcom/android/launcher3/util/n;

    const-wide/16 v7, -0xc9

    invoke-virtual {v5, v7, v8, v6}, Lcom/android/launcher3/util/n;->put(JLjava/lang/Object;)V

    .line 1132
    iget-object v5, p0, Lcom/android/launcher3/Workspace;->Kw:Ljava/util/ArrayList;

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 1136
    :cond_6
    invoke-virtual {v2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_7

    .line 1138
    iget-object v1, p0, Lcom/android/launcher3/Workspace;->pD:Lcom/android/launcher3/Launcher;

    iget-object v2, p0, Lcom/android/launcher3/Workspace;->Kw:Ljava/util/ArrayList;

    invoke-static {v1, v2}, Lcom/android/launcher3/LauncherModel;->a(Landroid/content/Context;Ljava/util/ArrayList;)V

    :cond_7
    if-ltz v4, :cond_8

    sub-int/2addr v0, v4

    .line 1142
    invoke-virtual {p0, v0}, Lcom/android/launcher3/Workspace;->setCurrentPage(I)V

    :cond_8
    return-void
.end method

.method public mV()Z
    .locals 1

    .line 1268
    iget-boolean v0, p0, Lcom/android/launcher3/Workspace;->KY:Z

    return v0
.end method

.method public mW()Z
    .locals 2

    .line 1276
    iget-boolean v0, p0, Lcom/android/launcher3/Workspace;->KY:Z

    if-eqz v0, :cond_1

    iget v0, p0, Lcom/android/launcher3/Workspace;->LL:F

    const/high16 v1, 0x3f000000    # 0.5f

    cmpl-float v0, v0, v1

    if-lez v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method

.method protected mX()V
    .locals 9

    .line 1325
    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_2

    .line 1327
    invoke-virtual {p0, v2}, Lcom/android/launcher3/Workspace;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Lcom/android/launcher3/CellLayout;

    .line 1328
    invoke-virtual {v3}, Lcom/android/launcher3/CellLayout;->getShortcutsAndWidgets()Lcom/android/launcher3/ShortcutAndWidgetContainer;

    move-result-object v3

    .line 1329
    invoke-virtual {v3}, Lcom/android/launcher3/ShortcutAndWidgetContainer;->getChildCount()I

    move-result v4

    const/4 v5, 0x0

    :goto_1
    if-ge v5, v4, :cond_1

    .line 1331
    invoke-virtual {v3, v5}, Lcom/android/launcher3/ShortcutAndWidgetContainer;->getChildAt(I)Landroid/view/View;

    move-result-object v6

    .line 1333
    instance-of v7, v6, Lcom/android/launcher3/LauncherAppWidgetHostView;

    if-eqz v7, :cond_0

    .line 1334
    invoke-virtual {v6}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v7

    instance-of v7, v7, Lcom/android/launcher3/af;

    if-eqz v7, :cond_0

    .line 1335
    invoke-virtual {v6}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/android/launcher3/af;

    .line 1336
    check-cast v6, Lcom/android/launcher3/LauncherAppWidgetHostView;

    .line 1337
    iget-object v8, p0, Lcom/android/launcher3/Workspace;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v8}, Lcom/android/launcher3/Launcher;->getOrientation()I

    move-result v8

    invoke-virtual {v6, v8}, Lcom/android/launcher3/LauncherAppWidgetHostView;->ab(I)Z

    move-result v8

    if-eqz v8, :cond_0

    .line 1340
    iget-object v8, p0, Lcom/android/launcher3/Workspace;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v8, v6, v7, v1}, Lcom/android/launcher3/Launcher;->a(Landroid/view/View;Lcom/android/launcher3/aa;Z)Z

    .line 1341
    iget-object v6, p0, Lcom/android/launcher3/Workspace;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v6, v7}, Lcom/android/launcher3/Launcher;->b(Lcom/android/launcher3/af;)V

    :cond_0
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method

.method public mw()V
    .locals 1

    const/4 v0, 0x1

    .line 3838
    iput-boolean v0, p0, Lcom/android/launcher3/Workspace;->LN:Z

    return-void
.end method

.method protected n(Landroid/view/MotionEvent;)V
    .locals 12

    .line 2023
    iget-object v0, p0, Lcom/android/launcher3/Workspace;->KN:[I

    .line 2024
    invoke-virtual {p0, v0}, Lcom/android/launcher3/Workspace;->getLocationOnScreen([I)V

    .line 2026
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionIndex()I

    move-result v1

    const/4 v2, 0x0

    .line 2027
    aget v3, v0, v2

    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->getX(I)F

    move-result v4

    float-to-int v4, v4

    add-int/2addr v3, v4

    aput v3, v0, v2

    const/4 v3, 0x1

    .line 2028
    aget v4, v0, v3

    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->getY(I)F

    move-result v1

    float-to-int v1, v1

    add-int/2addr v4, v1

    aput v4, v0, v3

    .line 2030
    iget-object v5, p0, Lcom/android/launcher3/Workspace;->Io:Landroid/app/WallpaperManager;

    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->getWindowToken()Landroid/os/IBinder;

    move-result-object v6

    .line 2031
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result p1

    if-ne p1, v3, :cond_0

    const-string p1, "android.wallpaper.tap"

    :goto_0
    move-object v7, p1

    goto :goto_1

    :cond_0
    const-string p1, "android.wallpaper.secondaryTap"

    goto :goto_0

    :goto_1
    aget v8, v0, v2

    aget v9, v0, v3

    const/4 v10, 0x0

    const/4 v11, 0x0

    .line 2030
    invoke-virtual/range {v5 .. v11}, Landroid/app/WallpaperManager;->sendWallpaperCommand(Landroid/os/IBinder;Ljava/lang/String;IIILandroid/os/Bundle;)V

    return-void
.end method

.method public nB()V
    .locals 2

    .line 3825
    new-instance v0, Lcom/android/launcher3/Workspace$6;

    invoke-direct {v0, p0}, Lcom/android/launcher3/Workspace$6;-><init>(Lcom/android/launcher3/Workspace;)V

    const/4 v1, 0x0

    invoke-virtual {p0, v1, v0}, Lcom/android/launcher3/Workspace;->a(ZLcom/android/launcher3/Workspace$c;)V

    return-void
.end method

.method public nC()V
    .locals 4

    .line 3889
    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    .line 3891
    iget-object v2, p0, Lcom/android/launcher3/Workspace;->LJ:Ljava/util/ArrayList;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    .line 3892
    invoke-virtual {p0, v1}, Lcom/android/launcher3/Workspace;->az(I)V

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 3895
    :cond_1
    iget-object v0, p0, Lcom/android/launcher3/Workspace;->LJ:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    const/4 v0, 0x0

    .line 3896
    iput-object v0, p0, Lcom/android/launcher3/Workspace;->LI:Landroid/util/SparseArray;

    return-void
.end method

.method protected nD()V
    .locals 2

    .line 4013
    new-instance v0, Lcom/android/launcher3/Workspace$11;

    invoke-direct {v0, p0}, Lcom/android/launcher3/Workspace$11;-><init>(Lcom/android/launcher3/Workspace;)V

    const/4 v1, 0x0

    invoke-virtual {p0, v1, v0}, Lcom/android/launcher3/Workspace;->a(ZLcom/android/launcher3/Workspace$c;)V

    return-void
.end method

.method public nE()V
    .locals 2

    .line 4466
    new-instance v0, Lcom/android/launcher3/Workspace$18;

    invoke-direct {v0, p0}, Lcom/android/launcher3/Workspace$18;-><init>(Lcom/android/launcher3/Workspace;)V

    const/4 v1, 0x0

    invoke-virtual {p0, v1, v0}, Lcom/android/launcher3/Workspace;->a(ZLcom/android/launcher3/Workspace$c;)V

    return-void
.end method

.method protected nF()Z
    .locals 1

    .line 4489
    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->getServicePage()Lcom/android/launcher3/CellLayout;

    move-result-object v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method protected nG()I
    .locals 2

    const-wide/16 v0, -0x3e9

    .line 4493
    invoke-virtual {p0, v0, v1}, Lcom/android/launcher3/Workspace;->v(J)I

    move-result v0

    return v0
.end method

.method public nH()Z
    .locals 2

    .line 4497
    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->nF()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->getNextPage()I

    move-result v0

    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->nG()I

    move-result v1

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method protected na()V
    .locals 3

    .line 1711
    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 1712
    sget-object v1, Lcom/android/launcher3/bf;->THREAD_POOL_EXECUTOR:Ljava/util/concurrent/Executor;

    new-instance v2, Lcom/android/launcher3/-$$Lambda$Workspace$pQBbMTHYTW4bAPR6tFReE07TYVg;

    invoke-direct {v2, p0, v0}, Lcom/android/launcher3/-$$Lambda$Workspace$pQBbMTHYTW4bAPR6tFReE07TYVg;-><init>(Lcom/android/launcher3/Workspace;Landroid/content/Context;)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method public nc()V
    .locals 0

    .line 1737
    invoke-direct {p0}, Lcom/android/launcher3/Workspace;->nb()V

    .line 1738
    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->na()V

    return-void
.end method

.method public nd()V
    .locals 2

    .line 1742
    iget-object v0, p0, Lcom/android/launcher3/Workspace;->Le:Lcom/android/launcher3/util/ai;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/android/launcher3/util/ai;->aR(Z)V

    return-void
.end method

.method public ne()V
    .locals 1

    .line 1746
    iget-object v0, p0, Lcom/android/launcher3/Workspace;->Le:Lcom/android/launcher3/util/ai;

    invoke-virtual {v0}, Lcom/android/launcher3/util/ai;->ti()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    .line 1747
    iput-boolean v0, p0, Lcom/android/launcher3/Workspace;->Lf:Z

    .line 1748
    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->requestLayout()V

    :cond_0
    return-void
.end method

.method public nf()V
    .locals 1

    const/4 v0, 0x0

    .line 1781
    invoke-virtual {p0, v0}, Lcom/android/launcher3/Workspace;->ap(Z)Z

    return-void
.end method

.method public ng()V
    .locals 1

    .line 1800
    iget-boolean v0, p0, Lcom/android/launcher3/Workspace;->Gm:Z

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->mH()Z

    move-result v0

    if-nez v0, :cond_0

    .line 1801
    iget v0, p0, Lcom/android/launcher3/Workspace;->FN:I

    invoke-virtual {p0, v0}, Lcom/android/launcher3/Workspace;->ar(I)V

    :cond_0
    return-void
.end method

.method public ni()Z
    .locals 6

    .line 1827
    iget-object v0, p0, Lcom/android/launcher3/Workspace;->Kw:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x0

    if-lez v0, :cond_0

    iget-object v0, p0, Lcom/android/launcher3/Workspace;->Kw:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    const-wide/16 v4, -0x12d

    cmp-long v0, v2, v4

    if-nez v0, :cond_0

    const/4 v1, 0x1

    :cond_0
    return v1
.end method

.method public nj()I
    .locals 1

    .line 1831
    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->ni()Z

    move-result v0

    return v0
.end method

.method public nk()Z
    .locals 1

    .line 1835
    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->ni()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->getNextPage()I

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public nm()Z
    .locals 2

    .line 1929
    iget-object v0, p0, Lcom/android/launcher3/Workspace;->KX:Lcom/android/launcher3/Workspace$State;

    sget-object v1, Lcom/android/launcher3/Workspace$State;->NORMAL:Lcom/android/launcher3/Workspace$State;

    if-eq v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public nn()Z
    .locals 2

    .line 1936
    iget-object v0, p0, Lcom/android/launcher3/Workspace;->KX:Lcom/android/launcher3/Workspace$State;

    sget-object v1, Lcom/android/launcher3/Workspace$State;->NORMAL:Lcom/android/launcher3/Workspace$State;

    if-eq v0, v1, :cond_1

    iget-object v0, p0, Lcom/android/launcher3/Workspace;->KX:Lcom/android/launcher3/Workspace$State;

    sget-object v1, Lcom/android/launcher3/Workspace$State;->SPRING_LOADED:Lcom/android/launcher3/Workspace$State;

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method

.method public np()V
    .locals 4

    const/4 v0, 0x1

    .line 2011
    invoke-virtual {p0, v0}, Lcom/android/launcher3/Workspace;->av(Z)V

    .line 2012
    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->getWindowToken()Landroid/os/IBinder;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 2013
    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->getChildCount()I

    move-result v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_0

    .line 2015
    invoke-virtual {p0, v2}, Lcom/android/launcher3/Workspace;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Lcom/android/launcher3/CellLayout;

    .line 2016
    invoke-virtual {v3}, Lcom/android/launcher3/CellLayout;->hn()V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 2019
    :cond_0
    invoke-virtual {p0, v1}, Lcom/android/launcher3/Workspace;->av(Z)V

    return-void
.end method

.method public nq()V
    .locals 1

    .line 2041
    iget-object v0, p0, Lcom/android/launcher3/Workspace;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->jq()Lcom/android/launcher3/dragndrop/DragLayer;

    move-result-object v0

    .line 2042
    invoke-virtual {v0}, Lcom/android/launcher3/dragndrop/DragLayer;->pu()V

    return-void
.end method

.method protected nr()V
    .locals 2

    .line 2106
    iget-object v0, p0, Lcom/android/launcher3/Workspace;->pD:Lcom/android/launcher3/Launcher;

    instance-of v0, v0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;

    if-eqz v0, :cond_0

    .line 2107
    iget-object v0, p0, Lcom/android/launcher3/Workspace;->pD:Lcom/android/launcher3/Launcher;

    check-cast v0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->aiB()Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar;

    move-result-object v0

    .line 2108
    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar;->getDeleteImage()Landroid/widget/ImageView;

    move-result-object v0

    .line 2109
    iget-object v1, p0, Lcom/android/launcher3/Workspace;->pD:Lcom/android/launcher3/Launcher;

    invoke-static {v1, v0}, Ldef/azo;->a(Landroid/app/Activity;Landroid/widget/ImageView;)V

    :cond_0
    return-void
.end method

.method public ns()Z
    .locals 2

    .line 2114
    iget-object v0, p0, Lcom/android/launcher3/Workspace;->KX:Lcom/android/launcher3/Workspace$State;

    sget-object v1, Lcom/android/launcher3/Workspace$State;->OVERVIEW:Lcom/android/launcher3/Workspace$State;

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public nt()V
    .locals 3

    .line 2232
    sget-boolean v0, Lcom/android/launcher3/bf;->Jv:Z

    if-nez v0, :cond_0

    return-void

    .line 2237
    :cond_0
    iget-object v0, p0, Lcom/android/launcher3/Workspace;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->getAccessibilityDelegate()Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate;

    move-result-object v0

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/android/launcher3/Workspace;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->getAccessibilityDelegate()Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate;->nK()Z

    move-result v0

    if-nez v0, :cond_4

    .line 2238
    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->getPageCount()I

    move-result v0

    .line 2239
    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->nj()I

    move-result v1

    :goto_0
    if-ge v1, v0, :cond_1

    .line 2240
    invoke-virtual {p0, v1}, Lcom/android/launcher3/Workspace;->ah(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Lcom/android/launcher3/CellLayout;

    invoke-direct {p0, v2, v1}, Lcom/android/launcher3/Workspace;->a(Lcom/android/launcher3/CellLayout;I)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 2242
    :cond_1
    iget-object v0, p0, Lcom/android/launcher3/Workspace;->KX:Lcom/android/launcher3/Workspace$State;

    sget-object v1, Lcom/android/launcher3/Workspace$State;->NORMAL:Lcom/android/launcher3/Workspace$State;

    if-eq v0, v1, :cond_3

    iget-object v0, p0, Lcom/android/launcher3/Workspace;->KX:Lcom/android/launcher3/Workspace$State;

    sget-object v1, Lcom/android/launcher3/Workspace$State;->OVERVIEW:Lcom/android/launcher3/Workspace$State;

    if-ne v0, v1, :cond_2

    goto :goto_1

    :cond_2
    const/4 v0, 0x4

    goto :goto_2

    :cond_3
    :goto_1
    const/4 v0, 0x0

    :goto_2
    invoke-virtual {p0, v0}, Lcom/android/launcher3/Workspace;->setImportantForAccessibility(I)V

    :cond_4
    return-void
.end method

.method public nu()V
    .locals 1

    const/4 v0, 0x0

    .line 2290
    iput-boolean v0, p0, Lcom/android/launcher3/Workspace;->KY:Z

    .line 2291
    invoke-virtual {p0, v0}, Lcom/android/launcher3/Workspace;->av(Z)V

    .line 2292
    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->nw()V

    .line 2293
    iput-boolean v0, p0, Lcom/android/launcher3/Workspace;->LV:Z

    const/high16 v0, 0x3f800000    # 1.0f

    .line 2294
    iput v0, p0, Lcom/android/launcher3/Workspace;->LL:F

    return-void
.end method

.method nv()V
    .locals 2

    .line 2298
    iget-object v0, p0, Lcom/android/launcher3/Workspace;->KX:Lcom/android/launcher3/Workspace$State;

    sget-object v1, Lcom/android/launcher3/Workspace$State;->NORMAL:Lcom/android/launcher3/Workspace$State;

    if-ne v0, v1, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    const/4 v0, 0x4

    .line 2299
    :goto_0
    invoke-virtual {p0, v0}, Lcom/android/launcher3/Workspace;->setCustomContentVisibility(I)V

    return-void
.end method

.method nw()V
    .locals 5

    .line 2313
    iget-object v0, p0, Lcom/android/launcher3/Workspace;->KX:Lcom/android/launcher3/Workspace$State;

    sget-object v1, Lcom/android/launcher3/Workspace$State;->NORMAL:Lcom/android/launcher3/Workspace$State;

    const/4 v2, 0x0

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_1

    .line 2314
    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->ni()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 2315
    iget-object v1, p0, Lcom/android/launcher3/Workspace;->Kv:Lcom/android/launcher3/util/n;

    const-wide/16 v3, -0x12d

    invoke-virtual {v1, v3, v4}, Lcom/android/launcher3/util/n;->get(J)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/launcher3/CellLayout;

    invoke-virtual {v1, v2}, Lcom/android/launcher3/CellLayout;->setVisibility(I)V

    .line 2317
    :cond_1
    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->getServicePage()Lcom/android/launcher3/CellLayout;

    move-result-object v1

    if-eqz v0, :cond_2

    if-eqz v1, :cond_2

    .line 2319
    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->mG()V

    .line 2320
    invoke-virtual {v1, v2}, Lcom/android/launcher3/CellLayout;->setVisibility(I)V

    .line 2321
    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->mF()V

    :cond_2
    return-void
.end method

.method nx()V
    .locals 5

    .line 2326
    iget-object v0, p0, Lcom/android/launcher3/Workspace;->KX:Lcom/android/launcher3/Workspace$State;

    sget-object v1, Lcom/android/launcher3/Workspace$State;->NORMAL:Lcom/android/launcher3/Workspace$State;

    if-eq v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    const/4 v1, 0x4

    if-eqz v0, :cond_1

    .line 2327
    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->ni()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 2328
    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->mG()V

    .line 2329
    iget-object v2, p0, Lcom/android/launcher3/Workspace;->Kv:Lcom/android/launcher3/util/n;

    const-wide/16 v3, -0x12d

    invoke-virtual {v2, v3, v4}, Lcom/android/launcher3/util/n;->get(J)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/launcher3/CellLayout;

    invoke-virtual {v2, v1}, Lcom/android/launcher3/CellLayout;->setVisibility(I)V

    .line 2330
    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->mF()V

    .line 2332
    :cond_1
    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->getServicePage()Lcom/android/launcher3/CellLayout;

    move-result-object v2

    if-eqz v0, :cond_2

    if-eqz v2, :cond_2

    .line 2334
    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->mG()V

    .line 2335
    invoke-virtual {v2, v1}, Lcom/android/launcher3/CellLayout;->setVisibility(I)V

    .line 2336
    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->mF()V

    :cond_2
    return-void
.end method

.method protected onAttachedToWindow()V
    .locals 2

    .line 1888
    invoke-super {p0}, Lcom/android/launcher3/PagedView;->onAttachedToWindow()V

    .line 1889
    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->getWindowToken()Landroid/os/IBinder;

    move-result-object v0

    .line 1890
    iget-object v1, p0, Lcom/android/launcher3/Workspace;->Le:Lcom/android/launcher3/util/ai;

    invoke-virtual {v1, v0}, Lcom/android/launcher3/util/ai;->a(Landroid/os/IBinder;)V

    .line 1891
    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->computeScroll()V

    .line 1892
    iget-object v1, p0, Lcom/android/launcher3/Workspace;->zS:Lcom/android/launcher3/dragndrop/b;

    invoke-virtual {v1, v0}, Lcom/android/launcher3/dragndrop/b;->a(Landroid/os/IBinder;)V

    return-void
.end method

.method public onChildViewAdded(Landroid/view/View;Landroid/view/View;)V
    .locals 2

    .line 630
    instance-of v0, p2, Lcom/android/launcher3/CellLayout;

    if-eqz v0, :cond_0

    .line 633
    move-object v0, p2

    check-cast v0, Lcom/android/launcher3/CellLayout;

    .line 634
    invoke-virtual {v0, p0}, Lcom/android/launcher3/CellLayout;->setOnInterceptTouchListener(Landroid/view/View$OnTouchListener;)V

    const/4 v1, 0x1

    .line 635
    invoke-virtual {v0, v1}, Lcom/android/launcher3/CellLayout;->setClickable(Z)V

    const/4 v1, 0x2

    .line 636
    invoke-virtual {v0, v1}, Lcom/android/launcher3/CellLayout;->setImportantForAccessibility(I)V

    .line 637
    invoke-super {p0, p1, p2}, Lcom/android/launcher3/PagedView;->onChildViewAdded(Landroid/view/View;Landroid/view/View;)V

    return-void

    .line 631
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "A Workspace can only have CellLayout children."

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method protected onDetachedFromWindow()V
    .locals 2

    .line 1896
    invoke-super {p0}, Lcom/android/launcher3/PagedView;->onDetachedFromWindow()V

    .line 1897
    iget-object v0, p0, Lcom/android/launcher3/Workspace;->Le:Lcom/android/launcher3/util/ai;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/android/launcher3/util/ai;->a(Landroid/os/IBinder;)V

    return-void
.end method

.method public onGenericMotionEvent(Landroid/view/MotionEvent;)Z
    .locals 5

    .line 1316
    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->getCurrentPage()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/android/launcher3/Workspace;->ax(I)J

    move-result-wide v0

    const-wide/16 v2, -0x12d

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    iget-object v0, p0, Lcom/android/launcher3/Workspace;->KF:Lcom/android/launcher3/Launcher$a;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/android/launcher3/Workspace;->KF:Lcom/android/launcher3/Launcher$a;

    .line 1318
    invoke-interface {v0}, Lcom/android/launcher3/Launcher$a;->kp()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p1, 0x0

    return p1

    .line 1321
    :cond_0
    invoke-super {p0, p1}, Lcom/android/launcher3/PagedView;->onGenericMotionEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method public onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 2

    .line 1295
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    and-int/lit16 v0, v0, 0xff

    const/4 v1, 0x6

    if-eq v0, v1, :cond_0

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    .line 1297
    :pswitch_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iput v0, p0, Lcom/android/launcher3/Workspace;->Lr:F

    .line 1298
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    iput v0, p0, Lcom/android/launcher3/Workspace;->Ls:F

    .line 1299
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/android/launcher3/Workspace;->Kr:J

    goto :goto_0

    .line 1303
    :cond_0
    :pswitch_1
    iget v0, p0, Lcom/android/launcher3/Workspace;->Gj:I

    if-nez v0, :cond_1

    .line 1304
    iget v0, p0, Lcom/android/launcher3/Workspace;->FN:I

    invoke-virtual {p0, v0}, Lcom/android/launcher3/Workspace;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/android/launcher3/CellLayout;

    if-eqz v0, :cond_1

    .line 1306
    invoke-virtual {p0, p1}, Lcom/android/launcher3/Workspace;->n(Landroid/view/MotionEvent;)V

    .line 1310
    :cond_1
    :goto_0
    invoke-super {p0, p1}, Lcom/android/launcher3/PagedView;->onInterceptTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method protected onLayout(ZIIII)V
    .locals 2

    .line 1906
    iget-boolean v0, p0, Lcom/android/launcher3/Workspace;->Lf:Z

    if-eqz v0, :cond_0

    .line 1907
    iget-object v0, p0, Lcom/android/launcher3/Workspace;->Le:Lcom/android/launcher3/util/ai;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/android/launcher3/util/ai;->aR(Z)V

    .line 1908
    iput-boolean v1, p0, Lcom/android/launcher3/Workspace;->Lf:Z

    .line 1910
    :cond_0
    iget-boolean v0, p0, Lcom/android/launcher3/Workspace;->mFirstLayout:Z

    if-eqz v0, :cond_1

    iget v0, p0, Lcom/android/launcher3/Workspace;->FN:I

    if-ltz v0, :cond_1

    iget v0, p0, Lcom/android/launcher3/Workspace;->FN:I

    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_1

    .line 1911
    iget-boolean v0, p0, Lcom/android/launcher3/Workspace;->LZ:Z

    if-eqz v0, :cond_1

    .line 1912
    iget-object v0, p0, Lcom/android/launcher3/Workspace;->Le:Lcom/android/launcher3/util/ai;

    invoke-virtual {v0}, Lcom/android/launcher3/util/ai;->tm()V

    .line 1913
    iget-object v0, p0, Lcom/android/launcher3/Workspace;->Le:Lcom/android/launcher3/util/ai;

    invoke-virtual {v0}, Lcom/android/launcher3/util/ai;->tt()V

    .line 1916
    :cond_1
    invoke-super/range {p0 .. p5}, Lcom/android/launcher3/PagedView;->onLayout(ZIIII)V

    .line 1917
    invoke-direct {p0}, Lcom/android/launcher3/Workspace;->nh()V

    return-void
.end method

.method protected onResume()V
    .locals 1

    .line 1901
    iget-object v0, p0, Lcom/android/launcher3/Workspace;->Le:Lcom/android/launcher3/util/ai;

    invoke-virtual {v0}, Lcom/android/launcher3/util/ai;->onResume()V

    return-void
.end method

.method protected onScrollChanged(IIII)V
    .locals 0

    .line 1490
    invoke-super {p0, p1, p2, p3, p4}, Lcom/android/launcher3/PagedView;->onScrollChanged(IIII)V

    .line 1493
    iget-boolean p1, p0, Lcom/android/launcher3/Workspace;->KY:Z

    if-nez p1, :cond_1

    .line 1494
    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->getLayoutTransition()Landroid/animation/LayoutTransition;

    move-result-object p1

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->getLayoutTransition()Landroid/animation/LayoutTransition;

    move-result-object p1

    invoke-virtual {p1}, Landroid/animation/LayoutTransition;->isRunning()Z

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
    if-nez p1, :cond_2

    .line 1496
    invoke-direct {p0}, Lcom/android/launcher3/Workspace;->mZ()V

    .line 1499
    :cond_2
    invoke-direct {p0}, Lcom/android/launcher3/Workspace;->nh()V

    .line 1500
    invoke-direct {p0}, Lcom/android/launcher3/Workspace;->nl()V

    .line 1501
    invoke-direct {p0}, Lcom/android/launcher3/Workspace;->no()V

    return-void
.end method

.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 0
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "ClickableViewAccessibility"
        }
    .end annotation

    .line 1259
    invoke-direct {p0, p1}, Lcom/android/launcher3/Workspace;->C(Landroid/view/View;)Z

    move-result p1

    return p1
.end method

.method protected onWindowVisibilityChanged(I)V
    .locals 1

    .line 1281
    iget-object v0, p0, Lcom/android/launcher3/Workspace;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v0, p1}, Lcom/android/launcher3/Launcher;->onWindowVisibilityChanged(I)V

    return-void
.end method

.method public p(Ljava/lang/Object;)Landroid/view/View;
    .locals 1

    .line 3977
    new-instance v0, Lcom/android/launcher3/Workspace$8;

    invoke-direct {v0, p0, p1}, Lcom/android/launcher3/Workspace$8;-><init>(Lcom/android/launcher3/Workspace;Ljava/lang/Object;)V

    invoke-virtual {p0, v0}, Lcom/android/launcher3/Workspace;->a(Lcom/android/launcher3/Workspace$c;)Landroid/view/View;

    move-result-object p1

    return-object p1
.end method

.method public requestChildRectangleOnScreen(Landroid/view/View;Landroid/graphics/Rect;Z)Z
    .locals 0

    .line 4593
    invoke-virtual {p0, p1}, Lcom/android/launcher3/Workspace;->indexOfChild(Landroid/view/View;)I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/android/launcher3/Workspace;->ai(I)I

    move-result p1

    .line 4596
    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->nG()I

    move-result p2

    if-eq p1, p2, :cond_1

    iget p2, p0, Lcom/android/launcher3/Workspace;->FN:I

    if-ne p1, p2, :cond_0

    iget-object p2, p0, Lcom/android/launcher3/Workspace;->FR:Lcom/android/launcher3/ak;

    .line 4597
    invoke-virtual {p2}, Lcom/android/launcher3/ak;->isFinished()Z

    move-result p2

    if-nez p2, :cond_1

    .line 4598
    :cond_0
    invoke-virtual {p0, p1}, Lcom/android/launcher3/Workspace;->ar(I)V

    const/4 p1, 0x1

    return p1

    :cond_1
    const/4 p1, 0x0

    return p1
.end method

.method public s(J)V
    .locals 3

    .line 733
    iget-object v0, p0, Lcom/android/launcher3/Workspace;->Kw:Ljava/util/ArrayList;

    const-wide/16 v1, -0xc9

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->indexOf(Ljava/lang/Object;)I

    move-result v0

    if-gez v0, :cond_0

    .line 735
    iget-object v0, p0, Lcom/android/launcher3/Workspace;->Kw:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    .line 737
    :cond_0
    invoke-virtual {p0, p1, p2, v0}, Lcom/android/launcher3/Workspace;->e(JI)Lcom/android/launcher3/CellLayout;

    return-void
.end method

.method public scrollTo(II)V
    .locals 1

    .line 4509
    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->nF()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->nm()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/android/launcher3/Workspace;->am(I)I

    move-result v0

    if-ge p1, v0, :cond_0

    return-void

    .line 4512
    :cond_0
    invoke-super {p0, p1, p2}, Lcom/android/launcher3/PagedView;->scrollTo(II)V

    return-void
.end method

.method public setCurrentDragOverlappingLayout(Lcom/android/launcher3/CellLayout;)V
    .locals 2

    .line 2995
    iget-object v0, p0, Lcom/android/launcher3/Workspace;->KK:Lcom/android/launcher3/CellLayout;

    if-eqz v0, :cond_0

    .line 2996
    iget-object v0, p0, Lcom/android/launcher3/Workspace;->KK:Lcom/android/launcher3/CellLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/android/launcher3/CellLayout;->setIsDragOverlapping(Z)V

    .line 2998
    :cond_0
    iput-object p1, p0, Lcom/android/launcher3/Workspace;->KK:Lcom/android/launcher3/CellLayout;

    .line 2999
    iget-object p1, p0, Lcom/android/launcher3/Workspace;->KK:Lcom/android/launcher3/CellLayout;

    if-eqz p1, :cond_1

    .line 3000
    iget-object p1, p0, Lcom/android/launcher3/Workspace;->KK:Lcom/android/launcher3/CellLayout;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lcom/android/launcher3/CellLayout;->setIsDragOverlapping(Z)V

    .line 3004
    :cond_1
    iget-object p1, p0, Lcom/android/launcher3/Workspace;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {p1}, Lcom/android/launcher3/Launcher;->jq()Lcom/android/launcher3/dragndrop/DragLayer;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/launcher3/dragndrop/DragLayer;->px()V

    return-void
.end method

.method public setCurrentDropLayout(Lcom/android/launcher3/CellLayout;)V
    .locals 1

    .line 2981
    iget-object v0, p0, Lcom/android/launcher3/Workspace;->KJ:Lcom/android/launcher3/CellLayout;

    if-eqz v0, :cond_0

    .line 2982
    iget-object v0, p0, Lcom/android/launcher3/Workspace;->KJ:Lcom/android/launcher3/CellLayout;

    invoke-virtual {v0}, Lcom/android/launcher3/CellLayout;->hE()V

    .line 2983
    iget-object v0, p0, Lcom/android/launcher3/Workspace;->KJ:Lcom/android/launcher3/CellLayout;

    invoke-virtual {v0}, Lcom/android/launcher3/CellLayout;->hI()V

    .line 2985
    :cond_0
    iput-object p1, p0, Lcom/android/launcher3/Workspace;->KJ:Lcom/android/launcher3/CellLayout;

    .line 2986
    iget-object p1, p0, Lcom/android/launcher3/Workspace;->KJ:Lcom/android/launcher3/CellLayout;

    if-eqz p1, :cond_1

    .line 2987
    iget-object p1, p0, Lcom/android/launcher3/Workspace;->KJ:Lcom/android/launcher3/CellLayout;

    invoke-virtual {p1}, Lcom/android/launcher3/CellLayout;->hH()V

    :cond_1
    const/4 p1, 0x1

    .line 2989
    invoke-direct {p0, p1}, Lcom/android/launcher3/Workspace;->ay(Z)V

    .line 2990
    invoke-direct {p0}, Lcom/android/launcher3/Workspace;->nz()V

    const/4 p1, -0x1

    .line 2991
    invoke-virtual {p0, p1, p1}, Lcom/android/launcher3/Workspace;->v(II)V

    return-void
.end method

.method setCustomContentVisibility(I)V
    .locals 3

    .line 2303
    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->ni()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2304
    iget-object v0, p0, Lcom/android/launcher3/Workspace;->Kv:Lcom/android/launcher3/util/n;

    const-wide/16 v1, -0x12d

    invoke-virtual {v0, v1, v2}, Lcom/android/launcher3/util/n;->get(J)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/launcher3/CellLayout;

    invoke-virtual {v0, p1}, Lcom/android/launcher3/CellLayout;->setVisibility(I)V

    .line 2306
    :cond_0
    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->getServicePage()Lcom/android/launcher3/CellLayout;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 2308
    invoke-virtual {v0, p1}, Lcom/android/launcher3/CellLayout;->setVisibility(I)V

    :cond_1
    return-void
.end method

.method setDragMode(I)V
    .locals 2

    .line 3020
    iget v0, p0, Lcom/android/launcher3/Workspace;->LF:I

    if-eq p1, v0, :cond_4

    if-nez p1, :cond_0

    .line 3022
    invoke-direct {p0}, Lcom/android/launcher3/Workspace;->nA()V

    const/4 v0, 0x0

    .line 3025
    invoke-direct {p0, v0}, Lcom/android/launcher3/Workspace;->ay(Z)V

    .line 3026
    invoke-direct {p0}, Lcom/android/launcher3/Workspace;->nz()V

    goto :goto_0

    :cond_0
    const/4 v0, 0x2

    const/4 v1, 0x1

    if-ne p1, v0, :cond_1

    .line 3028
    invoke-direct {p0, v1}, Lcom/android/launcher3/Workspace;->ay(Z)V

    .line 3029
    invoke-direct {p0}, Lcom/android/launcher3/Workspace;->nz()V

    goto :goto_0

    :cond_1
    if-ne p1, v1, :cond_2

    .line 3031
    invoke-direct {p0}, Lcom/android/launcher3/Workspace;->nA()V

    .line 3032
    invoke-direct {p0, v1}, Lcom/android/launcher3/Workspace;->ay(Z)V

    goto :goto_0

    :cond_2
    const/4 v0, 0x3

    if-ne p1, v0, :cond_3

    .line 3034
    invoke-direct {p0}, Lcom/android/launcher3/Workspace;->nA()V

    .line 3035
    invoke-direct {p0}, Lcom/android/launcher3/Workspace;->nz()V

    .line 3037
    :cond_3
    :goto_0
    iput p1, p0, Lcom/android/launcher3/Workspace;->LF:I

    :cond_4
    return-void
.end method

.method public setFinalTransitionTransform(Lcom/android/launcher3/CellLayout;)V
    .locals 0

    .line 3697
    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->mV()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 3698
    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->getScaleX()F

    move-result p1

    iput p1, p0, Lcom/android/launcher3/Workspace;->LK:F

    .line 3699
    iget-object p1, p0, Lcom/android/launcher3/Workspace;->LX:Lcom/android/launcher3/bi;

    invoke-virtual {p1}, Lcom/android/launcher3/bi;->nJ()F

    move-result p1

    invoke-virtual {p0, p1}, Lcom/android/launcher3/Workspace;->setScaleX(F)V

    .line 3700
    iget-object p1, p0, Lcom/android/launcher3/Workspace;->LX:Lcom/android/launcher3/bi;

    invoke-virtual {p1}, Lcom/android/launcher3/bi;->nJ()F

    move-result p1

    invoke-virtual {p0, p1}, Lcom/android/launcher3/Workspace;->setScaleY(F)V

    :cond_0
    return-void
.end method

.method public setHotseatTranslationAndAlpha(Lcom/android/launcher3/Workspace$Direction;FF)V
    .locals 3

    .line 1640
    invoke-static {p1}, Lcom/android/launcher3/Workspace$Direction;->access$100(Lcom/android/launcher3/Workspace$Direction;)Landroid/util/Property;

    move-result-object v0

    .line 1642
    sget-object v1, Lcom/android/launcher3/Workspace$Direction;->Y:Lcom/android/launcher3/Workspace$Direction;

    if-ne p1, v1, :cond_0

    iget-object v1, p0, Lcom/android/launcher3/Workspace;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v1}, Lcom/android/launcher3/Launcher;->gT()Lcom/android/launcher3/k;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/launcher3/k;->ih()Z

    move-result v1

    if-nez v1, :cond_1

    .line 1643
    :cond_0
    iget-object v1, p0, Lcom/android/launcher3/Workspace;->Gr:Lcom/android/launcher3/pageindicators/PageIndicator;

    invoke-static {p2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/util/Property;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 1645
    :cond_1
    iget-object v1, p0, Lcom/android/launcher3/Workspace;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v1}, Lcom/android/launcher3/Launcher;->ju()Lcom/android/launcher3/Hotseat;

    move-result-object v1

    invoke-static {p2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p2

    invoke-virtual {v0, v1, p2}, Landroid/util/Property;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 1646
    invoke-virtual {p1}, Lcom/android/launcher3/Workspace$Direction;->ordinal()I

    move-result p1

    invoke-direct {p0, p3, p1}, Lcom/android/launcher3/Workspace;->f(FI)V

    return-void
.end method

.method public setInsets(Landroid/graphics/Rect;)V
    .locals 2

    .line 415
    iget-object v0, p0, Lcom/android/launcher3/Workspace;->wg:Landroid/graphics/Rect;

    invoke-virtual {v0, p1}, Landroid/graphics/Rect;->set(Landroid/graphics/Rect;)V

    const-wide/16 v0, -0x12d

    .line 417
    invoke-virtual {p0, v0, v1}, Lcom/android/launcher3/Workspace;->u(J)Lcom/android/launcher3/CellLayout;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 419
    invoke-virtual {p1}, Lcom/android/launcher3/CellLayout;->getShortcutsAndWidgets()Lcom/android/launcher3/ShortcutAndWidgetContainer;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/android/launcher3/ShortcutAndWidgetContainer;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    .line 420
    instance-of v0, p1, Lcom/android/launcher3/w;

    if-eqz v0, :cond_0

    .line 421
    check-cast p1, Lcom/android/launcher3/w;

    iget-object v0, p0, Lcom/android/launcher3/Workspace;->wg:Landroid/graphics/Rect;

    invoke-interface {p1, v0}, Lcom/android/launcher3/w;->setInsets(Landroid/graphics/Rect;)V

    :cond_0
    return-void
.end method

.method public setLauncherOverlay(Lcom/android/launcher3/Launcher$b;)V
    .locals 0

    .line 1460
    iput-object p1, p0, Lcom/android/launcher3/Workspace;->LP:Lcom/android/launcher3/Launcher$b;

    const/4 p1, 0x0

    .line 1462
    iput-boolean p1, p0, Lcom/android/launcher3/Workspace;->LR:Z

    const/4 p1, 0x0

    .line 1463
    invoke-virtual {p0, p1}, Lcom/android/launcher3/Workspace;->E(F)V

    return-void
.end method

.method public setWorkspaceYTranslationAndAlpha(FF)V
    .locals 1

    .line 1601
    sget-object v0, Lcom/android/launcher3/Workspace$Direction;->Y:Lcom/android/launcher3/Workspace$Direction;

    invoke-virtual {p0, v0, p1, p2}, Lcom/android/launcher3/Workspace;->a(Lcom/android/launcher3/Workspace$Direction;FF)V

    return-void
.end method

.method protected setup(Lcom/android/launcher3/dragndrop/b;)V
    .locals 2

    .line 3741
    new-instance v0, Lcom/android/launcher3/dragndrop/i;

    iget-object v1, p0, Lcom/android/launcher3/Workspace;->pD:Lcom/android/launcher3/Launcher;

    invoke-direct {v0, v1}, Lcom/android/launcher3/dragndrop/i;-><init>(Lcom/android/launcher3/Launcher;)V

    iput-object v0, p0, Lcom/android/launcher3/Workspace;->KQ:Lcom/android/launcher3/dragndrop/i;

    .line 3742
    iput-object p1, p0, Lcom/android/launcher3/Workspace;->zS:Lcom/android/launcher3/dragndrop/b;

    const/4 p1, 0x0

    .line 3746
    invoke-virtual {p0, p1}, Lcom/android/launcher3/Workspace;->av(Z)V

    return-void
.end method

.method public t(J)V
    .locals 1

    .line 741
    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->getChildCount()I

    move-result v0

    invoke-virtual {p0, p1, p2, v0}, Lcom/android/launcher3/Workspace;->e(JI)Lcom/android/launcher3/CellLayout;

    return-void
.end method

.method public u(J)Lcom/android/launcher3/CellLayout;
    .locals 1

    .line 1058
    iget-object v0, p0, Lcom/android/launcher3/Workspace;->Kv:Lcom/android/launcher3/util/n;

    invoke-virtual {v0, p1, p2}, Lcom/android/launcher3/util/n;->get(J)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/launcher3/CellLayout;

    return-object p1
.end method

.method public u(Landroid/view/View;)V
    .locals 1

    .line 593
    invoke-super {p0, p1}, Lcom/android/launcher3/PagedView;->u(Landroid/view/View;)V

    .line 594
    sget-boolean p1, Lcom/android/launcher3/bf;->Jv:Z

    if-nez p1, :cond_0

    return-void

    .line 597
    :cond_0
    iget-object p1, p0, Lcom/android/launcher3/Workspace;->Gr:Lcom/android/launcher3/pageindicators/PageIndicator;

    new-instance v0, Lcom/android/launcher3/accessibility/e;

    invoke-direct {v0}, Lcom/android/launcher3/accessibility/e;-><init>()V

    invoke-virtual {p1, v0}, Lcom/android/launcher3/pageindicators/PageIndicator;->setAccessibilityDelegate(Landroid/view/View$AccessibilityDelegate;)V

    return-void
.end method

.method public v(J)I
    .locals 1

    .line 1070
    iget-object v0, p0, Lcom/android/launcher3/Workspace;->Kv:Lcom/android/launcher3/util/n;

    invoke-virtual {v0, p1, p2}, Lcom/android/launcher3/util/n;->get(J)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/View;

    invoke-virtual {p0, p1}, Lcom/android/launcher3/Workspace;->indexOfChild(Landroid/view/View;)I

    move-result p1

    return p1
.end method

.method v(II)V
    .locals 1

    .line 3012
    iget v0, p0, Lcom/android/launcher3/Workspace;->KD:I

    if-ne p1, v0, :cond_0

    iget v0, p0, Lcom/android/launcher3/Workspace;->KE:I

    if-eq p2, v0, :cond_1

    .line 3013
    :cond_0
    iput p1, p0, Lcom/android/launcher3/Workspace;->KD:I

    .line 3014
    iput p2, p0, Lcom/android/launcher3/Workspace;->KE:I

    const/4 p1, 0x0

    .line 3015
    invoke-virtual {p0, p1}, Lcom/android/launcher3/Workspace;->setDragMode(I)V

    :cond_1
    return-void
.end method

.method public w(J)V
    .locals 1

    const/4 v0, 0x0

    .line 1765
    invoke-virtual {p0, p1, p2, v0}, Lcom/android/launcher3/Workspace;->a(JLjava/lang/Runnable;)V

    return-void
.end method

.method public w(II)Z
    .locals 3

    .line 3077
    iget-object v0, p0, Lcom/android/launcher3/Workspace;->KN:[I

    const/4 v1, 0x0

    aput p1, v0, v1

    .line 3078
    iget-object p1, p0, Lcom/android/launcher3/Workspace;->KN:[I

    const/4 v0, 0x1

    aput p2, p1, v0

    .line 3079
    iget-object p1, p0, Lcom/android/launcher3/Workspace;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {p1}, Lcom/android/launcher3/Launcher;->jq()Lcom/android/launcher3/dragndrop/DragLayer;

    move-result-object p1

    iget-object p2, p0, Lcom/android/launcher3/Workspace;->KN:[I

    invoke-virtual {p1, p0, p2, v0}, Lcom/android/launcher3/dragndrop/DragLayer;->a(Landroid/view/View;[IZ)F

    .line 3080
    iget-object p1, p0, Lcom/android/launcher3/Workspace;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {p1}, Lcom/android/launcher3/Launcher;->ju()Lcom/android/launcher3/Hotseat;

    move-result-object p1

    .line 3081
    iget-object p2, p0, Lcom/android/launcher3/Workspace;->KN:[I

    aget p2, p2, v1

    invoke-virtual {p1}, Landroid/view/View;->getLeft()I

    move-result v2

    if-lt p2, v2, :cond_0

    iget-object p2, p0, Lcom/android/launcher3/Workspace;->KN:[I

    aget p2, p2, v1

    .line 3082
    invoke-virtual {p1}, Landroid/view/View;->getRight()I

    move-result v2

    if-gt p2, v2, :cond_0

    iget-object p2, p0, Lcom/android/launcher3/Workspace;->KN:[I

    aget p2, p2, v0

    .line 3083
    invoke-virtual {p1}, Landroid/view/View;->getTop()I

    move-result v2

    if-lt p2, v2, :cond_0

    iget-object p2, p0, Lcom/android/launcher3/Workspace;->KN:[I

    aget p2, p2, v0

    .line 3084
    invoke-virtual {p1}, Landroid/view/View;->getBottom()I

    move-result p1

    if-gt p2, p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public x(J)Landroid/view/View;
    .locals 1

    .line 3967
    new-instance v0, Lcom/android/launcher3/Workspace$7;

    invoke-direct {v0, p0, p1, p2}, Lcom/android/launcher3/Workspace$7;-><init>(Lcom/android/launcher3/Workspace;J)V

    invoke-virtual {p0, v0}, Lcom/android/launcher3/Workspace;->a(Lcom/android/launcher3/Workspace$c;)Landroid/view/View;

    move-result-object p1

    return-object p1
.end method

.method public y(J)V
    .locals 4

    const-string v0, "Launcher.Workspace"

    .line 4565
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "stripTargetEmptyScreen screenId="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bjm;->d(Ljava/lang/String;Ljava/lang/String;)V

    const-wide/16 v0, 0x3e8

    cmp-long v2, p1, v0

    if-eqz v2, :cond_4

    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-ltz v2, :cond_4

    .line 4568
    invoke-virtual {p0, p1, p2}, Lcom/android/launcher3/Workspace;->u(J)Lcom/android/launcher3/CellLayout;

    move-result-object v0

    if-eqz v0, :cond_4

    .line 4569
    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/android/launcher3/bf;->ak(Landroid/content/Context;)J

    move-result-wide v0

    cmp-long v2, p1, v0

    if-nez v2, :cond_0

    goto :goto_1

    .line 4572
    :cond_0
    invoke-virtual {p0, p1, p2}, Lcom/android/launcher3/Workspace;->u(J)Lcom/android/launcher3/CellLayout;

    move-result-object v0

    .line 4573
    invoke-virtual {v0}, Lcom/android/launcher3/CellLayout;->getShortcutsAndWidgets()Lcom/android/launcher3/ShortcutAndWidgetContainer;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/launcher3/ShortcutAndWidgetContainer;->getChildCount()I

    move-result v1

    if-lez v1, :cond_1

    return-void

    .line 4576
    :cond_1
    invoke-virtual {p0, p1, p2}, Lcom/android/launcher3/Workspace;->v(J)I

    move-result v1

    .line 4577
    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->getNextPage()I

    move-result v2

    .line 4578
    iget-object v3, p0, Lcom/android/launcher3/Workspace;->Kv:Lcom/android/launcher3/util/n;

    invoke-virtual {v3, p1, p2}, Lcom/android/launcher3/util/n;->remove(J)V

    .line 4579
    iget-object v3, p0, Lcom/android/launcher3/Workspace;->Kw:Ljava/util/ArrayList;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {v3, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 4580
    invoke-virtual {p0, v0}, Lcom/android/launcher3/Workspace;->removeView(Landroid/view/View;)V

    if-ge v1, v2, :cond_2

    add-int/lit8 v2, v2, -0x1

    goto :goto_0

    :cond_2
    if-ne v1, v2, :cond_3

    .line 4583
    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->getChildCount()I

    move-result p1

    if-lt v1, p1, :cond_3

    if-lez v1, :cond_3

    add-int/lit8 v2, v2, -0x1

    .line 4586
    :cond_3
    :goto_0
    invoke-virtual {p0, v2}, Lcom/android/launcher3/Workspace;->ar(I)V

    .line 4587
    iget-object p1, p0, Lcom/android/launcher3/Workspace;->pD:Lcom/android/launcher3/Launcher;

    iget-object p2, p0, Lcom/android/launcher3/Workspace;->Kw:Ljava/util/ArrayList;

    invoke-static {p1, p2}, Lcom/android/launcher3/LauncherModel;->a(Landroid/content/Context;Ljava/util/ArrayList;)V

    return-void

    :cond_4
    :goto_1
    return-void
.end method
