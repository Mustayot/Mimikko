.class public Lcom/android/launcher3/CellLayout;
.super Landroid/view/ViewGroup;
.source "CellLayout.java"

# interfaces
.implements Lcom/android/launcher3/BubbleTextView$a;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/launcher3/CellLayout$a;,
        Lcom/android/launcher3/CellLayout$LayoutParams;,
        Lcom/android/launcher3/CellLayout$c;,
        Lcom/android/launcher3/CellLayout$d;,
        Lcom/android/launcher3/CellLayout$e;,
        Lcom/android/launcher3/CellLayout$b;
    }
.end annotation


# static fields
.field private static final LOGD:Z = false

.field private static final TAG:Ljava/lang/String; = "CellLayout"

.field private static final sA:[I

.field private static final sB:[I

.field public static final sU:I = 0x0

.field public static final sV:I = 0x1

.field public static final sW:I = 0x2

.field public static final sX:I = 0x3

.field public static final sh:I = 0x2

.field public static final si:I = 0x1

.field public static final tb:I = 0x0

.field public static final tc:I = 0x1

.field public static final td:I = 0x2

.field public static final te:I = 0x3

.field public static final tf:I = 0x4

.field private static final tg:Z = false

.field private static final th:Z = false

.field private static final ti:F = 0.12f

.field private static final tj:I = 0x96

.field private static final to:I = -0x64

.field private static final tp:Landroid/graphics/Paint;


# instance fields
.field protected final mBackground:Landroid/graphics/drawable/Drawable;

.field private mDragging:Z

.field final mTempLocation:[I

.field private final mTempRect:Landroid/graphics/Rect;

.field protected final pD:Lcom/android/launcher3/Launcher;

.field private final pM:[I

.field private final ry:Lcom/android/launcher3/bd;

.field private sC:I

.field private sD:I

.field private sE:I

.field private sF:I

.field private sG:I

.field private sH:Z

.field final sI:[Landroid/graphics/Rect;

.field final sJ:[F

.field private final sK:[Lcom/android/launcher3/x;

.field private sL:I

.field private final sM:Landroid/graphics/Paint;

.field private final sN:Lcom/android/launcher3/ClickShadowView;

.field final sO:Landroid/util/ArrayMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/ArrayMap<",
            "Lcom/android/launcher3/CellLayout$LayoutParams;",
            "Landroid/animation/Animator;",
            ">;"
        }
    .end annotation
.end field

.field final sP:Landroid/util/ArrayMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/ArrayMap<",
            "Landroid/view/View;",
            "Lcom/android/launcher3/CellLayout$d;",
            ">;"
        }
    .end annotation
.end field

.field private sQ:Z

.field private final sR:[I

.field private final sS:Landroid/animation/TimeInterpolator;

.field private final sT:Lcom/android/launcher3/ShortcutAndWidgetContainer;

.field private final sY:I

.field private sZ:Ljava/lang/String;

.field sj:I
    .annotation runtime Landroid/view/ViewDebug$ExportedProperty;
        category = "launcher"
    .end annotation
.end field

.field sk:I
    .annotation runtime Landroid/view/ViewDebug$ExportedProperty;
        category = "launcher"
    .end annotation
.end field

.field private sl:I

.field private sm:I

.field private sn:I
    .annotation runtime Landroid/view/ViewDebug$ExportedProperty;
        category = "launcher"
    .end annotation
.end field

.field private so:I
    .annotation runtime Landroid/view/ViewDebug$ExportedProperty;
        category = "launcher"
    .end annotation
.end field

.field private sp:Z

.field private sq:Z

.field private sr:Z

.field private ss:Z

.field final st:[I

.field private su:Lcom/android/launcher3/util/h;

.field private sv:Lcom/android/launcher3/util/h;

.field private sw:Landroid/view/View$OnTouchListener;

.field private final sx:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/android/launcher3/folder/f;",
            ">;"
        }
    .end annotation
.end field

.field final sy:Lcom/android/launcher3/folder/f;

.field protected sz:F

.field private final ta:F

.field final tk:F

.field private final tl:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field private final tm:Landroid/graphics/Rect;

.field final tn:[I

.field private tq:Lcom/android/launcher3/accessibility/b;

.field private tt:Z

.field private tu:Landroid/widget/RelativeLayout;

.field private final tv:Ljava/util/Stack;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Stack<",
            "Landroid/graphics/Rect;",
            ">;"
        }
    .end annotation
.end field

.field private tw:F


# direct methods
.method static constructor <clinit>()V
    .locals 3

    const/4 v0, 0x1

    .line 116
    new-array v0, v0, [I

    const/4 v1, 0x0

    const v2, 0x10100a2

    aput v2, v0, v1

    sput-object v0, Lcom/android/launcher3/CellLayout;->sA:[I

    .line 117
    new-array v0, v1, [I

    sput-object v0, Lcom/android/launcher3/CellLayout;->sB:[I

    .line 194
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    sput-object v0, Lcom/android/launcher3/CellLayout;->tp:Landroid/graphics/Paint;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 206
    invoke-direct {p0, p1, v0}, Lcom/android/launcher3/CellLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const/4 v0, 0x0

    .line 210
    invoke-direct {p0, p1, p2, v0}, Lcom/android/launcher3/CellLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 10

    .line 214
    invoke-direct {p0, p1, p2, p3}, Landroid/view/ViewGroup;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 v0, 0x0

    .line 95
    iput-boolean v0, p0, Lcom/android/launcher3/CellLayout;->sp:Z

    const/4 v1, 0x1

    .line 96
    iput-boolean v1, p0, Lcom/android/launcher3/CellLayout;->sq:Z

    .line 97
    iput-boolean v1, p0, Lcom/android/launcher3/CellLayout;->sr:Z

    .line 98
    iput-boolean v1, p0, Lcom/android/launcher3/CellLayout;->ss:Z

    const/4 v2, 0x2

    .line 102
    new-array v3, v2, [I

    iput-object v3, p0, Lcom/android/launcher3/CellLayout;->st:[I

    .line 103
    new-array v3, v2, [I

    iput-object v3, p0, Lcom/android/launcher3/CellLayout;->mTempLocation:[I

    .line 111
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    iput-object v3, p0, Lcom/android/launcher3/CellLayout;->sx:Ljava/util/ArrayList;

    .line 112
    new-instance v3, Lcom/android/launcher3/folder/f;

    invoke-direct {v3}, Lcom/android/launcher3/folder/f;-><init>()V

    iput-object v3, p0, Lcom/android/launcher3/CellLayout;->sy:Lcom/android/launcher3/folder/f;

    const/4 v3, -0x1

    .line 121
    iput v3, p0, Lcom/android/launcher3/CellLayout;->sC:I

    .line 122
    iput v3, p0, Lcom/android/launcher3/CellLayout;->sD:I

    .line 123
    iput v3, p0, Lcom/android/launcher3/CellLayout;->sE:I

    .line 124
    iput v3, p0, Lcom/android/launcher3/CellLayout;->sF:I

    .line 125
    iput v3, p0, Lcom/android/launcher3/CellLayout;->sG:I

    .line 128
    iput-boolean v0, p0, Lcom/android/launcher3/CellLayout;->sH:Z

    const/4 v4, 0x4

    .line 132
    new-array v4, v4, [Landroid/graphics/Rect;

    iput-object v4, p0, Lcom/android/launcher3/CellLayout;->sI:[Landroid/graphics/Rect;

    .line 133
    iget-object v4, p0, Lcom/android/launcher3/CellLayout;->sI:[Landroid/graphics/Rect;

    array-length v4, v4

    new-array v4, v4, [F

    iput-object v4, p0, Lcom/android/launcher3/CellLayout;->sJ:[F

    .line 134
    iget-object v4, p0, Lcom/android/launcher3/CellLayout;->sI:[Landroid/graphics/Rect;

    array-length v4, v4

    new-array v4, v4, [Lcom/android/launcher3/x;

    iput-object v4, p0, Lcom/android/launcher3/CellLayout;->sK:[Lcom/android/launcher3/x;

    .line 138
    iput v0, p0, Lcom/android/launcher3/CellLayout;->sL:I

    .line 139
    new-instance v4, Landroid/graphics/Paint;

    invoke-direct {v4}, Landroid/graphics/Paint;-><init>()V

    iput-object v4, p0, Lcom/android/launcher3/CellLayout;->sM:Landroid/graphics/Paint;

    .line 143
    new-instance v4, Landroid/util/ArrayMap;

    invoke-direct {v4}, Landroid/util/ArrayMap;-><init>()V

    iput-object v4, p0, Lcom/android/launcher3/CellLayout;->sO:Landroid/util/ArrayMap;

    .line 144
    new-instance v4, Landroid/util/ArrayMap;

    invoke-direct {v4}, Landroid/util/ArrayMap;-><init>()V

    iput-object v4, p0, Lcom/android/launcher3/CellLayout;->sP:Landroid/util/ArrayMap;

    .line 146
    iput-boolean v0, p0, Lcom/android/launcher3/CellLayout;->sQ:Z

    .line 149
    new-array v4, v2, [I

    iput-object v4, p0, Lcom/android/launcher3/CellLayout;->sR:[I

    .line 151
    iput-boolean v0, p0, Lcom/android/launcher3/CellLayout;->mDragging:Z

    const/high16 v4, 0x3f800000    # 1.0f

    .line 172
    iput v4, p0, Lcom/android/launcher3/CellLayout;->ta:F

    .line 186
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    iput-object v4, p0, Lcom/android/launcher3/CellLayout;->tl:Ljava/util/ArrayList;

    .line 187
    new-instance v4, Landroid/graphics/Rect;

    invoke-direct {v4}, Landroid/graphics/Rect;-><init>()V

    iput-object v4, p0, Lcom/android/launcher3/CellLayout;->tm:Landroid/graphics/Rect;

    .line 188
    new-array v4, v2, [I

    iput-object v4, p0, Lcom/android/launcher3/CellLayout;->pM:[I

    .line 189
    new-array v2, v2, [I

    iput-object v2, p0, Lcom/android/launcher3/CellLayout;->tn:[I

    .line 192
    new-instance v2, Landroid/graphics/Rect;

    invoke-direct {v2}, Landroid/graphics/Rect;-><init>()V

    iput-object v2, p0, Lcom/android/launcher3/CellLayout;->mTempRect:Landroid/graphics/Rect;

    .line 198
    iput-boolean v0, p0, Lcom/android/launcher3/CellLayout;->tt:Z

    .line 1252
    new-instance v2, Ljava/util/Stack;

    invoke-direct {v2}, Ljava/util/Stack;-><init>()V

    iput-object v2, p0, Lcom/android/launcher3/CellLayout;->tv:Ljava/util/Stack;

    const/4 v2, 0x0

    .line 2987
    iput v2, p0, Lcom/android/launcher3/CellLayout;->tw:F

    .line 215
    sget-object v4, Lcom/android/launcher3/ba$s;->CellLayout:[I

    invoke-virtual {p1, p2, v4, p3, v0}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    move-result-object p2

    .line 216
    sget p3, Lcom/android/launcher3/ba$s;->CellLayout_containerType:I

    invoke-virtual {p2, p3, v0}, Landroid/content/res/TypedArray;->getInteger(II)I

    move-result p3

    iput p3, p0, Lcom/android/launcher3/CellLayout;->sY:I

    .line 217
    invoke-virtual {p2}, Landroid/content/res/TypedArray;->recycle()V

    .line 221
    invoke-virtual {p0, v0}, Lcom/android/launcher3/CellLayout;->setWillNotDraw(Z)V

    .line 222
    invoke-virtual {p0, v0}, Lcom/android/launcher3/CellLayout;->setClipToPadding(Z)V

    .line 223
    invoke-static {p1}, Lcom/android/launcher3/Launcher;->S(Landroid/content/Context;)Lcom/android/launcher3/Launcher;

    move-result-object p2

    iput-object p2, p0, Lcom/android/launcher3/CellLayout;->pD:Lcom/android/launcher3/Launcher;

    .line 225
    iget-object p2, p0, Lcom/android/launcher3/CellLayout;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {p2}, Lcom/android/launcher3/Launcher;->gT()Lcom/android/launcher3/k;

    move-result-object p2

    .line 227
    iput v3, p0, Lcom/android/launcher3/CellLayout;->sk:I

    iput v3, p0, Lcom/android/launcher3/CellLayout;->sj:I

    .line 228
    iput v3, p0, Lcom/android/launcher3/CellLayout;->sm:I

    iput v3, p0, Lcom/android/launcher3/CellLayout;->sl:I

    .line 230
    iget-object p3, p2, Lcom/android/launcher3/k;->uT:Lcom/android/launcher3/y;

    iget p3, p3, Lcom/android/launcher3/y;->numColumns:I

    iput p3, p0, Lcom/android/launcher3/CellLayout;->sn:I

    .line 231
    iget-object p3, p2, Lcom/android/launcher3/k;->uT:Lcom/android/launcher3/y;

    iget p3, p3, Lcom/android/launcher3/y;->numRows:I

    iput p3, p0, Lcom/android/launcher3/CellLayout;->so:I

    .line 232
    new-instance p3, Lcom/android/launcher3/util/h;

    iget v4, p0, Lcom/android/launcher3/CellLayout;->sn:I

    iget v5, p0, Lcom/android/launcher3/CellLayout;->so:I

    invoke-direct {p3, v4, v5}, Lcom/android/launcher3/util/h;-><init>(II)V

    iput-object p3, p0, Lcom/android/launcher3/CellLayout;->su:Lcom/android/launcher3/util/h;

    .line 233
    new-instance p3, Lcom/android/launcher3/util/h;

    iget v4, p0, Lcom/android/launcher3/CellLayout;->sn:I

    iget v5, p0, Lcom/android/launcher3/CellLayout;->so:I

    invoke-direct {p3, v4, v5}, Lcom/android/launcher3/util/h;-><init>(II)V

    iput-object p3, p0, Lcom/android/launcher3/CellLayout;->sv:Lcom/android/launcher3/util/h;

    .line 235
    iget-object p3, p0, Lcom/android/launcher3/CellLayout;->tn:[I

    const/16 v4, -0x64

    aput v4, p3, v0

    .line 236
    iget-object p3, p0, Lcom/android/launcher3/CellLayout;->tn:[I

    aput v4, p3, v1

    .line 238
    iget-object p3, p0, Lcom/android/launcher3/CellLayout;->sy:Lcom/android/launcher3/folder/f;

    iput v3, p3, Lcom/android/launcher3/folder/f;->aaM:I

    .line 239
    iget-object p3, p0, Lcom/android/launcher3/CellLayout;->sy:Lcom/android/launcher3/folder/f;

    iput v3, p3, Lcom/android/launcher3/folder/f;->aaN:I

    .line 241
    invoke-virtual {p0, v0}, Lcom/android/launcher3/CellLayout;->setAlwaysDrawnWithCacheEnabled(Z)V

    .line 242
    invoke-virtual {p0}, Lcom/android/launcher3/CellLayout;->getResources()Landroid/content/res/Resources;

    move-result-object p3

    .line 244
    sget v4, Lcom/android/launcher3/ba$h;->bg_celllayout:I

    invoke-virtual {p3, v4}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    iput-object v4, p0, Lcom/android/launcher3/CellLayout;->mBackground:Landroid/graphics/drawable/Drawable;

    .line 245
    iget-object v4, p0, Lcom/android/launcher3/CellLayout;->mBackground:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v4, p0}, Landroid/graphics/drawable/Drawable;->setCallback(Landroid/graphics/drawable/Drawable$Callback;)V

    .line 246
    iget-object v4, p0, Lcom/android/launcher3/CellLayout;->mBackground:Landroid/graphics/drawable/Drawable;

    iget v5, p0, Lcom/android/launcher3/CellLayout;->sz:F

    const/high16 v6, 0x437f0000    # 255.0f

    mul-float v5, v5, v6

    float-to-int v5, v5

    invoke-virtual {v4, v5}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V

    .line 248
    iget p2, p2, Lcom/android/launcher3/k;->vy:I

    int-to-float p2, p2

    const v4, 0x3df5c28f    # 0.12f

    mul-float p2, p2, v4

    iput p2, p0, Lcom/android/launcher3/CellLayout;->tk:F

    .line 251
    new-instance p2, Landroid/view/animation/DecelerateInterpolator;

    const/high16 v4, 0x40200000    # 2.5f

    invoke-direct {p2, v4}, Landroid/view/animation/DecelerateInterpolator;-><init>(F)V

    iput-object p2, p0, Lcom/android/launcher3/CellLayout;->sS:Landroid/animation/TimeInterpolator;

    .line 252
    iget-object p2, p0, Lcom/android/launcher3/CellLayout;->sR:[I

    iget-object v4, p0, Lcom/android/launcher3/CellLayout;->sR:[I

    aput v3, v4, v1

    aput v3, p2, v0

    const/4 p2, 0x0

    .line 253
    :goto_0
    iget-object v1, p0, Lcom/android/launcher3/CellLayout;->sI:[Landroid/graphics/Rect;

    array-length v1, v1

    if-ge p2, v1, :cond_0

    .line 254
    iget-object v1, p0, Lcom/android/launcher3/CellLayout;->sI:[Landroid/graphics/Rect;

    new-instance v4, Landroid/graphics/Rect;

    invoke-direct {v4, v3, v3, v3, v3}, Landroid/graphics/Rect;-><init>(IIII)V

    aput-object v4, v1, p2

    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    .line 256
    :cond_0
    iget-object p2, p0, Lcom/android/launcher3/CellLayout;->sM:Landroid/graphics/Paint;

    sget v1, Lcom/android/launcher3/ba$d;->workspaceTextColor:I

    invoke-static {p1, v1}, Lcom/android/launcher3/util/ac;->h(Landroid/content/Context;I)I

    move-result v1

    invoke-virtual {p2, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 262
    sget p2, Lcom/android/launcher3/ba$k;->config_dragOutlineFadeTime:I

    invoke-virtual {p3, p2}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p2

    .line 264
    sget v1, Lcom/android/launcher3/ba$k;->config_dragOutlineMaxAlpha:I

    invoke-virtual {p3, v1}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p3

    int-to-float p3, p3

    .line 266
    iget-object v1, p0, Lcom/android/launcher3/CellLayout;->sJ:[F

    invoke-static {v1, v2}, Ljava/util/Arrays;->fill([FF)V

    .line 268
    :goto_1
    iget-object v1, p0, Lcom/android/launcher3/CellLayout;->sK:[Lcom/android/launcher3/x;

    array-length v1, v1

    if-ge v0, v1, :cond_1

    .line 269
    new-instance v1, Lcom/android/launcher3/x;

    int-to-long v6, p2

    const/4 v8, 0x0

    move-object v4, v1

    move-object v5, p0

    move v9, p3

    invoke-direct/range {v4 .. v9}, Lcom/android/launcher3/x;-><init>(Landroid/view/View;JFF)V

    .line 271
    invoke-virtual {v1}, Lcom/android/launcher3/x;->iO()Landroid/animation/ValueAnimator;

    move-result-object v2

    iget-object v4, p0, Lcom/android/launcher3/CellLayout;->sS:Landroid/animation/TimeInterpolator;

    invoke-virtual {v2, v4}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 273
    invoke-virtual {v1}, Lcom/android/launcher3/x;->iO()Landroid/animation/ValueAnimator;

    move-result-object v2

    new-instance v4, Lcom/android/launcher3/CellLayout$1;

    invoke-direct {v4, p0, v1, v0}, Lcom/android/launcher3/CellLayout$1;-><init>(Lcom/android/launcher3/CellLayout;Lcom/android/launcher3/x;I)V

    invoke-virtual {v2, v4}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 295
    invoke-virtual {v1}, Lcom/android/launcher3/x;->iO()Landroid/animation/ValueAnimator;

    move-result-object v2

    new-instance v4, Lcom/android/launcher3/CellLayout$2;

    invoke-direct {v4, p0, v1}, Lcom/android/launcher3/CellLayout$2;-><init>(Lcom/android/launcher3/CellLayout;Lcom/android/launcher3/x;)V

    invoke-virtual {v2, v4}, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 303
    iget-object v2, p0, Lcom/android/launcher3/CellLayout;->sK:[Lcom/android/launcher3/x;

    aput-object v1, v2, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 306
    :cond_1
    new-instance p2, Lcom/android/launcher3/ShortcutAndWidgetContainer;

    invoke-direct {p0}, Lcom/android/launcher3/CellLayout;->getContainerTypeForShortcuts()I

    move-result p3

    invoke-direct {p2, p1, p3}, Lcom/android/launcher3/ShortcutAndWidgetContainer;-><init>(Landroid/content/Context;I)V

    iput-object p2, p0, Lcom/android/launcher3/CellLayout;->sT:Lcom/android/launcher3/ShortcutAndWidgetContainer;

    .line 307
    iget-object p2, p0, Lcom/android/launcher3/CellLayout;->sT:Lcom/android/launcher3/ShortcutAndWidgetContainer;

    iget p3, p0, Lcom/android/launcher3/CellLayout;->sj:I

    iget v0, p0, Lcom/android/launcher3/CellLayout;->sk:I

    iget v1, p0, Lcom/android/launcher3/CellLayout;->sn:I

    iget v2, p0, Lcom/android/launcher3/CellLayout;->so:I

    invoke-virtual {p2, p3, v0, v1, v2}, Lcom/android/launcher3/ShortcutAndWidgetContainer;->setCellDimensions(IIII)V

    .line 309
    new-instance p2, Lcom/android/launcher3/bd;

    new-instance p3, Lcom/android/launcher3/bc;

    invoke-direct {p3, p0}, Lcom/android/launcher3/bc;-><init>(Landroid/view/View;)V

    invoke-direct {p2, p3, p0}, Lcom/android/launcher3/bd;-><init>(Lcom/android/launcher3/bd$a;Landroid/view/View;)V

    iput-object p2, p0, Lcom/android/launcher3/CellLayout;->ry:Lcom/android/launcher3/bd;

    .line 311
    new-instance p2, Lcom/android/launcher3/ClickShadowView;

    invoke-direct {p2, p1}, Lcom/android/launcher3/ClickShadowView;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lcom/android/launcher3/CellLayout;->sN:Lcom/android/launcher3/ClickShadowView;

    .line 314
    invoke-virtual {p0}, Lcom/android/launcher3/CellLayout;->hw()Z

    move-result p2

    if-eqz p2, :cond_2

    .line 315
    new-instance p2, Landroid/widget/RelativeLayout;

    invoke-direct {p2, p1}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lcom/android/launcher3/CellLayout;->tu:Landroid/widget/RelativeLayout;

    .line 316
    iget-object p1, p0, Lcom/android/launcher3/CellLayout;->tu:Landroid/widget/RelativeLayout;

    new-instance p2, Landroid/view/ViewGroup$LayoutParams;

    invoke-direct {p2, v3, v3}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {p0, p1, p2}, Lcom/android/launcher3/CellLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 320
    :cond_2
    iget-object p1, p0, Lcom/android/launcher3/CellLayout;->sN:Lcom/android/launcher3/ClickShadowView;

    invoke-virtual {p0, p1}, Lcom/android/launcher3/CellLayout;->addView(Landroid/view/View;)V

    .line 321
    iget-object p1, p0, Lcom/android/launcher3/CellLayout;->sT:Lcom/android/launcher3/ShortcutAndWidgetContainer;

    invoke-virtual {p0, p1}, Lcom/android/launcher3/CellLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method static synthetic a(Lcom/android/launcher3/CellLayout;)I
    .locals 0

    .line 75
    iget p0, p0, Lcom/android/launcher3/CellLayout;->so:I

    return p0
.end method

.method private a(IIIIIILandroid/view/View;Lcom/android/launcher3/CellLayout$c;)Lcom/android/launcher3/CellLayout$c;
    .locals 12

    move-object/from16 v0, p8

    const/4 v1, 0x2

    .line 2312
    new-array v11, v1, [I

    .line 2313
    new-array v1, v1, [I

    move-object v2, p0

    move v3, p1

    move v4, p2

    move v5, p3

    move/from16 v6, p4

    move/from16 v7, p5

    move/from16 v8, p6

    move-object v9, v11

    move-object v10, v1

    .line 2314
    invoke-virtual/range {v2 .. v10}, Lcom/android/launcher3/CellLayout;->a(IIIIII[I[I)[I

    const/4 v2, 0x0

    .line 2316
    aget v3, v11, v2

    if-ltz v3, :cond_0

    const/4 v3, 0x1

    aget v4, v11, v3

    if-ltz v4, :cond_0

    move-object v4, p0

    .line 2317
    invoke-direct {p0, v0, v2}, Lcom/android/launcher3/CellLayout;->a(Lcom/android/launcher3/CellLayout$c;Z)V

    .line 2318
    aget v5, v11, v2

    iput v5, v0, Lcom/android/launcher3/CellLayout$c;->tN:I

    .line 2319
    aget v5, v11, v3

    iput v5, v0, Lcom/android/launcher3/CellLayout$c;->tO:I

    .line 2320
    aget v2, v1, v2

    iput v2, v0, Lcom/android/launcher3/CellLayout$c;->spanX:I

    .line 2321
    aget v1, v1, v3

    iput v1, v0, Lcom/android/launcher3/CellLayout$c;->spanY:I

    .line 2322
    iput-boolean v3, v0, Lcom/android/launcher3/CellLayout$c;->tM:Z

    goto :goto_0

    :cond_0
    move-object v4, p0

    .line 2324
    iput-boolean v2, v0, Lcom/android/launcher3/CellLayout$c;->tM:Z

    :goto_0
    return-object v0
.end method

.method private a(IIIIII[ILandroid/view/View;ZLcom/android/launcher3/CellLayout$c;)Lcom/android/launcher3/CellLayout$c;
    .locals 16

    move-object/from16 v11, p0

    move/from16 v8, p4

    move/from16 v9, p5

    move/from16 v10, p6

    move-object/from16 v12, p10

    const/4 v13, 0x0

    .line 1992
    invoke-direct {v11, v12, v13}, Lcom/android/launcher3/CellLayout;->a(Lcom/android/launcher3/CellLayout$c;Z)V

    .line 1995
    iget-object v0, v11, Lcom/android/launcher3/CellLayout;->su:Lcom/android/launcher3/util/h;

    iget-object v1, v11, Lcom/android/launcher3/CellLayout;->sv:Lcom/android/launcher3/util/h;

    invoke-virtual {v0, v1}, Lcom/android/launcher3/util/h;->a(Lcom/android/launcher3/util/h;)V

    const/4 v0, 0x2

    .line 1999
    new-array v5, v0, [I

    move-object/from16 v0, p0

    move/from16 v1, p1

    move/from16 v2, p2

    move/from16 v3, p5

    move/from16 v4, p6

    .line 2000
    invoke-virtual/range {v0 .. v5}, Lcom/android/launcher3/CellLayout;->b(IIII[I)[I

    move-result-object v14

    .line 2005
    aget v1, v14, v13

    const/4 v15, 0x1

    aget v2, v14, v15

    move-object/from16 v5, p7

    move-object/from16 v6, p8

    move-object/from16 v7, p10

    invoke-direct/range {v0 .. v7}, Lcom/android/launcher3/CellLayout;->a(IIII[ILandroid/view/View;Lcom/android/launcher3/CellLayout$c;)Z

    move-result v0

    if-nez v0, :cond_3

    move/from16 v3, p3

    if-le v9, v3, :cond_1

    if-eq v8, v10, :cond_0

    if-eqz p9, :cond_1

    :cond_0
    add-int/lit8 v5, v9, -0x1

    const/4 v9, 0x0

    move-object/from16 v0, p0

    move/from16 v1, p1

    move/from16 v2, p2

    move/from16 v3, p3

    move/from16 v4, p4

    move/from16 v6, p6

    move-object/from16 v7, p7

    move-object/from16 v8, p8

    move-object/from16 v10, p10

    .line 2012
    invoke-direct/range {v0 .. v10}, Lcom/android/launcher3/CellLayout;->a(IIIIII[ILandroid/view/View;ZLcom/android/launcher3/CellLayout$c;)Lcom/android/launcher3/CellLayout$c;

    move-result-object v0

    return-object v0

    :cond_1
    if-le v10, v8, :cond_2

    add-int/lit8 v6, v10, -0x1

    const/4 v10, 0x1

    move-object/from16 v0, p0

    move/from16 v1, p1

    move/from16 v2, p2

    move/from16 v3, p3

    move/from16 v4, p4

    move/from16 v5, p5

    move-object/from16 v7, p7

    move-object/from16 v8, p8

    move v9, v10

    move-object/from16 v10, p10

    .line 2015
    invoke-direct/range {v0 .. v10}, Lcom/android/launcher3/CellLayout;->a(IIIIII[ILandroid/view/View;ZLcom/android/launcher3/CellLayout$c;)Lcom/android/launcher3/CellLayout$c;

    move-result-object v0

    return-object v0

    .line 2018
    :cond_2
    iput-boolean v13, v12, Lcom/android/launcher3/CellLayout$c;->tM:Z

    goto :goto_0

    .line 2020
    :cond_3
    iput-boolean v15, v12, Lcom/android/launcher3/CellLayout$c;->tM:Z

    .line 2021
    aget v0, v14, v13

    iput v0, v12, Lcom/android/launcher3/CellLayout$c;->tN:I

    .line 2022
    aget v0, v14, v15

    iput v0, v12, Lcom/android/launcher3/CellLayout$c;->tO:I

    .line 2023
    iput v9, v12, Lcom/android/launcher3/CellLayout$c;->spanX:I

    .line 2024
    iput v10, v12, Lcom/android/launcher3/CellLayout$c;->spanY:I

    :goto_0
    return-object v12
.end method

.method private a(Landroid/util/SparseArray;)Lcom/android/launcher3/util/ParcelableSparseArray;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/util/SparseArray<",
            "Landroid/os/Parcelable;",
            ">;)",
            "Lcom/android/launcher3/util/ParcelableSparseArray;"
        }
    .end annotation

    .line 509
    sget v0, Lcom/android/launcher3/ba$j;->cell_layout_jail_id:I

    invoke-virtual {p1, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/os/Parcelable;

    .line 510
    instance-of v0, p1, Lcom/android/launcher3/util/ParcelableSparseArray;

    if-eqz v0, :cond_0

    check-cast p1, Lcom/android/launcher3/util/ParcelableSparseArray;

    goto :goto_0

    :cond_0
    new-instance p1, Lcom/android/launcher3/util/ParcelableSparseArray;

    invoke-direct {p1}, Lcom/android/launcher3/util/ParcelableSparseArray;-><init>()V

    :goto_0
    return-object p1
.end method

.method private a(IIIILandroid/view/View;Landroid/graphics/Rect;Ljava/util/ArrayList;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(IIII",
            "Landroid/view/View;",
            "Landroid/graphics/Rect;",
            "Ljava/util/ArrayList<",
            "Landroid/view/View;",
            ">;)V"
        }
    .end annotation

    if-eqz p6, :cond_0

    add-int v0, p1, p3

    add-int v1, p2, p4

    .line 2379
    invoke-virtual {p6, p1, p2, v0, v1}, Landroid/graphics/Rect;->set(IIII)V

    .line 2381
    :cond_0
    invoke-virtual {p7}, Ljava/util/ArrayList;->clear()V

    .line 2382
    new-instance p7, Landroid/graphics/Rect;

    add-int/2addr p3, p1

    add-int/2addr p4, p2

    invoke-direct {p7, p1, p2, p3, p4}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 2383
    new-instance p1, Landroid/graphics/Rect;

    invoke-direct {p1}, Landroid/graphics/Rect;-><init>()V

    .line 2384
    iget-object p2, p0, Lcom/android/launcher3/CellLayout;->sT:Lcom/android/launcher3/ShortcutAndWidgetContainer;

    invoke-virtual {p2}, Lcom/android/launcher3/ShortcutAndWidgetContainer;->getChildCount()I

    move-result p2

    const/4 p3, 0x0

    :goto_0
    if-ge p3, p2, :cond_3

    .line 2386
    iget-object p4, p0, Lcom/android/launcher3/CellLayout;->sT:Lcom/android/launcher3/ShortcutAndWidgetContainer;

    invoke-virtual {p4, p3}, Lcom/android/launcher3/ShortcutAndWidgetContainer;->getChildAt(I)Landroid/view/View;

    move-result-object p4

    if-ne p4, p5, :cond_1

    goto :goto_1

    .line 2388
    :cond_1
    invoke-virtual {p4}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Lcom/android/launcher3/CellLayout$LayoutParams;

    .line 2389
    iget v1, v0, Lcom/android/launcher3/CellLayout$LayoutParams;->tN:I

    iget v2, v0, Lcom/android/launcher3/CellLayout$LayoutParams;->tO:I

    iget v3, v0, Lcom/android/launcher3/CellLayout$LayoutParams;->tN:I

    iget v4, v0, Lcom/android/launcher3/CellLayout$LayoutParams;->tS:I

    add-int/2addr v3, v4

    iget v4, v0, Lcom/android/launcher3/CellLayout$LayoutParams;->tO:I

    iget v0, v0, Lcom/android/launcher3/CellLayout$LayoutParams;->tT:I

    add-int/2addr v4, v0

    invoke-virtual {p1, v1, v2, v3, v4}, Landroid/graphics/Rect;->set(IIII)V

    .line 2390
    invoke-static {p7, p1}, Landroid/graphics/Rect;->intersects(Landroid/graphics/Rect;Landroid/graphics/Rect;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 2391
    iget-object v0, p0, Lcom/android/launcher3/CellLayout;->tl:Ljava/util/ArrayList;

    invoke-virtual {v0, p4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    if-eqz p6, :cond_2

    .line 2393
    invoke-virtual {p6, p1}, Landroid/graphics/Rect;->union(Landroid/graphics/Rect;)V

    :cond_2
    :goto_1
    add-int/lit8 p3, p3, 0x1

    goto :goto_0

    :cond_3
    return-void
.end method

.method private a(IIIILandroid/view/View;[I)V
    .locals 16

    move-object/from16 v8, p0

    move/from16 v9, p3

    move/from16 v10, p4

    move-object/from16 v11, p6

    const/4 v0, 0x2

    .line 2339
    new-array v6, v0, [I

    move-object/from16 v0, p0

    move/from16 v1, p1

    move/from16 v2, p2

    move/from16 v3, p3

    move/from16 v4, p4

    move-object v5, v6

    .line 2341
    invoke-virtual/range {v0 .. v5}, Lcom/android/launcher3/CellLayout;->b(IIII[I)[I

    .line 2342
    new-instance v7, Landroid/graphics/Rect;

    invoke-direct {v7}, Landroid/graphics/Rect;-><init>()V

    const/4 v12, 0x0

    .line 2343
    aget v1, v6, v12

    const/4 v13, 0x1

    aget v2, v6, v13

    move-object v5, v7

    invoke-virtual/range {v0 .. v5}, Lcom/android/launcher3/CellLayout;->a(IIIILandroid/graphics/Rect;)V

    .line 2344
    invoke-virtual {v7}, Landroid/graphics/Rect;->centerX()I

    move-result v0

    sub-int v0, p1, v0

    invoke-virtual {v7}, Landroid/graphics/Rect;->centerY()I

    move-result v1

    sub-int v1, p2, v1

    invoke-virtual {v7, v0, v1}, Landroid/graphics/Rect;->offset(II)V

    .line 2346
    new-instance v7, Landroid/graphics/Rect;

    invoke-direct {v7}, Landroid/graphics/Rect;-><init>()V

    .line 2347
    aget v1, v6, v12

    aget v2, v6, v13

    iget-object v6, v8, Lcom/android/launcher3/CellLayout;->tl:Ljava/util/ArrayList;

    move-object/from16 v0, p0

    move-object/from16 v5, p5

    move-object v14, v6

    move-object v6, v7

    move-object v15, v7

    move-object v7, v14

    invoke-direct/range {v0 .. v7}, Lcom/android/launcher3/CellLayout;->a(IIIILandroid/view/View;Landroid/graphics/Rect;Ljava/util/ArrayList;)V

    .line 2350
    invoke-virtual {v15}, Landroid/graphics/Rect;->width()I

    move-result v6

    .line 2351
    invoke-virtual {v15}, Landroid/graphics/Rect;->height()I

    move-result v7

    move-object v5, v15

    .line 2353
    iget v1, v5, Landroid/graphics/Rect;->left:I

    iget v2, v5, Landroid/graphics/Rect;->top:I

    invoke-virtual {v5}, Landroid/graphics/Rect;->width()I

    move-result v3

    .line 2354
    invoke-virtual {v5}, Landroid/graphics/Rect;->height()I

    move-result v4

    move-object v14, v5

    .line 2353
    invoke-virtual/range {v0 .. v5}, Lcom/android/launcher3/CellLayout;->a(IIIILandroid/graphics/Rect;)V

    .line 2356
    invoke-virtual {v14}, Landroid/graphics/Rect;->centerX()I

    move-result v0

    sub-int v0, v0, p1

    div-int/2addr v0, v9

    .line 2357
    invoke-virtual {v14}, Landroid/graphics/Rect;->centerY()I

    move-result v1

    sub-int v1, v1, p2

    div-int/2addr v1, v10

    .line 2359
    iget v2, v8, Lcom/android/launcher3/CellLayout;->sn:I

    if-eq v6, v2, :cond_0

    iget v2, v8, Lcom/android/launcher3/CellLayout;->sn:I

    if-ne v9, v2, :cond_1

    :cond_0
    const/4 v0, 0x0

    .line 2362
    :cond_1
    iget v2, v8, Lcom/android/launcher3/CellLayout;->so:I

    if-eq v7, v2, :cond_2

    iget v2, v8, Lcom/android/launcher3/CellLayout;->so:I

    if-ne v10, v2, :cond_3

    :cond_2
    const/4 v1, 0x0

    :cond_3
    if-nez v0, :cond_4

    if-nez v1, :cond_4

    .line 2368
    aput v13, v11, v12

    .line 2369
    aput v12, v11, v13

    goto :goto_0

    :cond_4
    int-to-float v0, v0

    int-to-float v1, v1

    .line 2371
    invoke-direct {v8, v0, v1, v11}, Lcom/android/launcher3/CellLayout;->b(FF[I)V

    :goto_0
    return-void
.end method

.method private a(Lcom/android/launcher3/CellLayout$c;Landroid/view/View;)V
    .locals 6

    .line 2045
    iget-object v0, p0, Lcom/android/launcher3/CellLayout;->sv:Lcom/android/launcher3/util/h;

    invoke-virtual {v0}, Lcom/android/launcher3/util/h;->clear()V

    .line 2047
    iget-object v0, p0, Lcom/android/launcher3/CellLayout;->sT:Lcom/android/launcher3/ShortcutAndWidgetContainer;

    invoke-virtual {v0}, Lcom/android/launcher3/ShortcutAndWidgetContainer;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    const/4 v2, 0x1

    if-ge v1, v0, :cond_2

    .line 2049
    iget-object v3, p0, Lcom/android/launcher3/CellLayout;->sT:Lcom/android/launcher3/ShortcutAndWidgetContainer;

    invoke-virtual {v3, v1}, Lcom/android/launcher3/ShortcutAndWidgetContainer;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    if-ne v3, p2, :cond_0

    goto :goto_1

    .line 2051
    :cond_0
    invoke-virtual {v3}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v4

    check-cast v4, Lcom/android/launcher3/CellLayout$LayoutParams;

    .line 2052
    iget-object v5, p1, Lcom/android/launcher3/CellLayout$c;->tI:Landroid/util/ArrayMap;

    invoke-virtual {v5, v3}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/launcher3/util/a;

    if-eqz v3, :cond_1

    .line 2054
    iget v5, v3, Lcom/android/launcher3/util/a;->tN:I

    iput v5, v4, Lcom/android/launcher3/CellLayout$LayoutParams;->tP:I

    .line 2055
    iget v5, v3, Lcom/android/launcher3/util/a;->tO:I

    iput v5, v4, Lcom/android/launcher3/CellLayout$LayoutParams;->tQ:I

    .line 2056
    iget v5, v3, Lcom/android/launcher3/util/a;->spanX:I

    iput v5, v4, Lcom/android/launcher3/CellLayout$LayoutParams;->tS:I

    .line 2057
    iget v5, v3, Lcom/android/launcher3/util/a;->spanY:I

    iput v5, v4, Lcom/android/launcher3/CellLayout$LayoutParams;->tT:I

    .line 2058
    iget-object v4, p0, Lcom/android/launcher3/CellLayout;->sv:Lcom/android/launcher3/util/h;

    invoke-virtual {v4, v3, v2}, Lcom/android/launcher3/util/h;->a(Lcom/android/launcher3/util/a;Z)V

    :cond_1
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 2061
    :cond_2
    iget-object p2, p0, Lcom/android/launcher3/CellLayout;->sv:Lcom/android/launcher3/util/h;

    invoke-virtual {p2, p1, v2}, Lcom/android/launcher3/util/h;->a(Lcom/android/launcher3/util/a;Z)V

    return-void
.end method

.method private a(Lcom/android/launcher3/CellLayout$c;Landroid/view/View;II)V
    .locals 17

    move-object/from16 v10, p0

    move-object/from16 v11, p1

    .line 2090
    iget-object v0, v10, Lcom/android/launcher3/CellLayout;->sT:Lcom/android/launcher3/ShortcutAndWidgetContainer;

    invoke-virtual {v0}, Lcom/android/launcher3/ShortcutAndWidgetContainer;->getChildCount()I

    move-result v12

    const/4 v13, 0x0

    const/4 v14, 0x0

    :goto_0
    if-ge v14, v12, :cond_3

    .line 2092
    iget-object v0, v10, Lcom/android/launcher3/CellLayout;->sT:Lcom/android/launcher3/ShortcutAndWidgetContainer;

    invoke-virtual {v0, v14}, Lcom/android/launcher3/ShortcutAndWidgetContainer;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v15, p2

    if-ne v2, v15, :cond_0

    goto :goto_2

    .line 2094
    :cond_0
    iget-object v0, v11, Lcom/android/launcher3/CellLayout$c;->tI:Landroid/util/ArrayMap;

    invoke-virtual {v0, v2}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/launcher3/util/a;

    if-nez p4, :cond_1

    .line 2095
    iget-object v1, v11, Lcom/android/launcher3/CellLayout$c;->tL:Ljava/util/ArrayList;

    if-eqz v1, :cond_1

    iget-object v1, v11, Lcom/android/launcher3/CellLayout$c;->tL:Ljava/util/ArrayList;

    .line 2096
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    const/4 v1, 0x1

    goto :goto_1

    :cond_1
    const/4 v1, 0x0

    .line 2098
    :goto_1
    invoke-virtual {v2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    check-cast v3, Lcom/android/launcher3/CellLayout$LayoutParams;

    if-eqz v0, :cond_2

    if-nez v1, :cond_2

    .line 2100
    new-instance v16, Lcom/android/launcher3/CellLayout$d;

    iget v4, v3, Lcom/android/launcher3/CellLayout$LayoutParams;->tN:I

    iget v5, v3, Lcom/android/launcher3/CellLayout$LayoutParams;->tO:I

    iget v6, v0, Lcom/android/launcher3/util/a;->tN:I

    iget v7, v0, Lcom/android/launcher3/util/a;->tO:I

    iget v8, v0, Lcom/android/launcher3/util/a;->spanX:I

    iget v9, v0, Lcom/android/launcher3/util/a;->spanY:I

    move-object/from16 v0, v16

    move-object/from16 v1, p0

    move/from16 v3, p4

    invoke-direct/range {v0 .. v9}, Lcom/android/launcher3/CellLayout$d;-><init>(Lcom/android/launcher3/CellLayout;Landroid/view/View;IIIIIII)V

    .line 2102
    invoke-virtual/range {v16 .. v16}, Lcom/android/launcher3/CellLayout$d;->hK()V

    :cond_2
    :goto_2
    add-int/lit8 v14, v14, 0x1

    goto :goto_0

    :cond_3
    return-void
.end method

.method private a(Lcom/android/launcher3/CellLayout$c;Landroid/view/View;Z)V
    .locals 16

    move-object/from16 v8, p0

    move-object/from16 v9, p1

    .line 2067
    iget-object v10, v8, Lcom/android/launcher3/CellLayout;->sv:Lcom/android/launcher3/util/h;

    .line 2068
    invoke-virtual {v10}, Lcom/android/launcher3/util/h;->clear()V

    .line 2070
    iget-object v0, v8, Lcom/android/launcher3/CellLayout;->sT:Lcom/android/launcher3/ShortcutAndWidgetContainer;

    invoke-virtual {v0}, Lcom/android/launcher3/ShortcutAndWidgetContainer;->getChildCount()I

    move-result v11

    const/4 v0, 0x0

    const/4 v12, 0x0

    :goto_0
    const/4 v13, 0x1

    if-ge v12, v11, :cond_2

    .line 2072
    iget-object v0, v8, Lcom/android/launcher3/CellLayout;->sT:Lcom/android/launcher3/ShortcutAndWidgetContainer;

    invoke-virtual {v0, v12}, Lcom/android/launcher3/ShortcutAndWidgetContainer;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    move-object/from16 v14, p2

    if-ne v1, v14, :cond_0

    goto :goto_1

    .line 2074
    :cond_0
    iget-object v0, v9, Lcom/android/launcher3/CellLayout$c;->tI:Landroid/util/ArrayMap;

    invoke-virtual {v0, v1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v15, v0

    check-cast v15, Lcom/android/launcher3/util/a;

    if-eqz v15, :cond_1

    .line 2076
    iget v2, v15, Lcom/android/launcher3/util/a;->tN:I

    iget v3, v15, Lcom/android/launcher3/util/a;->tO:I

    const/16 v4, 0x96

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object/from16 v0, p0

    invoke-virtual/range {v0 .. v7}, Lcom/android/launcher3/CellLayout;->a(Landroid/view/View;IIIIZZ)Z

    .line 2078
    invoke-virtual {v10, v15, v13}, Lcom/android/launcher3/util/h;->a(Lcom/android/launcher3/util/a;Z)V

    :cond_1
    :goto_1
    add-int/lit8 v12, v12, 0x1

    goto :goto_0

    :cond_2
    if-eqz p3, :cond_3

    .line 2082
    invoke-virtual {v10, v9, v13}, Lcom/android/launcher3/util/h;->a(Lcom/android/launcher3/util/a;Z)V

    :cond_3
    return-void
.end method

.method private a(Lcom/android/launcher3/CellLayout$c;Z)V
    .locals 8

    .line 2030
    iget-object v0, p0, Lcom/android/launcher3/CellLayout;->sT:Lcom/android/launcher3/ShortcutAndWidgetContainer;

    invoke-virtual {v0}, Lcom/android/launcher3/ShortcutAndWidgetContainer;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    .line 2032
    iget-object v2, p0, Lcom/android/launcher3/CellLayout;->sT:Lcom/android/launcher3/ShortcutAndWidgetContainer;

    invoke-virtual {v2, v1}, Lcom/android/launcher3/ShortcutAndWidgetContainer;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 2033
    invoke-virtual {v2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    check-cast v3, Lcom/android/launcher3/CellLayout$LayoutParams;

    if-eqz p2, :cond_0

    .line 2036
    new-instance v4, Lcom/android/launcher3/util/a;

    iget v5, v3, Lcom/android/launcher3/CellLayout$LayoutParams;->tP:I

    iget v6, v3, Lcom/android/launcher3/CellLayout$LayoutParams;->tQ:I

    iget v7, v3, Lcom/android/launcher3/CellLayout$LayoutParams;->tS:I

    iget v3, v3, Lcom/android/launcher3/CellLayout$LayoutParams;->tT:I

    invoke-direct {v4, v5, v6, v7, v3}, Lcom/android/launcher3/util/a;-><init>(IIII)V

    goto :goto_1

    .line 2038
    :cond_0
    new-instance v4, Lcom/android/launcher3/util/a;

    iget v5, v3, Lcom/android/launcher3/CellLayout$LayoutParams;->tN:I

    iget v6, v3, Lcom/android/launcher3/CellLayout$LayoutParams;->tO:I

    iget v7, v3, Lcom/android/launcher3/CellLayout$LayoutParams;->tS:I

    iget v3, v3, Lcom/android/launcher3/CellLayout$LayoutParams;->tT:I

    invoke-direct {v4, v5, v6, v7, v3}, Lcom/android/launcher3/util/a;-><init>(IIII)V

    .line 2040
    :goto_1
    invoke-virtual {p1, v2, v4}, Lcom/android/launcher3/CellLayout$c;->a(Landroid/view/View;Lcom/android/launcher3/util/a;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method private a(Ljava/util/Stack;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Stack<",
            "Landroid/graphics/Rect;",
            ">;)V"
        }
    .end annotation

    .line 1262
    :goto_0
    invoke-virtual {p1}, Ljava/util/Stack;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 1263
    iget-object v0, p0, Lcom/android/launcher3/CellLayout;->tv:Ljava/util/Stack;

    invoke-virtual {p1}, Ljava/util/Stack;->pop()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/Stack;->push(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_0
    return-void
.end method

.method private a(IIII[ILandroid/view/View;Lcom/android/launcher3/CellLayout$c;)Z
    .locals 7

    const/4 v0, 0x0

    if-ltz p1, :cond_a

    if-gez p2, :cond_0

    goto/16 :goto_1

    .line 1920
    :cond_0
    iget-object v1, p0, Lcom/android/launcher3/CellLayout;->tl:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    .line 1921
    iget-object v1, p0, Lcom/android/launcher3/CellLayout;->tm:Landroid/graphics/Rect;

    add-int/2addr p3, p1

    add-int/2addr p4, p2

    invoke-virtual {v1, p1, p2, p3, p4}, Landroid/graphics/Rect;->set(IIII)V

    if-eqz p6, :cond_1

    .line 1925
    iget-object v1, p7, Lcom/android/launcher3/CellLayout$c;->tI:Landroid/util/ArrayMap;

    invoke-virtual {v1, p6}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/launcher3/util/a;

    if-eqz v1, :cond_1

    .line 1927
    iput p1, v1, Lcom/android/launcher3/util/a;->tN:I

    .line 1928
    iput p2, v1, Lcom/android/launcher3/util/a;->tO:I

    .line 1931
    :cond_1
    new-instance v1, Landroid/graphics/Rect;

    invoke-direct {v1, p1, p2, p3, p4}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 1932
    new-instance p1, Landroid/graphics/Rect;

    invoke-direct {p1}, Landroid/graphics/Rect;-><init>()V

    .line 1933
    iget-object p2, p7, Lcom/android/launcher3/CellLayout$c;->tI:Landroid/util/ArrayMap;

    invoke-virtual {p2}, Landroid/util/ArrayMap;->keySet()Ljava/util/Set;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_2
    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_5

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Landroid/view/View;

    if-ne p3, p6, :cond_3

    goto :goto_0

    .line 1935
    :cond_3
    iget-object p4, p7, Lcom/android/launcher3/CellLayout$c;->tI:Landroid/util/ArrayMap;

    invoke-virtual {p4, p3}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Lcom/android/launcher3/util/a;

    .line 1936
    invoke-virtual {p3}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    check-cast v2, Lcom/android/launcher3/CellLayout$LayoutParams;

    .line 1937
    iget v3, p4, Lcom/android/launcher3/util/a;->tN:I

    iget v4, p4, Lcom/android/launcher3/util/a;->tO:I

    iget v5, p4, Lcom/android/launcher3/util/a;->tN:I

    iget v6, p4, Lcom/android/launcher3/util/a;->spanX:I

    add-int/2addr v5, v6

    iget v6, p4, Lcom/android/launcher3/util/a;->tO:I

    iget p4, p4, Lcom/android/launcher3/util/a;->spanY:I

    add-int/2addr v6, p4

    invoke-virtual {p1, v3, v4, v5, v6}, Landroid/graphics/Rect;->set(IIII)V

    .line 1938
    invoke-static {v1, p1}, Landroid/graphics/Rect;->intersects(Landroid/graphics/Rect;Landroid/graphics/Rect;)Z

    move-result p4

    if-eqz p4, :cond_2

    .line 1939
    iget-boolean p4, v2, Lcom/android/launcher3/CellLayout$LayoutParams;->tW:Z

    if-nez p4, :cond_4

    return v0

    .line 1942
    :cond_4
    iget-object p4, p0, Lcom/android/launcher3/CellLayout;->tl:Ljava/util/ArrayList;

    invoke-virtual {p4, p3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 1946
    :cond_5
    new-instance p1, Ljava/util/ArrayList;

    iget-object p2, p0, Lcom/android/launcher3/CellLayout;->tl:Ljava/util/ArrayList;

    invoke-direct {p1, p2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iput-object p1, p7, Lcom/android/launcher3/CellLayout$c;->tL:Ljava/util/ArrayList;

    .line 1951
    iget-object v2, p0, Lcom/android/launcher3/CellLayout;->tl:Ljava/util/ArrayList;

    iget-object v3, p0, Lcom/android/launcher3/CellLayout;->tm:Landroid/graphics/Rect;

    move-object v1, p0

    move-object v4, p5

    move-object v5, p6

    move-object v6, p7

    invoke-direct/range {v1 .. v6}, Lcom/android/launcher3/CellLayout;->c(Ljava/util/ArrayList;Landroid/graphics/Rect;[ILandroid/view/View;Lcom/android/launcher3/CellLayout$c;)Z

    move-result p1

    const/4 p2, 0x1

    if-eqz p1, :cond_6

    return p2

    .line 1957
    :cond_6
    iget-object v2, p0, Lcom/android/launcher3/CellLayout;->tl:Ljava/util/ArrayList;

    iget-object v3, p0, Lcom/android/launcher3/CellLayout;->tm:Landroid/graphics/Rect;

    move-object v1, p0

    move-object v4, p5

    move-object v5, p6

    move-object v6, p7

    invoke-direct/range {v1 .. v6}, Lcom/android/launcher3/CellLayout;->b(Ljava/util/ArrayList;Landroid/graphics/Rect;[ILandroid/view/View;Lcom/android/launcher3/CellLayout$c;)Z

    move-result p1

    if-eqz p1, :cond_7

    return p2

    .line 1963
    :cond_7
    iget-object p1, p0, Lcom/android/launcher3/CellLayout;->tl:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_8
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_9

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Landroid/view/View;

    .line 1964
    iget-object p4, p0, Lcom/android/launcher3/CellLayout;->tm:Landroid/graphics/Rect;

    invoke-direct {p0, p3, p4, p5, p7}, Lcom/android/launcher3/CellLayout;->a(Landroid/view/View;Landroid/graphics/Rect;[ILcom/android/launcher3/CellLayout$c;)Z

    move-result p3

    if-nez p3, :cond_8

    return v0

    :cond_9
    return p2

    :cond_a
    :goto_1
    return v0
.end method

.method private a(Landroid/view/View;Landroid/graphics/Rect;[ILcom/android/launcher3/CellLayout$c;)Z
    .locals 11

    .line 1470
    iget-object p4, p4, Lcom/android/launcher3/CellLayout$c;->tI:Landroid/util/ArrayMap;

    invoke-virtual {p4, p1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/launcher3/util/a;

    .line 1472
    iget-object p4, p0, Lcom/android/launcher3/CellLayout;->sv:Lcom/android/launcher3/util/h;

    const/4 v0, 0x0

    invoke-virtual {p4, p1, v0}, Lcom/android/launcher3/util/h;->a(Lcom/android/launcher3/util/a;Z)V

    .line 1473
    iget-object p4, p0, Lcom/android/launcher3/CellLayout;->sv:Lcom/android/launcher3/util/h;

    const/4 v1, 0x1

    invoke-virtual {p4, p2, v1}, Lcom/android/launcher3/util/h;->a(Landroid/graphics/Rect;Z)V

    .line 1475
    iget v3, p1, Lcom/android/launcher3/util/a;->tN:I

    iget v4, p1, Lcom/android/launcher3/util/a;->tO:I

    iget v5, p1, Lcom/android/launcher3/util/a;->spanX:I

    iget v6, p1, Lcom/android/launcher3/util/a;->spanY:I

    iget-object p2, p0, Lcom/android/launcher3/CellLayout;->sv:Lcom/android/launcher3/util/h;

    iget-object v8, p2, Lcom/android/launcher3/util/h;->amu:[[Z

    const/4 p2, 0x0

    move-object v9, p2

    check-cast v9, [[Z

    iget-object v10, p0, Lcom/android/launcher3/CellLayout;->mTempLocation:[I

    move-object v2, p0

    move-object v7, p3

    invoke-direct/range {v2 .. v10}, Lcom/android/launcher3/CellLayout;->a(IIII[I[[Z[[Z[I)[I

    .line 1478
    iget-object p2, p0, Lcom/android/launcher3/CellLayout;->mTempLocation:[I

    aget p2, p2, v0

    if-ltz p2, :cond_0

    iget-object p2, p0, Lcom/android/launcher3/CellLayout;->mTempLocation:[I

    aget p2, p2, v1

    if-ltz p2, :cond_0

    .line 1479
    iget-object p2, p0, Lcom/android/launcher3/CellLayout;->mTempLocation:[I

    aget p2, p2, v0

    iput p2, p1, Lcom/android/launcher3/util/a;->tN:I

    .line 1480
    iget-object p2, p0, Lcom/android/launcher3/CellLayout;->mTempLocation:[I

    aget p2, p2, v1

    iput p2, p1, Lcom/android/launcher3/util/a;->tO:I

    const/4 v0, 0x1

    .line 1483
    :cond_0
    iget-object p2, p0, Lcom/android/launcher3/CellLayout;->sv:Lcom/android/launcher3/util/h;

    invoke-virtual {p2, p1, v1}, Lcom/android/launcher3/util/h;->a(Lcom/android/launcher3/util/a;Z)V

    return v0
.end method

.method private a(Ljava/util/ArrayList;Landroid/graphics/Rect;[ILandroid/view/View;Lcom/android/launcher3/CellLayout$c;)Z
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Landroid/view/View;",
            ">;",
            "Landroid/graphics/Rect;",
            "[I",
            "Landroid/view/View;",
            "Lcom/android/launcher3/CellLayout$c;",
            ")Z"
        }
    .end annotation

    .line 1675
    new-instance v0, Lcom/android/launcher3/CellLayout$e;

    invoke-direct {v0, p0, p1, p5}, Lcom/android/launcher3/CellLayout$e;-><init>(Lcom/android/launcher3/CellLayout;Ljava/util/ArrayList;Lcom/android/launcher3/CellLayout$c;)V

    .line 1676
    invoke-virtual {v0}, Lcom/android/launcher3/CellLayout$e;->hN()Landroid/graphics/Rect;

    move-result-object v1

    const/4 v2, 0x0

    .line 1683
    aget v3, p3, v2

    const/4 v4, 0x1

    if-gez v3, :cond_0

    .line 1685
    iget p3, v1, Landroid/graphics/Rect;->right:I

    iget p2, p2, Landroid/graphics/Rect;->left:I

    sub-int/2addr p3, p2

    move p2, p3

    const/4 p3, 0x1

    goto :goto_0

    .line 1686
    :cond_0
    aget v3, p3, v2

    if-lez v3, :cond_1

    const/4 p3, 0x4

    .line 1688
    iget p2, p2, Landroid/graphics/Rect;->right:I

    iget v1, v1, Landroid/graphics/Rect;->left:I

    sub-int/2addr p2, v1

    goto :goto_0

    .line 1689
    :cond_1
    aget p3, p3, v4

    if-gez p3, :cond_2

    const/4 p3, 0x2

    .line 1691
    iget v1, v1, Landroid/graphics/Rect;->bottom:I

    iget p2, p2, Landroid/graphics/Rect;->top:I

    sub-int p2, v1, p2

    goto :goto_0

    :cond_2
    const/16 p3, 0x8

    .line 1694
    iget p2, p2, Landroid/graphics/Rect;->bottom:I

    iget v1, v1, Landroid/graphics/Rect;->top:I

    sub-int/2addr p2, v1

    :goto_0
    if-gtz p2, :cond_3

    return v2

    .line 1703
    :cond_3
    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    .line 1704
    iget-object v3, p5, Lcom/android/launcher3/CellLayout$c;->tI:Landroid/util/ArrayMap;

    invoke-virtual {v3, v1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/launcher3/util/a;

    .line 1705
    iget-object v3, p0, Lcom/android/launcher3/CellLayout;->sv:Lcom/android/launcher3/util/h;

    invoke-virtual {v3, v1, v2}, Lcom/android/launcher3/util/h;->a(Lcom/android/launcher3/util/a;Z)V

    goto :goto_1

    .line 1711
    :cond_4
    invoke-virtual {p5}, Lcom/android/launcher3/CellLayout$c;->save()V

    .line 1716
    invoke-virtual {v0, p3}, Lcom/android/launcher3/CellLayout$e;->R(I)V

    const/4 p1, 0x0

    :goto_2
    if-lez p2, :cond_8

    if-nez p1, :cond_8

    .line 1719
    iget-object v1, p5, Lcom/android/launcher3/CellLayout$c;->tK:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_5
    :goto_3
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_7

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/view/View;

    .line 1723
    iget-object v5, v0, Lcom/android/launcher3/CellLayout$e;->un:Ljava/util/ArrayList;

    invoke-virtual {v5, v3}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_5

    if-eq v3, p4, :cond_5

    .line 1724
    invoke-virtual {v0, v3, p3}, Lcom/android/launcher3/CellLayout$e;->a(Landroid/view/View;I)Z

    move-result v5

    if-eqz v5, :cond_5

    .line 1725
    invoke-virtual {v3}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v5

    check-cast v5, Lcom/android/launcher3/CellLayout$LayoutParams;

    .line 1726
    iget-boolean v5, v5, Lcom/android/launcher3/CellLayout$LayoutParams;->tW:Z

    if-nez v5, :cond_6

    const/4 p1, 0x1

    goto :goto_4

    .line 1731
    :cond_6
    invoke-virtual {v0, v3}, Lcom/android/launcher3/CellLayout$e;->addView(Landroid/view/View;)V

    .line 1732
    iget-object v5, p5, Lcom/android/launcher3/CellLayout$c;->tI:Landroid/util/ArrayMap;

    invoke-virtual {v5, v3}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/launcher3/util/a;

    .line 1735
    iget-object v5, p0, Lcom/android/launcher3/CellLayout;->sv:Lcom/android/launcher3/util/h;

    invoke-virtual {v5, v3, v2}, Lcom/android/launcher3/util/h;->a(Lcom/android/launcher3/util/a;Z)V

    goto :goto_3

    :cond_7
    :goto_4
    add-int/lit8 p2, p2, -0x1

    .line 1743
    invoke-virtual {v0, p3, v4}, Lcom/android/launcher3/CellLayout$e;->m(II)V

    goto :goto_2

    .line 1747
    :cond_8
    invoke-virtual {v0}, Lcom/android/launcher3/CellLayout$e;->hN()Landroid/graphics/Rect;

    move-result-object p2

    if-nez p1, :cond_9

    .line 1751
    iget p1, p2, Landroid/graphics/Rect;->left:I

    if-ltz p1, :cond_9

    iget p1, p2, Landroid/graphics/Rect;->right:I

    iget p3, p0, Lcom/android/launcher3/CellLayout;->sn:I

    if-gt p1, p3, :cond_9

    iget p1, p2, Landroid/graphics/Rect;->top:I

    if-ltz p1, :cond_9

    iget p1, p2, Landroid/graphics/Rect;->bottom:I

    iget p2, p0, Lcom/android/launcher3/CellLayout;->so:I

    if-gt p1, p2, :cond_9

    const/4 v2, 0x1

    goto :goto_5

    .line 1755
    :cond_9
    invoke-virtual {p5}, Lcom/android/launcher3/CellLayout$c;->restore()V

    .line 1759
    :goto_5
    iget-object p1, v0, Lcom/android/launcher3/CellLayout$e;->un:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_6
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_a

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/view/View;

    .line 1760
    iget-object p3, p5, Lcom/android/launcher3/CellLayout$c;->tI:Landroid/util/ArrayMap;

    invoke-virtual {p3, p2}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/android/launcher3/util/a;

    .line 1761
    iget-object p3, p0, Lcom/android/launcher3/CellLayout;->sv:Lcom/android/launcher3/util/h;

    invoke-virtual {p3, p2, v4}, Lcom/android/launcher3/util/h;->a(Lcom/android/launcher3/util/a;Z)V

    goto :goto_6

    :cond_a
    return v2
.end method

.method private a(IIIIIIZ[I[I)[I
    .locals 25

    move-object/from16 v0, p0

    move/from16 v1, p3

    move/from16 v2, p4

    move/from16 v3, p5

    move/from16 v4, p6

    .line 1285
    invoke-direct/range {p0 .. p0}, Lcom/android/launcher3/CellLayout;->hB()V

    move/from16 v6, p1

    int-to-float v6, v6

    .line 1290
    iget v7, v0, Lcom/android/launcher3/CellLayout;->sj:I

    add-int/lit8 v8, v3, -0x1

    mul-int v7, v7, v8

    int-to-float v7, v7

    const/high16 v8, 0x40000000    # 2.0f

    div-float/2addr v7, v8

    sub-float/2addr v6, v7

    float-to-int v6, v6

    move/from16 v7, p2

    int-to-float v7, v7

    .line 1291
    iget v9, v0, Lcom/android/launcher3/CellLayout;->sk:I

    add-int/lit8 v10, v4, -0x1

    mul-int v9, v9, v10

    int-to-float v9, v9

    div-float/2addr v9, v8

    sub-float/2addr v7, v9

    float-to-int v7, v7

    if-eqz p8, :cond_0

    move-object/from16 v8, p8

    goto :goto_0

    :cond_0
    const/4 v8, 0x2

    .line 1294
    new-array v8, v8, [I

    .line 1296
    :goto_0
    new-instance v9, Landroid/graphics/Rect;

    const/4 v10, -0x1

    invoke-direct {v9, v10, v10, v10, v10}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 1297
    new-instance v11, Ljava/util/Stack;

    invoke-direct {v11}, Ljava/util/Stack;-><init>()V

    .line 1299
    iget v12, v0, Lcom/android/launcher3/CellLayout;->sn:I

    .line 1300
    iget v13, v0, Lcom/android/launcher3/CellLayout;->so:I

    if-lez v1, :cond_1f

    if-lez v2, :cond_1f

    if-lez v3, :cond_1f

    if-lez v4, :cond_1f

    if-lt v3, v1, :cond_1f

    if-ge v4, v2, :cond_1

    goto/16 :goto_13

    :cond_1
    const/16 v16, 0x0

    const/4 v10, 0x0

    const-wide v17, 0x7fefffffffffffffL    # Double.MAX_VALUE

    :goto_1
    add-int/lit8 v19, v2, -0x1

    sub-int v14, v13, v19

    if-ge v10, v14, :cond_1d

    const/4 v14, 0x0

    :goto_2
    add-int/lit8 v19, v1, -0x1

    sub-int v15, v12, v19

    if-ge v14, v15, :cond_1c

    if-eqz p7, :cond_15

    const/4 v15, 0x0

    :goto_3
    if-ge v15, v1, :cond_4

    const/4 v5, 0x0

    :goto_4
    if-ge v5, v2, :cond_3

    move-object/from16 v20, v8

    .line 1316
    iget-object v8, v0, Lcom/android/launcher3/CellLayout;->su:Lcom/android/launcher3/util/h;

    iget-object v8, v8, Lcom/android/launcher3/util/h;->amu:[[Z

    add-int v19, v14, v15

    aget-object v8, v8, v19

    add-int v19, v10, v5

    aget-boolean v8, v8, v19

    if-eqz v8, :cond_2

    move/from16 v24, v6

    move/from16 v22, v7

    move-object v5, v9

    goto/16 :goto_12

    :cond_2
    add-int/lit8 v5, v5, 0x1

    move-object/from16 v8, v20

    goto :goto_4

    :cond_3
    move-object/from16 v20, v8

    add-int/lit8 v15, v15, 0x1

    goto :goto_3

    :cond_4
    move-object/from16 v20, v8

    if-lt v1, v3, :cond_5

    const/4 v5, 0x1

    goto :goto_5

    :cond_5
    const/4 v5, 0x0

    :goto_5
    if-lt v2, v4, :cond_6

    const/4 v8, 0x1

    goto :goto_6

    :cond_6
    const/4 v8, 0x0

    :goto_6
    const/4 v15, 0x1

    :goto_7
    if-eqz v5, :cond_8

    if-nez v8, :cond_7

    goto :goto_8

    :cond_7
    move/from16 v22, v7

    move-object/from16 v21, v9

    goto/16 :goto_e

    :cond_8
    :goto_8
    if-eqz v15, :cond_d

    if-nez v5, :cond_d

    move/from16 v19, v5

    const/4 v5, 0x0

    :goto_9
    if-ge v5, v2, :cond_b

    move-object/from16 v21, v9

    add-int v9, v14, v1

    move/from16 v22, v7

    add-int/lit8 v7, v12, -0x1

    if-gt v9, v7, :cond_9

    .line 1333
    iget-object v7, v0, Lcom/android/launcher3/CellLayout;->su:Lcom/android/launcher3/util/h;

    iget-object v7, v7, Lcom/android/launcher3/util/h;->amu:[[Z

    aget-object v7, v7, v9

    add-int v9, v10, v5

    aget-boolean v7, v7, v9

    if-eqz v7, :cond_a

    :cond_9
    const/16 v19, 0x1

    :cond_a
    add-int/lit8 v5, v5, 0x1

    move-object/from16 v9, v21

    move/from16 v7, v22

    goto :goto_9

    :cond_b
    move/from16 v22, v7

    move-object/from16 v21, v9

    if-nez v19, :cond_c

    add-int/lit8 v1, v1, 0x1

    :cond_c
    move/from16 v5, v19

    goto :goto_b

    :cond_d
    move/from16 v22, v7

    move-object/from16 v21, v9

    if-nez v8, :cond_12

    const/4 v7, 0x0

    :goto_a
    if-ge v7, v1, :cond_10

    add-int v9, v10, v2

    move/from16 v23, v1

    add-int/lit8 v1, v13, -0x1

    if-gt v9, v1, :cond_e

    .line 1343
    iget-object v1, v0, Lcom/android/launcher3/CellLayout;->su:Lcom/android/launcher3/util/h;

    iget-object v1, v1, Lcom/android/launcher3/util/h;->amu:[[Z

    add-int v19, v14, v7

    aget-object v1, v1, v19

    aget-boolean v1, v1, v9

    if-eqz v1, :cond_f

    :cond_e
    const/4 v8, 0x1

    :cond_f
    add-int/lit8 v7, v7, 0x1

    move/from16 v1, v23

    goto :goto_a

    :cond_10
    move/from16 v23, v1

    if-nez v8, :cond_11

    add-int/lit8 v2, v2, 0x1

    :cond_11
    move/from16 v1, v23

    goto :goto_b

    :cond_12
    move/from16 v23, v1

    :goto_b
    if-lt v1, v3, :cond_13

    const/4 v7, 0x1

    goto :goto_c

    :cond_13
    const/4 v7, 0x0

    :goto_c
    or-int/2addr v5, v7

    if-lt v2, v4, :cond_14

    const/4 v7, 0x1

    goto :goto_d

    :cond_14
    const/4 v7, 0x0

    :goto_d
    or-int/2addr v8, v7

    xor-int/lit8 v15, v15, 0x1

    move-object/from16 v9, v21

    move/from16 v7, v22

    goto :goto_7

    :cond_15
    move/from16 v22, v7

    move-object/from16 v20, v8

    move-object/from16 v21, v9

    const/4 v1, -0x1

    const/4 v2, -0x1

    .line 1360
    :goto_e
    iget-object v5, v0, Lcom/android/launcher3/CellLayout;->st:[I

    .line 1361
    invoke-virtual {v0, v14, v10, v5}, Lcom/android/launcher3/CellLayout;->d(II[I)V

    .line 1366
    iget-object v7, v0, Lcom/android/launcher3/CellLayout;->tv:Ljava/util/Stack;

    invoke-virtual {v7}, Ljava/util/Stack;->pop()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/graphics/Rect;

    add-int v8, v14, v1

    add-int v9, v10, v2

    .line 1367
    invoke-virtual {v7, v14, v10, v8, v9}, Landroid/graphics/Rect;->set(IIII)V

    .line 1369
    invoke-virtual {v11}, Ljava/util/Stack;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :cond_16
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_17

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Landroid/graphics/Rect;

    .line 1370
    invoke-virtual {v9, v7}, Landroid/graphics/Rect;->contains(Landroid/graphics/Rect;)Z

    move-result v9

    if-eqz v9, :cond_16

    const/4 v8, 0x1

    goto :goto_f

    :cond_17
    const/4 v8, 0x0

    .line 1375
    :goto_f
    invoke-virtual {v11, v7}, Ljava/util/Stack;->push(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1376
    aget v9, v5, v16

    sub-int/2addr v9, v6

    int-to-double v3, v9

    const/4 v9, 0x1

    aget v5, v5, v9

    sub-int v5, v5, v22

    move/from16 v24, v6

    int-to-double v5, v5

    invoke-static {v3, v4, v5, v6}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v3

    cmpg-double v5, v3, v17

    if-gtz v5, :cond_19

    if-eqz v8, :cond_18

    goto :goto_10

    :cond_18
    move-object/from16 v5, v21

    goto :goto_11

    :cond_19
    :goto_10
    move-object/from16 v5, v21

    .line 1379
    invoke-virtual {v7, v5}, Landroid/graphics/Rect;->contains(Landroid/graphics/Rect;)Z

    move-result v6

    if-eqz v6, :cond_1b

    .line 1381
    :goto_11
    aput v14, v20, v16

    const/4 v6, 0x1

    .line 1382
    aput v10, v20, v6

    if-eqz p9, :cond_1a

    .line 1384
    aput v1, p9, v16

    .line 1385
    aput v2, p9, v6

    .line 1387
    :cond_1a
    invoke-virtual {v5, v7}, Landroid/graphics/Rect;->set(Landroid/graphics/Rect;)V

    move-wide/from16 v17, v3

    :cond_1b
    :goto_12
    add-int/lit8 v14, v14, 0x1

    move-object v9, v5

    move-object/from16 v8, v20

    move/from16 v7, v22

    move/from16 v6, v24

    move/from16 v1, p3

    move/from16 v2, p4

    move/from16 v3, p5

    move/from16 v4, p6

    goto/16 :goto_2

    :cond_1c
    move/from16 v24, v6

    move/from16 v22, v7

    move-object/from16 v20, v8

    move-object v5, v9

    add-int/lit8 v10, v10, 0x1

    move/from16 v1, p3

    move/from16 v2, p4

    move/from16 v3, p5

    move/from16 v4, p6

    goto/16 :goto_1

    :cond_1d
    move-object/from16 v20, v8

    const-wide v1, 0x7fefffffffffffffL    # Double.MAX_VALUE

    cmpl-double v3, v17, v1

    if-nez v3, :cond_1e

    const/4 v1, -0x1

    .line 1394
    aput v1, v20, v16

    const/4 v2, 0x1

    .line 1395
    aput v1, v20, v2

    .line 1397
    :cond_1e
    invoke-direct {v0, v11}, Lcom/android/launcher3/CellLayout;->a(Ljava/util/Stack;)V

    return-object v20

    :cond_1f
    :goto_13
    move-object/from16 v20, v8

    return-object v20
.end method

.method private a(IIII[I[[Z[[Z[I)[I
    .locals 17

    move-object/from16 v0, p0

    move/from16 v1, p3

    move/from16 v2, p4

    if-eqz p8, :cond_0

    move-object/from16 v3, p8

    goto :goto_0

    :cond_0
    const/4 v3, 0x2

    .line 1423
    new-array v3, v3, [I

    :goto_0
    const/high16 v4, -0x80000000

    .line 1427
    iget v5, v0, Lcom/android/launcher3/CellLayout;->sn:I

    .line 1428
    iget v6, v0, Lcom/android/launcher3/CellLayout;->so:I

    const/4 v4, 0x0

    const v9, 0x7f7fffff    # Float.MAX_VALUE

    const/high16 v10, -0x80000000

    :goto_1
    add-int/lit8 v11, v2, -0x1

    sub-int v11, v6, v11

    if-ge v4, v11, :cond_8

    move v11, v10

    move v10, v9

    const/4 v9, 0x0

    :goto_2
    add-int/lit8 v13, v1, -0x1

    sub-int v13, v5, v13

    if-ge v9, v13, :cond_7

    const/4 v13, 0x0

    :goto_3
    if-ge v13, v1, :cond_4

    const/4 v7, 0x0

    :goto_4
    if-ge v7, v2, :cond_3

    add-int v14, v9, v13

    .line 1436
    aget-object v14, p6, v14

    add-int v15, v4, v7

    aget-boolean v14, v14, v15

    if-eqz v14, :cond_2

    if-eqz p7, :cond_1

    aget-object v14, p7, v13

    aget-boolean v14, v14, v7

    if-eqz v14, :cond_2

    :cond_1
    move/from16 v16, v9

    goto :goto_5

    :cond_2
    add-int/lit8 v7, v7, 0x1

    goto :goto_4

    :cond_3
    add-int/lit8 v13, v13, 0x1

    goto :goto_3

    :cond_4
    sub-int v13, v9, p1

    move/from16 v16, v9

    int-to-double v8, v13

    sub-int v12, v4, p2

    int-to-double v1, v12

    .line 1442
    invoke-static {v8, v9, v1, v2}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v1

    double-to-float v1, v1

    .line 1443
    iget-object v2, v0, Lcom/android/launcher3/CellLayout;->st:[I

    int-to-float v8, v13

    int-to-float v9, v12

    .line 1444
    invoke-direct {v0, v8, v9, v2}, Lcom/android/launcher3/CellLayout;->b(FF[I)V

    const/4 v8, 0x0

    .line 1447
    aget v9, p5, v8

    aget v12, v2, v8

    mul-int v9, v9, v12

    const/4 v8, 0x1

    aget v12, p5, v8

    aget v2, v2, v8

    mul-int v12, v12, v2

    add-int v2, v9, v12

    .line 1449
    invoke-static {v1, v10}, Ljava/lang/Float;->compare(FF)I

    move-result v8

    if-ltz v8, :cond_5

    .line 1450
    invoke-static {v1, v10}, Ljava/lang/Float;->compare(FF)I

    move-result v8

    if-nez v8, :cond_6

    if-le v2, v11, :cond_6

    :cond_5
    const/4 v8, 0x0

    .line 1454
    aput v16, v3, v8

    const/4 v8, 0x1

    .line 1455
    aput v4, v3, v8

    move v10, v1

    move v11, v2

    :cond_6
    :goto_5
    add-int/lit8 v9, v16, 0x1

    move/from16 v1, p3

    move/from16 v2, p4

    goto :goto_2

    :cond_7
    add-int/lit8 v4, v4, 0x1

    move v9, v10

    move v10, v11

    move/from16 v1, p3

    move/from16 v2, p4

    goto :goto_1

    :cond_8
    const v1, 0x7f7fffff    # Float.MAX_VALUE

    cmpl-float v1, v9, v1

    if-nez v1, :cond_9

    const/4 v1, -0x1

    const/4 v2, 0x0

    .line 1462
    aput v1, v3, v2

    const/4 v2, 0x1

    .line 1463
    aput v1, v3, v2

    :cond_9
    return-object v3
.end method

.method static synthetic b(Lcom/android/launcher3/CellLayout;)I
    .locals 0

    .line 75
    iget p0, p0, Lcom/android/launcher3/CellLayout;->sn:I

    return p0
.end method

.method private b(FF[I)V
    .locals 9

    div-float v0, p2, p1

    float-to-double v0, v0

    .line 1976
    invoke-static {v0, v1}, Ljava/lang/Math;->atan(D)D

    move-result-wide v0

    const/4 v2, 0x0

    .line 1978
    aput v2, p3, v2

    const/4 v3, 0x1

    .line 1979
    aput v2, p3, v3

    .line 1980
    invoke-static {v0, v1}, Ljava/lang/Math;->cos(D)D

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Math;->abs(D)D

    move-result-wide v4

    const-wide/high16 v6, 0x3fe0000000000000L    # 0.5

    cmpl-double v8, v4, v6

    if-lez v8, :cond_0

    .line 1981
    invoke-static {p1}, Ljava/lang/Math;->signum(F)F

    move-result p1

    float-to-int p1, p1

    aput p1, p3, v2

    .line 1983
    :cond_0
    invoke-static {v0, v1}, Ljava/lang/Math;->sin(D)D

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Math;->abs(D)D

    move-result-wide v0

    cmpl-double p1, v0, v6

    if-lez p1, :cond_1

    .line 1984
    invoke-static {p2}, Ljava/lang/Math;->signum(F)F

    move-result p1

    float-to-int p1, p1

    aput p1, p3, v3

    :cond_1
    return-void
.end method

.method private b(Ljava/util/ArrayList;Landroid/graphics/Rect;[ILandroid/view/View;Lcom/android/launcher3/CellLayout$c;)Z
    .locals 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Landroid/view/View;",
            ">;",
            "Landroid/graphics/Rect;",
            "[I",
            "Landroid/view/View;",
            "Lcom/android/launcher3/CellLayout$c;",
            ")Z"
        }
    .end annotation

    move-object/from16 v9, p0

    move-object/from16 v10, p5

    .line 1769
    invoke-virtual/range {p1 .. p1}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v11, 0x1

    if-nez v0, :cond_0

    return v11

    .line 1772
    :cond_0
    new-instance v12, Landroid/graphics/Rect;

    invoke-direct {v12}, Landroid/graphics/Rect;-><init>()V

    move-object/from16 v13, p1

    .line 1774
    invoke-virtual {v10, v13, v12}, Lcom/android/launcher3/CellLayout$c;->a(Ljava/util/ArrayList;Landroid/graphics/Rect;)V

    .line 1777
    invoke-virtual/range {p1 .. p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v14, 0x0

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    .line 1778
    iget-object v2, v10, Lcom/android/launcher3/CellLayout$c;->tI:Landroid/util/ArrayMap;

    invoke-virtual {v2, v1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/launcher3/util/a;

    .line 1779
    iget-object v2, v9, Lcom/android/launcher3/CellLayout;->sv:Lcom/android/launcher3/util/h;

    invoke-virtual {v2, v1, v14}, Lcom/android/launcher3/util/h;->a(Lcom/android/launcher3/util/a;Z)V

    goto :goto_0

    .line 1782
    :cond_1
    new-instance v0, Lcom/android/launcher3/util/h;

    invoke-virtual {v12}, Landroid/graphics/Rect;->width()I

    move-result v1

    invoke-virtual {v12}, Landroid/graphics/Rect;->height()I

    move-result v2

    invoke-direct {v0, v1, v2}, Lcom/android/launcher3/util/h;-><init>(II)V

    .line 1783
    iget v1, v12, Landroid/graphics/Rect;->top:I

    .line 1784
    iget v2, v12, Landroid/graphics/Rect;->left:I

    .line 1787
    invoke-virtual/range {p1 .. p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v15

    :goto_1
    invoke-interface {v15}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v15}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/view/View;

    .line 1788
    iget-object v4, v10, Lcom/android/launcher3/CellLayout$c;->tI:Landroid/util/ArrayMap;

    invoke-virtual {v4, v3}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/launcher3/util/a;

    .line 1789
    iget v4, v3, Lcom/android/launcher3/util/a;->tN:I

    sub-int/2addr v4, v2

    iget v5, v3, Lcom/android/launcher3/util/a;->tO:I

    sub-int/2addr v5, v1

    iget v6, v3, Lcom/android/launcher3/util/a;->spanX:I

    iget v7, v3, Lcom/android/launcher3/util/a;->spanY:I

    const/4 v8, 0x1

    move-object v3, v0

    invoke-virtual/range {v3 .. v8}, Lcom/android/launcher3/util/h;->a(IIIIZ)V

    goto :goto_1

    .line 1792
    :cond_2
    iget-object v1, v9, Lcom/android/launcher3/CellLayout;->sv:Lcom/android/launcher3/util/h;

    move-object/from16 v2, p2

    invoke-virtual {v1, v2, v11}, Lcom/android/launcher3/util/h;->a(Landroid/graphics/Rect;Z)V

    .line 1794
    iget v1, v12, Landroid/graphics/Rect;->left:I

    iget v2, v12, Landroid/graphics/Rect;->top:I

    invoke-virtual {v12}, Landroid/graphics/Rect;->width()I

    move-result v3

    .line 1795
    invoke-virtual {v12}, Landroid/graphics/Rect;->height()I

    move-result v4

    iget-object v5, v9, Lcom/android/launcher3/CellLayout;->sv:Lcom/android/launcher3/util/h;

    iget-object v6, v5, Lcom/android/launcher3/util/h;->amu:[[Z

    iget-object v7, v0, Lcom/android/launcher3/util/h;->amu:[[Z

    iget-object v8, v9, Lcom/android/launcher3/CellLayout;->mTempLocation:[I

    move-object/from16 v0, p0

    move-object/from16 v5, p3

    .line 1794
    invoke-direct/range {v0 .. v8}, Lcom/android/launcher3/CellLayout;->a(IIII[I[[Z[[Z[I)[I

    .line 1799
    iget-object v0, v9, Lcom/android/launcher3/CellLayout;->mTempLocation:[I

    aget v0, v0, v14

    if-ltz v0, :cond_4

    iget-object v0, v9, Lcom/android/launcher3/CellLayout;->mTempLocation:[I

    aget v0, v0, v11

    if-ltz v0, :cond_4

    .line 1800
    iget-object v0, v9, Lcom/android/launcher3/CellLayout;->mTempLocation:[I

    aget v0, v0, v14

    iget v1, v12, Landroid/graphics/Rect;->left:I

    sub-int/2addr v0, v1

    .line 1801
    iget-object v1, v9, Lcom/android/launcher3/CellLayout;->mTempLocation:[I

    aget v1, v1, v11

    iget v2, v12, Landroid/graphics/Rect;->top:I

    sub-int/2addr v1, v2

    .line 1802
    invoke-virtual/range {p1 .. p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_2
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/view/View;

    .line 1803
    iget-object v4, v10, Lcom/android/launcher3/CellLayout$c;->tI:Landroid/util/ArrayMap;

    invoke-virtual {v4, v3}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/launcher3/util/a;

    .line 1804
    iget v4, v3, Lcom/android/launcher3/util/a;->tN:I

    add-int/2addr v4, v0

    iput v4, v3, Lcom/android/launcher3/util/a;->tN:I

    .line 1805
    iget v4, v3, Lcom/android/launcher3/util/a;->tO:I

    add-int/2addr v4, v1

    iput v4, v3, Lcom/android/launcher3/util/a;->tO:I

    goto :goto_2

    :cond_3
    const/4 v14, 0x1

    .line 1811
    :cond_4
    invoke-virtual/range {p1 .. p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_3
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_5

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    .line 1812
    iget-object v2, v10, Lcom/android/launcher3/CellLayout$c;->tI:Landroid/util/ArrayMap;

    invoke-virtual {v2, v1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/launcher3/util/a;

    .line 1813
    iget-object v2, v9, Lcom/android/launcher3/CellLayout;->sv:Lcom/android/launcher3/util/h;

    invoke-virtual {v2, v1, v11}, Lcom/android/launcher3/util/h;->a(Lcom/android/launcher3/util/a;Z)V

    goto :goto_3

    :cond_5
    return v14
.end method

.method private c(Ljava/util/ArrayList;Landroid/graphics/Rect;[ILandroid/view/View;Lcom/android/launcher3/CellLayout$c;)Z
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Landroid/view/View;",
            ">;",
            "Landroid/graphics/Rect;",
            "[I",
            "Landroid/view/View;",
            "Lcom/android/launcher3/CellLayout$c;",
            ")Z"
        }
    .end annotation

    const/4 v0, 0x0

    .line 1823
    aget v1, p3, v0

    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v1

    const/4 v2, 0x1

    aget v3, p3, v2

    invoke-static {v3}, Ljava/lang/Math;->abs(I)I

    move-result v3

    add-int/2addr v1, v3

    if-le v1, v2, :cond_4

    .line 1826
    aget v1, p3, v2

    .line 1827
    aput v0, p3, v2

    .line 1829
    invoke-direct/range {p0 .. p5}, Lcom/android/launcher3/CellLayout;->a(Ljava/util/ArrayList;Landroid/graphics/Rect;[ILandroid/view/View;Lcom/android/launcher3/CellLayout$c;)Z

    move-result v3

    if-eqz v3, :cond_0

    return v2

    .line 1833
    :cond_0
    aput v1, p3, v2

    .line 1834
    aget v1, p3, v0

    .line 1835
    aput v0, p3, v0

    .line 1837
    invoke-direct/range {p0 .. p5}, Lcom/android/launcher3/CellLayout;->a(Ljava/util/ArrayList;Landroid/graphics/Rect;[ILandroid/view/View;Lcom/android/launcher3/CellLayout$c;)Z

    move-result v3

    if-eqz v3, :cond_1

    return v2

    .line 1842
    :cond_1
    aput v1, p3, v0

    .line 1845
    aget v1, p3, v0

    mul-int/lit8 v1, v1, -0x1

    aput v1, p3, v0

    .line 1846
    aget v1, p3, v2

    mul-int/lit8 v1, v1, -0x1

    aput v1, p3, v2

    .line 1847
    aget v1, p3, v2

    .line 1848
    aput v0, p3, v2

    .line 1849
    invoke-direct/range {p0 .. p5}, Lcom/android/launcher3/CellLayout;->a(Ljava/util/ArrayList;Landroid/graphics/Rect;[ILandroid/view/View;Lcom/android/launcher3/CellLayout$c;)Z

    move-result v3

    if-eqz v3, :cond_2

    return v2

    .line 1854
    :cond_2
    aput v1, p3, v2

    .line 1855
    aget v1, p3, v0

    .line 1856
    aput v0, p3, v0

    .line 1857
    invoke-direct/range {p0 .. p5}, Lcom/android/launcher3/CellLayout;->a(Ljava/util/ArrayList;Landroid/graphics/Rect;[ILandroid/view/View;Lcom/android/launcher3/CellLayout$c;)Z

    move-result p1

    if-eqz p1, :cond_3

    return v2

    .line 1862
    :cond_3
    aput v1, p3, v0

    .line 1863
    aget p1, p3, v0

    mul-int/lit8 p1, p1, -0x1

    aput p1, p3, v0

    .line 1864
    aget p1, p3, v2

    mul-int/lit8 p1, p1, -0x1

    aput p1, p3, v2

    goto :goto_0

    .line 1869
    :cond_4
    invoke-direct/range {p0 .. p5}, Lcom/android/launcher3/CellLayout;->a(Ljava/util/ArrayList;Landroid/graphics/Rect;[ILandroid/view/View;Lcom/android/launcher3/CellLayout$c;)Z

    move-result v1

    if-eqz v1, :cond_5

    return v2

    .line 1874
    :cond_5
    aget v1, p3, v0

    mul-int/lit8 v1, v1, -0x1

    aput v1, p3, v0

    .line 1875
    aget v1, p3, v2

    mul-int/lit8 v1, v1, -0x1

    aput v1, p3, v2

    .line 1876
    invoke-direct/range {p0 .. p5}, Lcom/android/launcher3/CellLayout;->a(Ljava/util/ArrayList;Landroid/graphics/Rect;[ILandroid/view/View;Lcom/android/launcher3/CellLayout$c;)Z

    move-result v1

    if-eqz v1, :cond_6

    return v2

    .line 1881
    :cond_6
    aget v1, p3, v0

    mul-int/lit8 v1, v1, -0x1

    aput v1, p3, v0

    .line 1882
    aget v1, p3, v2

    mul-int/lit8 v1, v1, -0x1

    aput v1, p3, v2

    .line 1888
    aget v1, p3, v2

    .line 1889
    aget v3, p3, v0

    aput v3, p3, v2

    .line 1890
    aput v1, p3, v0

    .line 1891
    invoke-direct/range {p0 .. p5}, Lcom/android/launcher3/CellLayout;->a(Ljava/util/ArrayList;Landroid/graphics/Rect;[ILandroid/view/View;Lcom/android/launcher3/CellLayout$c;)Z

    move-result v1

    if-eqz v1, :cond_7

    return v2

    .line 1897
    :cond_7
    aget v1, p3, v0

    mul-int/lit8 v1, v1, -0x1

    aput v1, p3, v0

    .line 1898
    aget v1, p3, v2

    mul-int/lit8 v1, v1, -0x1

    aput v1, p3, v2

    .line 1899
    invoke-direct/range {p0 .. p5}, Lcom/android/launcher3/CellLayout;->a(Ljava/util/ArrayList;Landroid/graphics/Rect;[ILandroid/view/View;Lcom/android/launcher3/CellLayout$c;)Z

    move-result p1

    if-eqz p1, :cond_8

    return v2

    .line 1904
    :cond_8
    aget p1, p3, v0

    mul-int/lit8 p1, p1, -0x1

    aput p1, p3, v0

    .line 1905
    aget p1, p3, v2

    mul-int/lit8 p1, p1, -0x1

    aput p1, p3, v2

    .line 1908
    aget p1, p3, v2

    .line 1909
    aget p2, p3, v0

    aput p2, p3, v2

    .line 1910
    aput p1, p3, v0

    :goto_0
    return v0
.end method

.method private getContainerTypeForShortcuts()I
    .locals 1

    .line 329
    invoke-virtual {p0}, Lcom/android/launcher3/CellLayout;->hz()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    return v0

    .line 332
    :cond_0
    iget v0, p0, Lcom/android/launcher3/CellLayout;->sY:I

    return v0
.end method

.method private hB()V
    .locals 3

    .line 1254
    iget-object v0, p0, Lcom/android/launcher3/CellLayout;->tv:Ljava/util/Stack;

    invoke-virtual {v0}, Ljava/util/Stack;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 1255
    :goto_0
    iget v1, p0, Lcom/android/launcher3/CellLayout;->sn:I

    iget v2, p0, Lcom/android/launcher3/CellLayout;->so:I

    mul-int v1, v1, v2

    if-ge v0, v1, :cond_0

    .line 1256
    iget-object v1, p0, Lcom/android/launcher3/CellLayout;->tv:Ljava/util/Stack;

    new-instance v2, Landroid/graphics/Rect;

    invoke-direct {v2}, Landroid/graphics/Rect;-><init>()V

    invoke-virtual {v1, v2}, Ljava/util/Stack;->push(Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method private hC()V
    .locals 2

    .line 2260
    iget-object v0, p0, Lcom/android/launcher3/CellLayout;->sP:Landroid/util/ArrayMap;

    invoke-virtual {v0}, Landroid/util/ArrayMap;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/launcher3/CellLayout$d;

    .line 2261
    invoke-virtual {v1}, Lcom/android/launcher3/CellLayout$d;->hL()V

    goto :goto_0

    .line 2263
    :cond_0
    iget-object v0, p0, Lcom/android/launcher3/CellLayout;->sP:Landroid/util/ArrayMap;

    invoke-virtual {v0}, Landroid/util/ArrayMap;->clear()V

    return-void
.end method

.method private hD()V
    .locals 19

    move-object/from16 v0, p0

    .line 2267
    iget-object v1, v0, Lcom/android/launcher3/CellLayout;->sv:Lcom/android/launcher3/util/h;

    iget-object v2, v0, Lcom/android/launcher3/CellLayout;->su:Lcom/android/launcher3/util/h;

    invoke-virtual {v1, v2}, Lcom/android/launcher3/util/h;->a(Lcom/android/launcher3/util/h;)V

    .line 2269
    iget-object v1, v0, Lcom/android/launcher3/CellLayout;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v1}, Lcom/android/launcher3/Launcher;->jt()Lcom/android/launcher3/Workspace;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/android/launcher3/Workspace;->c(Lcom/android/launcher3/CellLayout;)J

    move-result-wide v1

    .line 2272
    iget v3, v0, Lcom/android/launcher3/CellLayout;->sY:I

    const/4 v4, 0x1

    if-ne v3, v4, :cond_0

    const-wide/16 v1, -0x1

    const/16 v3, -0x65

    goto :goto_0

    :cond_0
    const/16 v3, -0x64

    .line 2277
    :goto_0
    iget-object v5, v0, Lcom/android/launcher3/CellLayout;->sT:Lcom/android/launcher3/ShortcutAndWidgetContainer;

    invoke-virtual {v5}, Lcom/android/launcher3/ShortcutAndWidgetContainer;->getChildCount()I

    move-result v15

    const/16 v16, 0x0

    const/4 v14, 0x0

    :goto_1
    if-ge v14, v15, :cond_4

    .line 2279
    iget-object v5, v0, Lcom/android/launcher3/CellLayout;->sT:Lcom/android/launcher3/ShortcutAndWidgetContainer;

    invoke-virtual {v5, v14}, Lcom/android/launcher3/ShortcutAndWidgetContainer;->getChildAt(I)Landroid/view/View;

    move-result-object v5

    .line 2280
    invoke-virtual {v5}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v6

    check-cast v6, Lcom/android/launcher3/CellLayout$LayoutParams;

    .line 2281
    invoke-virtual {v5}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v5

    move-object v7, v5

    check-cast v7, Lcom/android/launcher3/aa;

    if-eqz v7, :cond_3

    .line 2285
    iget v5, v7, Lcom/android/launcher3/aa;->tN:I

    iget v8, v6, Lcom/android/launcher3/CellLayout$LayoutParams;->tP:I

    if-ne v5, v8, :cond_2

    iget v5, v7, Lcom/android/launcher3/aa;->tO:I

    iget v8, v6, Lcom/android/launcher3/CellLayout$LayoutParams;->tQ:I

    if-ne v5, v8, :cond_2

    iget v5, v7, Lcom/android/launcher3/aa;->spanX:I

    iget v8, v6, Lcom/android/launcher3/CellLayout$LayoutParams;->tS:I

    if-ne v5, v8, :cond_2

    iget v5, v7, Lcom/android/launcher3/aa;->spanY:I

    iget v8, v6, Lcom/android/launcher3/CellLayout$LayoutParams;->tT:I

    if-eq v5, v8, :cond_1

    goto :goto_2

    :cond_1
    const/4 v5, 0x0

    goto :goto_3

    :cond_2
    :goto_2
    const/4 v5, 0x1

    .line 2289
    :goto_3
    iget v8, v6, Lcom/android/launcher3/CellLayout$LayoutParams;->tP:I

    iput v8, v6, Lcom/android/launcher3/CellLayout$LayoutParams;->tN:I

    iput v8, v7, Lcom/android/launcher3/aa;->tN:I

    .line 2290
    iget v8, v6, Lcom/android/launcher3/CellLayout$LayoutParams;->tQ:I

    iput v8, v6, Lcom/android/launcher3/CellLayout$LayoutParams;->tO:I

    iput v8, v7, Lcom/android/launcher3/aa;->tO:I

    .line 2291
    iget v8, v6, Lcom/android/launcher3/CellLayout$LayoutParams;->tS:I

    iput v8, v7, Lcom/android/launcher3/aa;->spanX:I

    .line 2292
    iget v6, v6, Lcom/android/launcher3/CellLayout$LayoutParams;->tT:I

    iput v6, v7, Lcom/android/launcher3/aa;->spanY:I

    if-eqz v5, :cond_3

    .line 2295
    iget-object v5, v0, Lcom/android/launcher3/CellLayout;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v5}, Lcom/android/launcher3/Launcher;->jz()Lcom/android/launcher3/model/j;

    move-result-object v5

    int-to-long v8, v3

    iget v11, v7, Lcom/android/launcher3/aa;->tN:I

    iget v12, v7, Lcom/android/launcher3/aa;->tO:I

    iget v13, v7, Lcom/android/launcher3/aa;->spanX:I

    iget v10, v7, Lcom/android/launcher3/aa;->spanY:I

    move-object v6, v7

    move-wide v7, v8

    move/from16 v17, v10

    move-wide v9, v1

    move/from16 v18, v14

    move/from16 v14, v17

    invoke-virtual/range {v5 .. v14}, Lcom/android/launcher3/model/j;->a(Lcom/android/launcher3/aa;JJIIII)V

    goto :goto_4

    :cond_3
    move/from16 v18, v14

    :goto_4
    add-int/lit8 v14, v18, 0x1

    goto :goto_1

    :cond_4
    return-void
.end method

.method private setUseTempCoords(Z)V
    .locals 3

    .line 2303
    iget-object v0, p0, Lcom/android/launcher3/CellLayout;->sT:Lcom/android/launcher3/ShortcutAndWidgetContainer;

    invoke-virtual {v0}, Lcom/android/launcher3/ShortcutAndWidgetContainer;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    .line 2305
    iget-object v2, p0, Lcom/android/launcher3/CellLayout;->sT:Lcom/android/launcher3/ShortcutAndWidgetContainer;

    invoke-virtual {v2, v1}, Lcom/android/launcher3/ShortcutAndWidgetContainer;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    check-cast v2, Lcom/android/launcher3/CellLayout$LayoutParams;

    .line 2306
    iput-boolean p1, v2, Lcom/android/launcher3/CellLayout$LayoutParams;->tR:Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method


# virtual methods
.method public P(I)F
    .locals 2

    .line 3006
    invoke-virtual {p0}, Lcom/android/launcher3/CellLayout;->getX()F

    move-result v0

    invoke-virtual {p0}, Lcom/android/launcher3/CellLayout;->getMeasuredWidth()I

    move-result v1

    sub-int/2addr p1, v1

    div-int/lit8 p1, p1, 0x2

    int-to-float p1, p1

    sub-float/2addr v0, p1

    iget-object p1, p0, Lcom/android/launcher3/CellLayout;->pD:Lcom/android/launcher3/Launcher;

    .line 3007
    invoke-virtual {p1}, Lcom/android/launcher3/Launcher;->jt()Lcom/android/launcher3/Workspace;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/launcher3/Workspace;->getX()F

    move-result p1

    add-float/2addr v0, p1

    iput v0, p0, Lcom/android/launcher3/CellLayout;->tw:F

    return v0
.end method

.method public U(Z)V
    .locals 2

    .line 413
    iget-object v0, p0, Lcom/android/launcher3/CellLayout;->sT:Lcom/android/launcher3/ShortcutAndWidgetContainer;

    if-eqz p1, :cond_0

    const/4 p1, 0x2

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    sget-object v1, Lcom/android/launcher3/CellLayout;->tp:Landroid/graphics/Paint;

    invoke-virtual {v0, p1, v1}, Lcom/android/launcher3/ShortcutAndWidgetContainer;->setLayerType(ILandroid/graphics/Paint;)V

    return-void
.end method

.method public a(FF[I)F
    .locals 4

    const/4 v0, 0x0

    .line 882
    aget v1, p3, v0

    const/4 v2, 0x1

    aget p3, p3, v2

    iget-object v3, p0, Lcom/android/launcher3/CellLayout;->st:[I

    invoke-virtual {p0, v1, p3, v3}, Lcom/android/launcher3/CellLayout;->d(II[I)V

    .line 883
    iget-object p3, p0, Lcom/android/launcher3/CellLayout;->st:[I

    aget p3, p3, v0

    int-to-float p3, p3

    sub-float/2addr p1, p3

    float-to-double v0, p1

    iget-object p1, p0, Lcom/android/launcher3/CellLayout;->st:[I

    aget p1, p1, v2

    int-to-float p1, p1

    sub-float/2addr p2, p1

    float-to-double p1, p2

    invoke-static {v0, v1, p1, p2}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide p1

    double-to-float p1, p1

    return p1
.end method

.method a(IIIILandroid/graphics/Rect;)V
    .locals 3

    .line 874
    invoke-virtual {p0}, Lcom/android/launcher3/CellLayout;->getPaddingLeft()I

    move-result v0

    invoke-virtual {p0}, Lcom/android/launcher3/CellLayout;->getFixedPaddingLeft()I

    move-result v1

    add-int/2addr v0, v1

    .line 875
    invoke-virtual {p0}, Lcom/android/launcher3/CellLayout;->getPaddingTop()I

    move-result v1

    invoke-virtual {p0}, Lcom/android/launcher3/CellLayout;->getFixedPaddingTop()I

    move-result v2

    add-int/2addr v1, v2

    .line 876
    iget v2, p0, Lcom/android/launcher3/CellLayout;->sj:I

    mul-int p1, p1, v2

    add-int/2addr v0, p1

    .line 877
    iget p1, p0, Lcom/android/launcher3/CellLayout;->sk:I

    mul-int p2, p2, p1

    add-int/2addr v1, p2

    .line 878
    iget p1, p0, Lcom/android/launcher3/CellLayout;->sj:I

    mul-int p3, p3, p1

    add-int/2addr p3, v0

    iget p1, p0, Lcom/android/launcher3/CellLayout;->sk:I

    mul-int p4, p4, p1

    add-int/2addr p4, v1

    invoke-virtual {p5, v0, v1, p3, p4}, Landroid/graphics/Rect;->set(IIII)V

    return-void
.end method

.method a(IIII[I)V
    .locals 3

    .line 860
    invoke-virtual {p0}, Lcom/android/launcher3/CellLayout;->getPaddingLeft()I

    move-result v0

    invoke-virtual {p0}, Lcom/android/launcher3/CellLayout;->getFixedPaddingLeft()I

    move-result v1

    add-int/2addr v0, v1

    .line 861
    invoke-virtual {p0}, Lcom/android/launcher3/CellLayout;->getPaddingTop()I

    move-result v1

    invoke-virtual {p0}, Lcom/android/launcher3/CellLayout;->getFixedPaddingTop()I

    move-result v2

    add-int/2addr v1, v2

    .line 862
    iget v2, p0, Lcom/android/launcher3/CellLayout;->sj:I

    mul-int p1, p1, v2

    add-int/2addr v0, p1

    iget p1, p0, Lcom/android/launcher3/CellLayout;->sj:I

    mul-int p3, p3, p1

    div-int/lit8 p3, p3, 0x2

    add-int/2addr v0, p3

    const/4 p1, 0x0

    aput v0, p5, p1

    .line 863
    iget p1, p0, Lcom/android/launcher3/CellLayout;->sk:I

    mul-int p2, p2, p1

    add-int/2addr v1, p2

    iget p1, p0, Lcom/android/launcher3/CellLayout;->sk:I

    mul-int p4, p4, p1

    div-int/lit8 p4, p4, 0x2

    add-int/2addr v1, p4

    const/4 p1, 0x1

    aput v1, p5, p1

    return-void
.end method

.method public a(II[I)V
    .locals 3

    .line 798
    invoke-virtual {p0}, Lcom/android/launcher3/CellLayout;->getPaddingLeft()I

    move-result v0

    invoke-virtual {p0}, Lcom/android/launcher3/CellLayout;->getFixedPaddingLeft()I

    move-result v1

    add-int/2addr v0, v1

    .line 799
    invoke-virtual {p0}, Lcom/android/launcher3/CellLayout;->getPaddingTop()I

    move-result v1

    invoke-virtual {p0}, Lcom/android/launcher3/CellLayout;->getFixedPaddingTop()I

    move-result v2

    add-int/2addr v1, v2

    sub-int/2addr p1, v0

    .line 801
    iget v0, p0, Lcom/android/launcher3/CellLayout;->sj:I

    div-int/2addr p1, v0

    const/4 v0, 0x0

    aput p1, p3, v0

    sub-int/2addr p2, v1

    .line 802
    iget p1, p0, Lcom/android/launcher3/CellLayout;->sk:I

    div-int/2addr p2, p1

    const/4 p1, 0x1

    aput p2, p3, p1

    .line 804
    iget p2, p0, Lcom/android/launcher3/CellLayout;->sn:I

    .line 805
    iget v1, p0, Lcom/android/launcher3/CellLayout;->so:I

    .line 807
    aget v2, p3, v0

    if-gez v2, :cond_0

    aput v0, p3, v0

    .line 808
    :cond_0
    aget v2, p3, v0

    if-lt v2, p2, :cond_1

    sub-int/2addr p2, p1

    aput p2, p3, v0

    .line 809
    :cond_1
    aget p2, p3, p1

    if-gez p2, :cond_2

    aput v0, p3, p1

    .line 810
    :cond_2
    aget p2, p3, p1

    if-lt p2, v1, :cond_3

    sub-int/2addr v1, p1

    aput v1, p3, p1

    :cond_3
    return-void
.end method

.method public a(Landroid/view/View;)V
    .locals 2

    if-eqz p1, :cond_0

    .line 2699
    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Lcom/android/launcher3/CellLayout$LayoutParams;

    const/4 v1, 0x1

    .line 2700
    iput-boolean v1, v0, Lcom/android/launcher3/CellLayout$LayoutParams;->tX:Z

    .line 2701
    invoke-virtual {p1}, Landroid/view/View;->requestLayout()V

    .line 2702
    invoke-virtual {p0, p1}, Lcom/android/launcher3/CellLayout;->b(Landroid/view/View;)V

    :cond_0
    return-void
.end method

.method a(Landroid/view/View;Lcom/android/launcher3/graphics/DragPreviewProvider;IIIIZLcom/android/launcher3/m$a;)V
    .locals 14

    move-object v6, p0

    move-object v7, p1

    move-object/from16 v0, p2

    move/from16 v8, p3

    move/from16 v9, p4

    move-object/from16 v10, p8

    .line 1141
    iget-object v1, v6, Lcom/android/launcher3/CellLayout;->sR:[I

    const/4 v2, 0x0

    aget v1, v1, v2

    .line 1142
    iget-object v5, v6, Lcom/android/launcher3/CellLayout;->sR:[I

    const/4 v11, 0x1

    aget v5, v5, v11

    if-eqz v0, :cond_7

    .line 1144
    iget-object v12, v0, Lcom/android/launcher3/graphics/DragPreviewProvider;->generatedDragOutline:Landroid/graphics/Bitmap;

    if-nez v12, :cond_0

    goto/16 :goto_2

    .line 1148
    :cond_0
    iget-object v12, v0, Lcom/android/launcher3/graphics/DragPreviewProvider;->generatedDragOutline:Landroid/graphics/Bitmap;

    if-ne v8, v1, :cond_1

    if-eq v9, v5, :cond_6

    .line 1150
    :cond_1
    iget-object v0, v10, Lcom/android/launcher3/m$a;->wk:Lcom/android/launcher3/dragndrop/DragView;

    invoke-virtual {v0}, Lcom/android/launcher3/dragndrop/DragView;->getDragVisualizeOffset()Landroid/graphics/Point;

    move-result-object v0

    .line 1151
    iget-object v1, v10, Lcom/android/launcher3/m$a;->wk:Lcom/android/launcher3/dragndrop/DragView;

    invoke-virtual {v1}, Lcom/android/launcher3/dragndrop/DragView;->getDragRegion()Landroid/graphics/Rect;

    move-result-object v1

    .line 1153
    iget-object v5, v6, Lcom/android/launcher3/CellLayout;->sR:[I

    aput v8, v5, v2

    .line 1154
    iget-object v5, v6, Lcom/android/launcher3/CellLayout;->sR:[I

    aput v9, v5, v11

    .line 1156
    iget v5, v6, Lcom/android/launcher3/CellLayout;->sL:I

    .line 1157
    iget-object v13, v6, Lcom/android/launcher3/CellLayout;->sK:[Lcom/android/launcher3/x;

    aget-object v13, v13, v5

    invoke-virtual {v13}, Lcom/android/launcher3/x;->iN()V

    add-int/2addr v5, v11

    .line 1158
    iget-object v13, v6, Lcom/android/launcher3/CellLayout;->sI:[Landroid/graphics/Rect;

    array-length v13, v13

    rem-int/2addr v5, v13

    iput v5, v6, Lcom/android/launcher3/CellLayout;->sL:I

    .line 1159
    iget-object v5, v6, Lcom/android/launcher3/CellLayout;->sI:[Landroid/graphics/Rect;

    iget v13, v6, Lcom/android/launcher3/CellLayout;->sL:I

    aget-object v13, v5, v13

    if-eqz p7, :cond_2

    move-object v0, p0

    move/from16 v1, p3

    move/from16 v2, p4

    move/from16 v3, p5

    move/from16 v4, p6

    move-object v5, v13

    .line 1162
    invoke-virtual/range {v0 .. v5}, Lcom/android/launcher3/CellLayout;->b(IIIILandroid/graphics/Rect;)V

    .line 1163
    instance-of v0, v7, Lcom/android/launcher3/LauncherAppWidgetHostView;

    if-eqz v0, :cond_5

    .line 1164
    iget-object v0, v6, Lcom/android/launcher3/CellLayout;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->gT()Lcom/android/launcher3/k;

    move-result-object v0

    .line 1165
    iget-object v1, v0, Lcom/android/launcher3/k;->we:Landroid/graphics/PointF;

    iget v1, v1, Landroid/graphics/PointF;->x:F

    iget-object v0, v0, Lcom/android/launcher3/k;->we:Landroid/graphics/PointF;

    iget v0, v0, Landroid/graphics/PointF;->y:F

    invoke-static {v13, v1, v0}, Lcom/android/launcher3/bf;->a(Landroid/graphics/Rect;FF)F

    goto/16 :goto_1

    .line 1169
    :cond_2
    iget-object v5, v6, Lcom/android/launcher3/CellLayout;->st:[I

    .line 1170
    invoke-virtual {p0, v8, v9, v5}, Lcom/android/launcher3/CellLayout;->c(II[I)V

    .line 1172
    aget v2, v5, v2

    .line 1173
    aget v5, v5, v11

    if-eqz v7, :cond_3

    if-nez v0, :cond_3

    .line 1178
    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup$MarginLayoutParams;

    .line 1179
    iget v1, v0, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    add-int/2addr v2, v1

    .line 1180
    iget v0, v0, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    add-int/2addr v5, v0

    .line 1185
    iget v0, v6, Lcom/android/launcher3/CellLayout;->sk:I

    mul-int v0, v0, p6

    invoke-virtual {v12}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    sub-int/2addr v0, v1

    div-int/lit8 v0, v0, 0x2

    add-int/2addr v5, v0

    .line 1187
    iget v0, v6, Lcom/android/launcher3/CellLayout;->sj:I

    mul-int v0, v0, p5

    invoke-virtual {v12}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    sub-int/2addr v0, v1

    div-int/lit8 v0, v0, 0x2

    add-int/2addr v2, v0

    goto :goto_0

    :cond_3
    if-eqz v0, :cond_4

    if-eqz v1, :cond_4

    .line 1192
    iget v4, v0, Landroid/graphics/Point;->x:I

    iget v7, v6, Lcom/android/launcher3/CellLayout;->sj:I

    mul-int v7, v7, p5

    invoke-virtual {v1}, Landroid/graphics/Rect;->width()I

    move-result v1

    sub-int/2addr v7, v1

    div-int/lit8 v7, v7, 0x2

    add-int/2addr v4, v7

    add-int/2addr v2, v4

    .line 1193
    invoke-virtual {p0}, Lcom/android/launcher3/CellLayout;->getShortcutsAndWidgets()Lcom/android/launcher3/ShortcutAndWidgetContainer;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/launcher3/ShortcutAndWidgetContainer;->getCellContentHeight()I

    move-result v1

    const/4 v3, 0x0

    .line 1194
    iget v4, v6, Lcom/android/launcher3/CellLayout;->sk:I

    sub-int/2addr v4, v1

    int-to-float v1, v4

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v1, v4

    invoke-static {v3, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    float-to-int v1, v1

    .line 1195
    iget v0, v0, Landroid/graphics/Point;->y:I

    add-int/2addr v0, v1

    add-int/2addr v5, v0

    goto :goto_0

    .line 1198
    :cond_4
    iget v0, v6, Lcom/android/launcher3/CellLayout;->sj:I

    mul-int v0, v0, p5

    invoke-virtual {v12}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    sub-int/2addr v0, v1

    div-int/lit8 v0, v0, 0x2

    add-int/2addr v2, v0

    .line 1199
    iget v0, v6, Lcom/android/launcher3/CellLayout;->sk:I

    mul-int v0, v0, p6

    invoke-virtual {v12}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    sub-int/2addr v0, v1

    div-int/lit8 v0, v0, 0x2

    add-int/2addr v5, v0

    .line 1202
    :goto_0
    invoke-virtual {v12}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    add-int/2addr v0, v2

    invoke-virtual {v12}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    add-int/2addr v1, v5

    invoke-virtual {v13, v2, v5, v0, v1}, Landroid/graphics/Rect;->set(IIII)V

    :cond_5
    :goto_1
    const/high16 v0, 0x3f800000    # 1.0f

    .line 1205
    invoke-static {v13, v0}, Lcom/android/launcher3/bf;->a(Landroid/graphics/Rect;F)V

    .line 1206
    iget-object v0, v6, Lcom/android/launcher3/CellLayout;->sK:[Lcom/android/launcher3/x;

    iget v1, v6, Lcom/android/launcher3/CellLayout;->sL:I

    aget-object v0, v0, v1

    invoke-virtual {v0, v12}, Lcom/android/launcher3/x;->setTag(Ljava/lang/Object;)V

    .line 1207
    iget-object v0, v6, Lcom/android/launcher3/CellLayout;->sK:[Lcom/android/launcher3/x;

    iget v1, v6, Lcom/android/launcher3/CellLayout;->sL:I

    aget-object v0, v0, v1

    invoke-virtual {v0}, Lcom/android/launcher3/x;->iM()V

    .line 1209
    iget-object v0, v10, Lcom/android/launcher3/m$a;->wr:Lcom/android/launcher3/accessibility/c;

    if-eqz v0, :cond_6

    .line 1210
    iget-object v0, v10, Lcom/android/launcher3/m$a;->wr:Lcom/android/launcher3/accessibility/c;

    invoke-virtual {p0, v8, v9}, Lcom/android/launcher3/CellLayout;->j(II)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/launcher3/accessibility/c;->c(Ljava/lang/CharSequence;)V

    :cond_6
    return-void

    :cond_7
    :goto_2
    return-void
.end method

.method public a(Lcom/android/launcher3/folder/f;)V
    .locals 1

    .line 601
    iget-object v0, p0, Lcom/android/launcher3/CellLayout;->sx:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method a(IIIILandroid/view/View;[IZ)Z
    .locals 16

    move-object/from16 v11, p0

    move-object/from16 v12, p5

    move/from16 v13, p7

    const/4 v0, 0x2

    .line 2427
    new-array v6, v0, [I

    move-object/from16 v0, p0

    move/from16 v1, p1

    move/from16 v2, p2

    move/from16 v3, p3

    move/from16 v4, p4

    move-object v5, v6

    .line 2428
    invoke-virtual/range {v0 .. v5}, Lcom/android/launcher3/CellLayout;->a(IIII[I)V

    const/4 v14, 0x0

    .line 2431
    aget v1, v6, v14

    const/4 v15, 0x1

    aget v2, v6, v15

    new-instance v10, Lcom/android/launcher3/CellLayout$c;

    const/4 v0, 0x0

    invoke-direct {v10, v0}, Lcom/android/launcher3/CellLayout$c;-><init>(Lcom/android/launcher3/CellLayout$1;)V

    const/4 v9, 0x1

    move-object/from16 v0, p0

    move/from16 v5, p3

    move/from16 v6, p4

    move-object/from16 v7, p6

    move-object/from16 v8, p5

    invoke-direct/range {v0 .. v10}, Lcom/android/launcher3/CellLayout;->a(IIIIII[ILandroid/view/View;ZLcom/android/launcher3/CellLayout$c;)Lcom/android/launcher3/CellLayout$c;

    move-result-object v0

    .line 2434
    invoke-direct {v11, v15}, Lcom/android/launcher3/CellLayout;->setUseTempCoords(Z)V

    if-eqz v0, :cond_1

    .line 2435
    iget-boolean v1, v0, Lcom/android/launcher3/CellLayout$c;->tM:Z

    if-eqz v1, :cond_1

    .line 2439
    invoke-direct {v11, v0, v12}, Lcom/android/launcher3/CellLayout;->a(Lcom/android/launcher3/CellLayout$c;Landroid/view/View;)V

    .line 2440
    invoke-virtual {v11, v15}, Lcom/android/launcher3/CellLayout;->setItemPlacementDirty(Z)V

    .line 2441
    invoke-direct {v11, v0, v12, v13}, Lcom/android/launcher3/CellLayout;->a(Lcom/android/launcher3/CellLayout$c;Landroid/view/View;Z)V

    if-eqz v13, :cond_0

    .line 2444
    invoke-direct/range {p0 .. p0}, Lcom/android/launcher3/CellLayout;->hD()V

    .line 2445
    invoke-direct/range {p0 .. p0}, Lcom/android/launcher3/CellLayout;->hC()V

    .line 2446
    invoke-virtual {v11, v14}, Lcom/android/launcher3/CellLayout;->setItemPlacementDirty(Z)V

    goto :goto_0

    :cond_0
    const/16 v1, 0x96

    .line 2448
    invoke-direct {v11, v0, v12, v1, v15}, Lcom/android/launcher3/CellLayout;->a(Lcom/android/launcher3/CellLayout$c;Landroid/view/View;II)V

    .line 2451
    :goto_0
    iget-object v1, v11, Lcom/android/launcher3/CellLayout;->sT:Lcom/android/launcher3/ShortcutAndWidgetContainer;

    invoke-virtual {v1}, Lcom/android/launcher3/ShortcutAndWidgetContainer;->requestLayout()V

    .line 2453
    :cond_1
    iget-boolean v0, v0, Lcom/android/launcher3/CellLayout$c;->tM:Z

    return v0
.end method

.method public a(Landroid/view/View;IIIIZZ)Z
    .locals 23

    move-object/from16 v8, p0

    move-object/from16 v9, p1

    move/from16 v6, p2

    move/from16 v7, p3

    .line 1060
    invoke-virtual/range {p0 .. p0}, Lcom/android/launcher3/CellLayout;->getShortcutsAndWidgets()Lcom/android/launcher3/ShortcutAndWidgetContainer;

    move-result-object v11

    .line 1062
    invoke-virtual {v11, v9}, Lcom/android/launcher3/ShortcutAndWidgetContainer;->indexOfChild(Landroid/view/View;)I

    move-result v0

    const/4 v12, 0x0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_5

    .line 1063
    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    move-object v13, v0

    check-cast v13, Lcom/android/launcher3/CellLayout$LayoutParams;

    .line 1064
    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    move-object v14, v0

    check-cast v14, Lcom/android/launcher3/aa;

    .line 1067
    iget-object v0, v8, Lcom/android/launcher3/CellLayout;->sO:Landroid/util/ArrayMap;

    invoke-virtual {v0, v13}, Landroid/util/ArrayMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1068
    iget-object v0, v8, Lcom/android/launcher3/CellLayout;->sO:Landroid/util/ArrayMap;

    invoke-virtual {v0, v13}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/animation/Animator;

    invoke-virtual {v0}, Landroid/animation/Animator;->cancel()V

    .line 1069
    iget-object v0, v8, Lcom/android/launcher3/CellLayout;->sO:Landroid/util/ArrayMap;

    invoke-virtual {v0, v13}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1072
    :cond_0
    iget v15, v13, Lcom/android/launcher3/CellLayout$LayoutParams;->x:I

    .line 1073
    iget v5, v13, Lcom/android/launcher3/CellLayout$LayoutParams;->y:I

    if-eqz p7, :cond_2

    if-eqz p6, :cond_1

    .line 1075
    iget-object v0, v8, Lcom/android/launcher3/CellLayout;->su:Lcom/android/launcher3/util/h;

    goto :goto_0

    :cond_1
    iget-object v0, v8, Lcom/android/launcher3/CellLayout;->sv:Lcom/android/launcher3/util/h;

    .line 1076
    :goto_0
    iget v1, v13, Lcom/android/launcher3/CellLayout$LayoutParams;->tN:I

    iget v2, v13, Lcom/android/launcher3/CellLayout$LayoutParams;->tO:I

    iget v3, v13, Lcom/android/launcher3/CellLayout$LayoutParams;->tS:I

    iget v4, v13, Lcom/android/launcher3/CellLayout$LayoutParams;->tT:I

    const/16 v21, 0x0

    move-object/from16 v16, v0

    move/from16 v17, v1

    move/from16 v18, v2

    move/from16 v19, v3

    move/from16 v20, v4

    invoke-virtual/range {v16 .. v21}, Lcom/android/launcher3/util/h;->a(IIIIZ)V

    .line 1077
    iget v3, v13, Lcom/android/launcher3/CellLayout$LayoutParams;->tS:I

    iget v4, v13, Lcom/android/launcher3/CellLayout$LayoutParams;->tT:I

    const/16 v16, 0x1

    move/from16 v1, p2

    move/from16 v2, p3

    move/from16 v22, v5

    move/from16 v5, v16

    invoke-virtual/range {v0 .. v5}, Lcom/android/launcher3/util/h;->a(IIIIZ)V

    goto :goto_1

    :cond_2
    move/from16 v22, v5

    :goto_1
    const/4 v5, 0x1

    .line 1079
    iput-boolean v5, v13, Lcom/android/launcher3/CellLayout$LayoutParams;->tU:Z

    if-eqz p6, :cond_3

    .line 1081
    iput v6, v14, Lcom/android/launcher3/aa;->tN:I

    iput v6, v13, Lcom/android/launcher3/CellLayout$LayoutParams;->tN:I

    .line 1082
    iput v7, v14, Lcom/android/launcher3/aa;->tO:I

    iput v7, v13, Lcom/android/launcher3/CellLayout$LayoutParams;->tO:I

    goto :goto_2

    .line 1084
    :cond_3
    iput v6, v13, Lcom/android/launcher3/CellLayout$LayoutParams;->tP:I

    .line 1085
    iput v7, v13, Lcom/android/launcher3/CellLayout$LayoutParams;->tQ:I

    .line 1087
    :goto_2
    invoke-virtual {v11, v9}, Lcom/android/launcher3/ShortcutAndWidgetContainer;->setupLp(Landroid/view/View;)V

    .line 1088
    iput-boolean v12, v13, Lcom/android/launcher3/CellLayout$LayoutParams;->tU:Z

    .line 1089
    iget v4, v13, Lcom/android/launcher3/CellLayout$LayoutParams;->x:I

    .line 1090
    iget v6, v13, Lcom/android/launcher3/CellLayout$LayoutParams;->y:I

    .line 1092
    iput v15, v13, Lcom/android/launcher3/CellLayout$LayoutParams;->x:I

    move/from16 v7, v22

    .line 1093
    iput v7, v13, Lcom/android/launcher3/CellLayout$LayoutParams;->y:I

    if-ne v15, v4, :cond_4

    if-ne v7, v6, :cond_4

    .line 1097
    iput-boolean v5, v13, Lcom/android/launcher3/CellLayout$LayoutParams;->tU:Z

    return v5

    :cond_4
    const/4 v0, 0x2

    .line 1101
    new-array v0, v0, [F

    fill-array-data v0, :array_0

    invoke-static {v0}, Lcom/android/launcher3/ac;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v10

    move/from16 v0, p4

    int-to-long v0, v0

    .line 1102
    invoke-virtual {v10, v0, v1}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 1103
    iget-object v0, v8, Lcom/android/launcher3/CellLayout;->sO:Landroid/util/ArrayMap;

    invoke-virtual {v0, v13, v10}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1105
    new-instance v11, Lcom/android/launcher3/CellLayout$3;

    move-object v0, v11

    move-object/from16 v1, p0

    move-object v2, v13

    move v3, v15

    const/4 v12, 0x1

    move v5, v7

    move-object/from16 v7, p1

    invoke-direct/range {v0 .. v7}, Lcom/android/launcher3/CellLayout$3;-><init>(Lcom/android/launcher3/CellLayout;Lcom/android/launcher3/CellLayout$LayoutParams;IIIILandroid/view/View;)V

    invoke-virtual {v10, v11}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 1114
    new-instance v0, Lcom/android/launcher3/CellLayout$4;

    invoke-direct {v0, v8, v13, v9}, Lcom/android/launcher3/CellLayout$4;-><init>(Lcom/android/launcher3/CellLayout;Lcom/android/launcher3/CellLayout$LayoutParams;Landroid/view/View;)V

    invoke-virtual {v10, v0}, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    move/from16 v0, p5

    int-to-long v0, v0

    .line 1132
    invoke-virtual {v10, v0, v1}, Landroid/animation/ValueAnimator;->setStartDelay(J)V

    .line 1133
    invoke-virtual {v10}, Landroid/animation/ValueAnimator;->start()V

    return v12

    :cond_5
    return v12

    nop

    :array_0
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method public a(Landroid/view/View;IILcom/android/launcher3/CellLayout$LayoutParams;Z)Z
    .locals 4

    .line 713
    instance-of v0, p1, Lcom/android/launcher3/BubbleTextView;

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_1

    .line 714
    move-object v0, p1

    check-cast v0, Lcom/android/launcher3/BubbleTextView;

    .line 715
    iget v3, p0, Lcom/android/launcher3/CellLayout;->sY:I

    if-eq v3, v2, :cond_0

    const/4 v3, 0x1

    goto :goto_0

    :cond_0
    const/4 v3, 0x0

    :goto_0
    invoke-virtual {v0, v3}, Lcom/android/launcher3/BubbleTextView;->setTextVisibility(Z)V

    :cond_1
    const/high16 v0, 0x3f800000    # 1.0f

    .line 718
    invoke-virtual {p1, v0}, Landroid/view/View;->setScaleX(F)V

    .line 719
    invoke-virtual {p1, v0}, Landroid/view/View;->setScaleY(F)V

    .line 723
    iget v0, p4, Lcom/android/launcher3/CellLayout$LayoutParams;->tN:I

    if-ltz v0, :cond_5

    iget v0, p4, Lcom/android/launcher3/CellLayout$LayoutParams;->tN:I

    iget v3, p0, Lcom/android/launcher3/CellLayout;->sn:I

    sub-int/2addr v3, v2

    if-gt v0, v3, :cond_5

    iget v0, p4, Lcom/android/launcher3/CellLayout$LayoutParams;->tO:I

    if-ltz v0, :cond_5

    iget v0, p4, Lcom/android/launcher3/CellLayout$LayoutParams;->tO:I

    iget v3, p0, Lcom/android/launcher3/CellLayout;->so:I

    sub-int/2addr v3, v2

    if-gt v0, v3, :cond_5

    .line 726
    iget v0, p4, Lcom/android/launcher3/CellLayout$LayoutParams;->tS:I

    if-gez v0, :cond_2

    iget v0, p0, Lcom/android/launcher3/CellLayout;->sn:I

    iput v0, p4, Lcom/android/launcher3/CellLayout$LayoutParams;->tS:I

    .line 727
    :cond_2
    iget v0, p4, Lcom/android/launcher3/CellLayout$LayoutParams;->tT:I

    if-gez v0, :cond_3

    iget v0, p0, Lcom/android/launcher3/CellLayout;->so:I

    iput v0, p4, Lcom/android/launcher3/CellLayout$LayoutParams;->tT:I

    .line 729
    :cond_3
    invoke-virtual {p1, p3}, Landroid/view/View;->setId(I)V

    .line 733
    iget-object p3, p0, Lcom/android/launcher3/CellLayout;->sT:Lcom/android/launcher3/ShortcutAndWidgetContainer;

    invoke-virtual {p3, p1, p2, p4}, Lcom/android/launcher3/ShortcutAndWidgetContainer;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    if-eqz p5, :cond_4

    .line 735
    invoke-virtual {p0, p1}, Lcom/android/launcher3/CellLayout;->b(Landroid/view/View;)V

    :cond_4
    return v2

    :cond_5
    return v1
.end method

.method public a(Lcom/android/launcher3/aa;)Z
    .locals 18

    move-object/from16 v11, p0

    move-object/from16 v12, p1

    const/4 v0, 0x2

    .line 2967
    new-array v13, v0, [I

    const/4 v14, 0x0

    const/4 v15, 0x0

    .line 2969
    :goto_0
    invoke-virtual/range {p0 .. p0}, Lcom/android/launcher3/CellLayout;->getCountX()I

    move-result v0

    if-ge v15, v0, :cond_2

    const/4 v10, 0x0

    .line 2970
    :goto_1
    invoke-virtual/range {p0 .. p0}, Lcom/android/launcher3/CellLayout;->getCountY()I

    move-result v0

    if-ge v10, v0, :cond_1

    .line 2971
    invoke-virtual {v11, v15, v10, v13}, Lcom/android/launcher3/CellLayout;->c(II[I)V

    .line 2972
    aget v1, v13, v14

    const/16 v16, 0x1

    aget v2, v13, v16

    iget v3, v12, Lcom/android/launcher3/aa;->zf:I

    iget v4, v12, Lcom/android/launcher3/aa;->zg:I

    iget v5, v12, Lcom/android/launcher3/aa;->spanX:I

    iget v6, v12, Lcom/android/launcher3/aa;->spanY:I

    iget-object v7, v11, Lcom/android/launcher3/CellLayout;->pM:[I

    const/4 v8, 0x0

    const/4 v9, 0x1

    new-instance v0, Lcom/android/launcher3/CellLayout$c;

    const/4 v14, 0x0

    invoke-direct {v0, v14}, Lcom/android/launcher3/CellLayout$c;-><init>(Lcom/android/launcher3/CellLayout$1;)V

    move-object v14, v0

    move-object/from16 v0, p0

    move/from16 v17, v10

    move-object v10, v14

    invoke-direct/range {v0 .. v10}, Lcom/android/launcher3/CellLayout;->a(IIIIII[ILandroid/view/View;ZLcom/android/launcher3/CellLayout$c;)Lcom/android/launcher3/CellLayout$c;

    move-result-object v0

    iget-boolean v0, v0, Lcom/android/launcher3/CellLayout$c;->tM:Z

    if-eqz v0, :cond_0

    return v16

    :cond_0
    add-int/lit8 v10, v17, 0x1

    const/4 v14, 0x0

    goto :goto_1

    :cond_1
    add-int/lit8 v15, v15, 0x1

    const/4 v14, 0x0

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    return v0
.end method

.method public a([III)Z
    .locals 1

    if-nez p1, :cond_0

    const/4 p1, 0x2

    .line 2646
    new-array p1, p1, [I

    .line 2648
    :cond_0
    iget-object v0, p0, Lcom/android/launcher3/CellLayout;->su:Lcom/android/launcher3/util/h;

    invoke-virtual {v0, p1, p2, p3}, Lcom/android/launcher3/util/h;->b([III)Z

    move-result p1

    return p1
.end method

.method a(IIIIIILandroid/view/View;[I[II)[I
    .locals 19

    move-object/from16 v11, p0

    move-object/from16 v12, p7

    move/from16 v13, p10

    move-object/from16 v0, p0

    move/from16 v1, p1

    move/from16 v2, p2

    move/from16 v3, p5

    move/from16 v4, p6

    move-object/from16 v5, p8

    .line 2459
    invoke-virtual/range {v0 .. v5}, Lcom/android/launcher3/CellLayout;->b(IIII[I)[I

    move-result-object v14

    const/4 v15, 0x2

    if-nez p9, :cond_0

    .line 2462
    new-array v0, v15, [I

    move-object/from16 v16, v0

    goto :goto_0

    :cond_0
    move-object/from16 v16, p9

    :goto_0
    const/4 v10, 0x3

    const/4 v9, 0x1

    const/4 v8, 0x0

    if-eq v13, v15, :cond_1

    if-eq v13, v10, :cond_1

    const/4 v0, 0x4

    if-ne v13, v0, :cond_3

    .line 2468
    :cond_1
    iget-object v0, v11, Lcom/android/launcher3/CellLayout;->tn:[I

    aget v0, v0, v8

    const/16 v1, -0x64

    if-eq v0, v1, :cond_3

    .line 2470
    iget-object v0, v11, Lcom/android/launcher3/CellLayout;->pM:[I

    iget-object v2, v11, Lcom/android/launcher3/CellLayout;->tn:[I

    aget v2, v2, v8

    aput v2, v0, v8

    .line 2471
    iget-object v0, v11, Lcom/android/launcher3/CellLayout;->pM:[I

    iget-object v2, v11, Lcom/android/launcher3/CellLayout;->tn:[I

    aget v2, v2, v9

    aput v2, v0, v9

    if-eq v13, v15, :cond_2

    if-ne v13, v10, :cond_4

    .line 2474
    :cond_2
    iget-object v0, v11, Lcom/android/launcher3/CellLayout;->tn:[I

    aput v1, v0, v8

    .line 2475
    iget-object v0, v11, Lcom/android/launcher3/CellLayout;->tn:[I

    aput v1, v0, v9

    goto :goto_1

    .line 2478
    :cond_3
    iget-object v6, v11, Lcom/android/launcher3/CellLayout;->pM:[I

    move-object/from16 v0, p0

    move/from16 v1, p1

    move/from16 v2, p2

    move/from16 v3, p5

    move/from16 v4, p6

    move-object/from16 v5, p7

    invoke-direct/range {v0 .. v6}, Lcom/android/launcher3/CellLayout;->a(IIIILandroid/view/View;[I)V

    .line 2479
    iget-object v0, v11, Lcom/android/launcher3/CellLayout;->tn:[I

    iget-object v1, v11, Lcom/android/launcher3/CellLayout;->pM:[I

    aget v1, v1, v8

    aput v1, v0, v8

    .line 2480
    iget-object v0, v11, Lcom/android/launcher3/CellLayout;->tn:[I

    iget-object v1, v11, Lcom/android/launcher3/CellLayout;->pM:[I

    aget v1, v1, v9

    aput v1, v0, v9

    .line 2484
    :cond_4
    :goto_1
    iget-object v7, v11, Lcom/android/launcher3/CellLayout;->pM:[I

    const/16 v17, 0x1

    new-instance v6, Lcom/android/launcher3/CellLayout$c;

    const/4 v5, 0x0

    invoke-direct {v6, v5}, Lcom/android/launcher3/CellLayout$c;-><init>(Lcom/android/launcher3/CellLayout$1;)V

    move-object/from16 v0, p0

    move/from16 v1, p1

    move/from16 v2, p2

    move/from16 v3, p3

    move/from16 v4, p4

    move-object v15, v5

    move/from16 v5, p5

    move-object/from16 v18, v6

    move/from16 v6, p6

    move-object/from16 v8, p7

    move/from16 v9, v17

    move-object/from16 v10, v18

    invoke-direct/range {v0 .. v10}, Lcom/android/launcher3/CellLayout;->a(IIIIII[ILandroid/view/View;ZLcom/android/launcher3/CellLayout$c;)Lcom/android/launcher3/CellLayout$c;

    move-result-object v9

    .line 2488
    new-instance v8, Lcom/android/launcher3/CellLayout$c;

    invoke-direct {v8, v15}, Lcom/android/launcher3/CellLayout$c;-><init>(Lcom/android/launcher3/CellLayout$1;)V

    move-object/from16 v7, p7

    invoke-direct/range {v0 .. v8}, Lcom/android/launcher3/CellLayout;->a(IIIIIILandroid/view/View;Lcom/android/launcher3/CellLayout$c;)Lcom/android/launcher3/CellLayout$c;

    move-result-object v5

    .line 2495
    iget-boolean v0, v9, Lcom/android/launcher3/CellLayout$c;->tM:Z

    if-eqz v0, :cond_5

    invoke-virtual {v9}, Lcom/android/launcher3/CellLayout$c;->hJ()I

    move-result v0

    invoke-virtual {v5}, Lcom/android/launcher3/CellLayout$c;->hJ()I

    move-result v1

    if-lt v0, v1, :cond_5

    move-object v5, v9

    goto :goto_2

    .line 2497
    :cond_5
    iget-boolean v0, v5, Lcom/android/launcher3/CellLayout$c;->tM:Z

    if-eqz v0, :cond_6

    goto :goto_2

    :cond_6
    move-object v5, v15

    :goto_2
    const/4 v0, -0x1

    if-nez v13, :cond_8

    if-eqz v5, :cond_7

    const/4 v1, 0x0

    .line 2503
    invoke-direct {v11, v5, v12, v1, v1}, Lcom/android/launcher3/CellLayout;->a(Lcom/android/launcher3/CellLayout$c;Landroid/view/View;II)V

    .line 2505
    iget v0, v5, Lcom/android/launcher3/CellLayout$c;->tN:I

    aput v0, v14, v1

    .line 2506
    iget v0, v5, Lcom/android/launcher3/CellLayout$c;->tO:I

    const/4 v2, 0x1

    aput v0, v14, v2

    .line 2507
    iget v0, v5, Lcom/android/launcher3/CellLayout$c;->spanX:I

    aput v0, v16, v1

    .line 2508
    iget v0, v5, Lcom/android/launcher3/CellLayout$c;->spanY:I

    aput v0, v16, v2

    goto :goto_3

    :cond_7
    const/4 v1, 0x0

    const/4 v2, 0x1

    .line 2510
    aput v0, v16, v2

    aput v0, v16, v1

    aput v0, v14, v2

    aput v0, v14, v1

    :goto_3
    return-object v14

    :cond_8
    const/4 v1, 0x0

    const/4 v2, 0x1

    .line 2517
    invoke-direct {v11, v2}, Lcom/android/launcher3/CellLayout;->setUseTempCoords(Z)V

    if-eqz v5, :cond_f

    .line 2521
    iget v0, v5, Lcom/android/launcher3/CellLayout$c;->tN:I

    aput v0, v14, v1

    .line 2522
    iget v0, v5, Lcom/android/launcher3/CellLayout$c;->tO:I

    aput v0, v14, v2

    .line 2523
    iget v0, v5, Lcom/android/launcher3/CellLayout$c;->spanX:I

    aput v0, v16, v1

    .line 2524
    iget v0, v5, Lcom/android/launcher3/CellLayout$c;->spanY:I

    aput v0, v16, v2

    if-eq v13, v2, :cond_9

    const/4 v0, 0x2

    if-eq v13, v0, :cond_a

    const/4 v3, 0x3

    if-ne v13, v3, :cond_e

    goto :goto_4

    :cond_9
    const/4 v0, 0x2

    :cond_a
    const/4 v3, 0x3

    .line 2531
    :goto_4
    invoke-direct {v11, v5, v12}, Lcom/android/launcher3/CellLayout;->a(Lcom/android/launcher3/CellLayout$c;Landroid/view/View;)V

    .line 2533
    invoke-virtual {v11, v2}, Lcom/android/launcher3/CellLayout;->setItemPlacementDirty(Z)V

    if-ne v13, v0, :cond_b

    const/4 v4, 0x1

    goto :goto_5

    :cond_b
    const/4 v4, 0x0

    .line 2534
    :goto_5
    invoke-direct {v11, v5, v12, v4}, Lcom/android/launcher3/CellLayout;->a(Lcom/android/launcher3/CellLayout$c;Landroid/view/View;Z)V

    if-eq v13, v0, :cond_d

    if-ne v13, v3, :cond_c

    goto :goto_6

    :cond_c
    const/16 v0, 0x96

    .line 2542
    invoke-direct {v11, v5, v12, v0, v2}, Lcom/android/launcher3/CellLayout;->a(Lcom/android/launcher3/CellLayout$c;Landroid/view/View;II)V

    goto :goto_7

    .line 2538
    :cond_d
    :goto_6
    invoke-direct/range {p0 .. p0}, Lcom/android/launcher3/CellLayout;->hD()V

    .line 2539
    invoke-direct/range {p0 .. p0}, Lcom/android/launcher3/CellLayout;->hC()V

    .line 2540
    invoke-virtual {v11, v1}, Lcom/android/launcher3/CellLayout;->setItemPlacementDirty(Z)V

    :cond_e
    :goto_7
    const/4 v0, 0x2

    goto :goto_8

    .line 2548
    :cond_f
    aput v0, v16, v2

    aput v0, v16, v1

    aput v0, v14, v2

    aput v0, v14, v1

    const/4 v0, 0x2

    const/4 v2, 0x0

    :goto_8
    if-eq v13, v0, :cond_10

    if-nez v2, :cond_11

    .line 2552
    :cond_10
    invoke-direct {v11, v1}, Lcom/android/launcher3/CellLayout;->setUseTempCoords(Z)V

    .line 2555
    :cond_11
    iget-object v0, v11, Lcom/android/launcher3/CellLayout;->sT:Lcom/android/launcher3/ShortcutAndWidgetContainer;

    invoke-virtual {v0}, Lcom/android/launcher3/ShortcutAndWidgetContainer;->requestLayout()V

    return-object v14
.end method

.method a(IIIIII[I[I)[I
    .locals 10

    const/4 v7, 0x1

    move-object v0, p0

    move v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move v5, p5

    move/from16 v6, p6

    move-object/from16 v8, p7

    move-object/from16 v9, p8

    .line 1248
    invoke-direct/range {v0 .. v9}, Lcom/android/launcher3/CellLayout;->a(IIIIIIZ[I[I)[I

    move-result-object v0

    return-object v0
.end method

.method public b(IIIILandroid/graphics/Rect;)V
    .locals 5

    .line 2716
    iget v0, p0, Lcom/android/launcher3/CellLayout;->sj:I

    .line 2717
    iget v1, p0, Lcom/android/launcher3/CellLayout;->sk:I

    .line 2719
    invoke-virtual {p0}, Lcom/android/launcher3/CellLayout;->getPaddingLeft()I

    move-result v2

    invoke-virtual {p0}, Lcom/android/launcher3/CellLayout;->getFixedPaddingLeft()I

    move-result v3

    add-int/2addr v2, v3

    .line 2720
    invoke-virtual {p0}, Lcom/android/launcher3/CellLayout;->getPaddingTop()I

    move-result v3

    invoke-virtual {p0}, Lcom/android/launcher3/CellLayout;->getFixedPaddingTop()I

    move-result v4

    add-int/2addr v3, v4

    mul-int p3, p3, v0

    mul-int p4, p4, v1

    mul-int p1, p1, v0

    add-int/2addr v2, p1

    mul-int p2, p2, v1

    add-int/2addr v3, p2

    add-int/2addr p3, v2

    add-int/2addr p4, v3

    .line 2727
    invoke-virtual {p5, v2, v3, p3, p4}, Landroid/graphics/Rect;->set(IIII)V

    return-void
.end method

.method b(II[I)V
    .locals 1

    .line 820
    iget v0, p0, Lcom/android/launcher3/CellLayout;->sj:I

    div-int/lit8 v0, v0, 0x2

    add-int/2addr p1, v0

    iget v0, p0, Lcom/android/launcher3/CellLayout;->sk:I

    div-int/lit8 v0, v0, 0x2

    add-int/2addr p2, v0

    invoke-virtual {p0, p1, p2, p3}, Lcom/android/launcher3/CellLayout;->a(II[I)V

    return-void
.end method

.method public b(Landroid/util/SparseArray;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/util/SparseArray<",
            "Landroid/os/Parcelable;",
            ">;)V"
        }
    .end annotation

    .line 630
    :try_start_0
    invoke-virtual {p0, p1}, Lcom/android/launcher3/CellLayout;->dispatchRestoreInstanceState(Landroid/util/SparseArray;)V
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    const-string v0, "CellLayout"

    const-string v1, "Ignoring an error while restoring a view instance state"

    .line 636
    invoke-static {v0, v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_0
    return-void
.end method

.method public b(Landroid/view/View;)V
    .locals 6

    if-eqz p1, :cond_1

    .line 2731
    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    iget-object v1, p0, Lcom/android/launcher3/CellLayout;->sT:Lcom/android/launcher3/ShortcutAndWidgetContainer;

    if-eq v0, v1, :cond_0

    goto :goto_0

    .line 2732
    :cond_0
    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    check-cast p1, Lcom/android/launcher3/CellLayout$LayoutParams;

    .line 2733
    iget-object v0, p0, Lcom/android/launcher3/CellLayout;->su:Lcom/android/launcher3/util/h;

    iget v1, p1, Lcom/android/launcher3/CellLayout$LayoutParams;->tN:I

    iget v2, p1, Lcom/android/launcher3/CellLayout$LayoutParams;->tO:I

    iget v3, p1, Lcom/android/launcher3/CellLayout$LayoutParams;->tS:I

    iget v4, p1, Lcom/android/launcher3/CellLayout$LayoutParams;->tT:I

    const/4 v5, 0x1

    invoke-virtual/range {v0 .. v5}, Lcom/android/launcher3/util/h;->a(IIIIZ)V

    return-void

    :cond_1
    :goto_0
    return-void
.end method

.method public b(Lcom/android/launcher3/folder/f;)V
    .locals 1

    .line 604
    iget-object v0, p0, Lcom/android/launcher3/CellLayout;->sx:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method public b(IIII)Z
    .locals 1

    .line 2983
    iget-object v0, p0, Lcom/android/launcher3/CellLayout;->su:Lcom/android/launcher3/util/h;

    invoke-virtual {v0, p1, p2, p3, p4}, Lcom/android/launcher3/util/h;->b(IIII)Z

    move-result p1

    return p1
.end method

.method b(IIIILandroid/view/View;[I)Z
    .locals 8

    move-object v0, p0

    move v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move-object v5, p6

    .line 2401
    invoke-virtual/range {v0 .. v5}, Lcom/android/launcher3/CellLayout;->b(IIII[I)[I

    move-result-object p1

    const/4 p2, 0x0

    .line 2402
    aget v1, p1, p2

    const/4 p2, 0x1

    aget v2, p1, p2

    iget-object v7, p0, Lcom/android/launcher3/CellLayout;->tl:Ljava/util/ArrayList;

    const/4 v6, 0x0

    move-object v5, p5

    invoke-direct/range {v0 .. v7}, Lcom/android/launcher3/CellLayout;->a(IIIILandroid/view/View;Landroid/graphics/Rect;Ljava/util/ArrayList;)V

    .line 2404
    iget-object p1, p0, Lcom/android/launcher3/CellLayout;->tl:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p1

    xor-int/2addr p1, p2

    return p1
.end method

.method public b(IIII[I)[I
    .locals 10

    const/4 v7, 0x0

    const/4 v9, 0x0

    move-object v0, p0

    move v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move v5, p3

    move v6, p4

    move-object v8, p5

    .line 2624
    invoke-direct/range {v0 .. v9}, Lcom/android/launcher3/CellLayout;->a(IIIIIIZ[I[I)[I

    move-result-object p1

    return-object p1
.end method

.method c(II[I)V
    .locals 3

    .line 832
    invoke-virtual {p0}, Lcom/android/launcher3/CellLayout;->getPaddingLeft()I

    move-result v0

    invoke-virtual {p0}, Lcom/android/launcher3/CellLayout;->getFixedPaddingLeft()I

    move-result v1

    add-int/2addr v0, v1

    .line 833
    invoke-virtual {p0}, Lcom/android/launcher3/CellLayout;->getPaddingTop()I

    move-result v1

    invoke-virtual {p0}, Lcom/android/launcher3/CellLayout;->getFixedPaddingTop()I

    move-result v2

    add-int/2addr v1, v2

    .line 835
    iget v2, p0, Lcom/android/launcher3/CellLayout;->sj:I

    mul-int p1, p1, v2

    add-int/2addr v0, p1

    const/4 p1, 0x0

    aput v0, p3, p1

    .line 836
    iget p1, p0, Lcom/android/launcher3/CellLayout;->sk:I

    mul-int p2, p2, p1

    add-int/2addr v1, p2

    const/4 p1, 0x1

    aput v1, p3, p1

    return-void
.end method

.method public c(Landroid/view/View;)V
    .locals 6

    if-eqz p1, :cond_1

    .line 2737
    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    iget-object v1, p0, Lcom/android/launcher3/CellLayout;->sT:Lcom/android/launcher3/ShortcutAndWidgetContainer;

    if-eq v0, v1, :cond_0

    goto :goto_0

    .line 2738
    :cond_0
    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    check-cast p1, Lcom/android/launcher3/CellLayout$LayoutParams;

    .line 2739
    iget-object v0, p0, Lcom/android/launcher3/CellLayout;->su:Lcom/android/launcher3/util/h;

    iget v1, p1, Lcom/android/launcher3/CellLayout$LayoutParams;->tN:I

    iget v2, p1, Lcom/android/launcher3/CellLayout$LayoutParams;->tO:I

    iget v3, p1, Lcom/android/launcher3/CellLayout$LayoutParams;->tS:I

    iget v4, p1, Lcom/android/launcher3/CellLayout$LayoutParams;->tT:I

    const/4 v5, 0x0

    invoke-virtual/range {v0 .. v5}, Lcom/android/launcher3/util/h;->a(IIIIZ)V

    return-void

    :cond_1
    :goto_0
    return-void
.end method

.method public cancelLongPress()V
    .locals 3

    .line 642
    invoke-super {p0}, Landroid/view/ViewGroup;->cancelLongPress()V

    .line 645
    invoke-virtual {p0}, Lcom/android/launcher3/CellLayout;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    .line 647
    invoke-virtual {p0, v1}, Lcom/android/launcher3/CellLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 648
    invoke-virtual {v2}, Landroid/view/View;->cancelLongPress()V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method protected checkLayoutParams(Landroid/view/ViewGroup$LayoutParams;)Z
    .locals 0

    .line 2765
    instance-of p1, p1, Lcom/android/launcher3/CellLayout$LayoutParams;

    return p1
.end method

.method d(II[I)V
    .locals 6

    const/4 v3, 0x1

    const/4 v4, 0x1

    move-object v0, p0

    move v1, p1

    move v2, p2

    move-object v5, p3

    .line 848
    invoke-virtual/range {v0 .. v5}, Lcom/android/launcher3/CellLayout;->a(IIII[I)V

    return-void
.end method

.method public d(ZI)V
    .locals 2

    .line 349
    iput-boolean p1, p0, Lcom/android/launcher3/CellLayout;->tt:Z

    const/4 v0, 0x2

    const/4 v1, 0x1

    if-nez p1, :cond_0

    const/4 p1, 0x0

    .line 351
    invoke-static {p0, p1}, Landroid/support/v4/view/ViewCompat;->setAccessibilityDelegate(Landroid/view/View;Landroid/support/v4/view/AccessibilityDelegateCompat;)V

    .line 352
    invoke-virtual {p0, v0}, Lcom/android/launcher3/CellLayout;->setImportantForAccessibility(I)V

    .line 353
    invoke-virtual {p0}, Lcom/android/launcher3/CellLayout;->getShortcutsAndWidgets()Lcom/android/launcher3/ShortcutAndWidgetContainer;

    move-result-object p1

    invoke-virtual {p1, v0}, Lcom/android/launcher3/ShortcutAndWidgetContainer;->setImportantForAccessibility(I)V

    .line 354
    iget-object p1, p0, Lcom/android/launcher3/CellLayout;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {p0, p1}, Lcom/android/launcher3/CellLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    goto :goto_1

    :cond_0
    if-ne p2, v0, :cond_1

    .line 356
    iget-object p1, p0, Lcom/android/launcher3/CellLayout;->tq:Lcom/android/launcher3/accessibility/b;

    instance-of p1, p1, Lcom/android/launcher3/accessibility/h;

    if-nez p1, :cond_1

    .line 358
    new-instance p1, Lcom/android/launcher3/accessibility/h;

    invoke-direct {p1, p0}, Lcom/android/launcher3/accessibility/h;-><init>(Lcom/android/launcher3/CellLayout;)V

    iput-object p1, p0, Lcom/android/launcher3/CellLayout;->tq:Lcom/android/launcher3/accessibility/b;

    goto :goto_0

    :cond_1
    if-ne p2, v1, :cond_2

    .line 359
    iget-object p1, p0, Lcom/android/launcher3/CellLayout;->tq:Lcom/android/launcher3/accessibility/b;

    instance-of p1, p1, Lcom/android/launcher3/accessibility/d;

    if-nez p1, :cond_2

    .line 361
    new-instance p1, Lcom/android/launcher3/accessibility/d;

    invoke-direct {p1, p0}, Lcom/android/launcher3/accessibility/d;-><init>(Lcom/android/launcher3/CellLayout;)V

    iput-object p1, p0, Lcom/android/launcher3/CellLayout;->tq:Lcom/android/launcher3/accessibility/b;

    .line 363
    :cond_2
    :goto_0
    iget-object p1, p0, Lcom/android/launcher3/CellLayout;->tq:Lcom/android/launcher3/accessibility/b;

    invoke-static {p0, p1}, Landroid/support/v4/view/ViewCompat;->setAccessibilityDelegate(Landroid/view/View;Landroid/support/v4/view/AccessibilityDelegateCompat;)V

    .line 364
    invoke-virtual {p0, v1}, Lcom/android/launcher3/CellLayout;->setImportantForAccessibility(I)V

    .line 365
    invoke-virtual {p0}, Lcom/android/launcher3/CellLayout;->getShortcutsAndWidgets()Lcom/android/launcher3/ShortcutAndWidgetContainer;

    move-result-object p1

    invoke-virtual {p1, v1}, Lcom/android/launcher3/ShortcutAndWidgetContainer;->setImportantForAccessibility(I)V

    .line 366
    iget-object p1, p0, Lcom/android/launcher3/CellLayout;->tq:Lcom/android/launcher3/accessibility/b;

    invoke-virtual {p0, p1}, Lcom/android/launcher3/CellLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 370
    :goto_1
    invoke-virtual {p0}, Lcom/android/launcher3/CellLayout;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    if-eqz p1, :cond_3

    .line 371
    invoke-virtual {p0}, Lcom/android/launcher3/CellLayout;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    invoke-interface {p1, p0, p0, v1}, Landroid/view/ViewParent;->notifySubtreeAccessibilityStateChanged(Landroid/view/View;Landroid/view/View;I)V

    :cond_3
    return-void
.end method

.method protected dispatchDraw(Landroid/graphics/Canvas;)V
    .locals 6

    .line 586
    invoke-super {p0, p1}, Landroid/view/ViewGroup;->dispatchDraw(Landroid/graphics/Canvas;)V

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 588
    :goto_0
    iget-object v2, p0, Lcom/android/launcher3/CellLayout;->sx:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 589
    iget-object v2, p0, Lcom/android/launcher3/CellLayout;->sx:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/launcher3/folder/f;

    .line 590
    invoke-virtual {v2}, Lcom/android/launcher3/folder/f;->qD()Z

    move-result v3

    if-eqz v3, :cond_0

    .line 591
    iget v3, v2, Lcom/android/launcher3/folder/f;->aaM:I

    iget v4, v2, Lcom/android/launcher3/folder/f;->aaN:I

    iget-object v5, p0, Lcom/android/launcher3/CellLayout;->mTempLocation:[I

    invoke-virtual {p0, v3, v4, v5}, Lcom/android/launcher3/CellLayout;->c(II[I)V

    .line 592
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 593
    iget-object v3, p0, Lcom/android/launcher3/CellLayout;->mTempLocation:[I

    aget v3, v3, v0

    int-to-float v3, v3

    iget-object v4, p0, Lcom/android/launcher3/CellLayout;->mTempLocation:[I

    const/4 v5, 0x1

    aget v4, v4, v5

    int-to-float v4, v4

    invoke-virtual {p1, v3, v4}, Landroid/graphics/Canvas;->translate(FF)V

    .line 594
    invoke-virtual {v2, p1}, Lcom/android/launcher3/folder/f;->h(Landroid/graphics/Canvas;)V

    .line 595
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public dispatchHoverEvent(Landroid/view/MotionEvent;)Z
    .locals 1

    .line 379
    iget-boolean v0, p0, Lcom/android/launcher3/CellLayout;->tt:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/android/launcher3/CellLayout;->tq:Lcom/android/launcher3/accessibility/b;

    invoke-virtual {v0, p1}, Lcom/android/launcher3/accessibility/b;->dispatchHoverEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p1, 0x1

    return p1

    .line 382
    :cond_0
    invoke-super {p0, p1}, Landroid/view/ViewGroup;->dispatchHoverEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method protected dispatchRestoreInstanceState(Landroid/util/SparseArray;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/util/SparseArray<",
            "Landroid/os/Parcelable;",
            ">;)V"
        }
    .end annotation

    .line 505
    iget-boolean v0, p0, Lcom/android/launcher3/CellLayout;->sr:Z

    if-eqz v0, :cond_0

    invoke-direct {p0, p1}, Lcom/android/launcher3/CellLayout;->a(Landroid/util/SparseArray;)Lcom/android/launcher3/util/ParcelableSparseArray;

    move-result-object p1

    :cond_0
    invoke-super {p0, p1}, Landroid/view/ViewGroup;->dispatchRestoreInstanceState(Landroid/util/SparseArray;)V

    return-void
.end method

.method protected dispatchSaveInstanceState(Landroid/util/SparseArray;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/util/SparseArray<",
            "Landroid/os/Parcelable;",
            ">;)V"
        }
    .end annotation

    .line 494
    iget-boolean v0, p0, Lcom/android/launcher3/CellLayout;->sr:Z

    if-eqz v0, :cond_0

    .line 495
    invoke-direct {p0, p1}, Lcom/android/launcher3/CellLayout;->a(Landroid/util/SparseArray;)Lcom/android/launcher3/util/ParcelableSparseArray;

    move-result-object v0

    .line 496
    invoke-super {p0, v0}, Landroid/view/ViewGroup;->dispatchSaveInstanceState(Landroid/util/SparseArray;)V

    .line 497
    sget v1, Lcom/android/launcher3/ba$j;->cell_layout_jail_id:I

    invoke-virtual {p1, v1, v0}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    goto :goto_0

    .line 499
    :cond_0
    invoke-super {p0, p1}, Landroid/view/ViewGroup;->dispatchSaveInstanceState(Landroid/util/SparseArray;)V

    :goto_0
    return-void
.end method

.method public generateLayoutParams(Landroid/util/AttributeSet;)Landroid/view/ViewGroup$LayoutParams;
    .locals 2

    .line 2760
    new-instance v0, Lcom/android/launcher3/CellLayout$LayoutParams;

    invoke-virtual {p0}, Lcom/android/launcher3/CellLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1, p1}, Lcom/android/launcher3/CellLayout$LayoutParams;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-object v0
.end method

.method protected generateLayoutParams(Landroid/view/ViewGroup$LayoutParams;)Landroid/view/ViewGroup$LayoutParams;
    .locals 1

    .line 2770
    new-instance v0, Lcom/android/launcher3/CellLayout$LayoutParams;

    invoke-direct {v0, p1}, Lcom/android/launcher3/CellLayout$LayoutParams;-><init>(Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method public getBackgroundAlpha()F
    .locals 1

    .line 1031
    iget v0, p0, Lcom/android/launcher3/CellLayout;->sz:F

    return v0
.end method

.method public getBindFullScreenWidgetAction()Ljava/lang/String;
    .locals 1

    .line 700
    iget-object v0, p0, Lcom/android/launcher3/CellLayout;->sZ:Ljava/lang/String;

    return-object v0
.end method

.method public getCellHeight()I
    .locals 1

    .line 891
    iget v0, p0, Lcom/android/launcher3/CellLayout;->sk:I

    return v0
.end method

.method public getCellWidth()I
    .locals 1

    .line 887
    iget v0, p0, Lcom/android/launcher3/CellLayout;->sj:I

    return v0
.end method

.method public getCountX()I
    .locals 1

    .line 657
    iget v0, p0, Lcom/android/launcher3/CellLayout;->sn:I

    return v0
.end method

.method public getCountY()I
    .locals 1

    .line 661
    iget v0, p0, Lcom/android/launcher3/CellLayout;->so:I

    return v0
.end method

.method public getDesiredHeight()I
    .locals 3

    .line 2747
    invoke-virtual {p0}, Lcom/android/launcher3/CellLayout;->getPaddingTop()I

    move-result v0

    invoke-virtual {p0}, Lcom/android/launcher3/CellLayout;->getPaddingBottom()I

    move-result v1

    add-int/2addr v0, v1

    iget v1, p0, Lcom/android/launcher3/CellLayout;->so:I

    iget v2, p0, Lcom/android/launcher3/CellLayout;->sk:I

    mul-int v1, v1, v2

    add-int/2addr v0, v1

    return v0
.end method

.method public getDesiredWidth()I
    .locals 3

    .line 2743
    invoke-virtual {p0}, Lcom/android/launcher3/CellLayout;->getPaddingLeft()I

    move-result v0

    invoke-virtual {p0}, Lcom/android/launcher3/CellLayout;->getPaddingRight()I

    move-result v1

    add-int/2addr v0, v1

    iget v1, p0, Lcom/android/launcher3/CellLayout;->sn:I

    iget v2, p0, Lcom/android/launcher3/CellLayout;->sj:I

    mul-int v1, v1, v2

    add-int/2addr v0, v1

    return v0
.end method

.method public getFixedPaddingLeft()I
    .locals 1

    .line 914
    iget v0, p0, Lcom/android/launcher3/CellLayout;->sF:I

    if-lez v0, :cond_0

    iget v0, p0, Lcom/android/launcher3/CellLayout;->sF:I

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public getFixedPaddingTop()I
    .locals 1

    .line 910
    iget v0, p0, Lcom/android/launcher3/CellLayout;->sE:I

    if-lez v0, :cond_0

    iget v0, p0, Lcom/android/launcher3/CellLayout;->sE:I

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public getFullScreenWidgetLayer()Landroid/view/ViewGroup;
    .locals 1

    .line 337
    iget-object v0, p0, Lcom/android/launcher3/CellLayout;->tu:Landroid/widget/RelativeLayout;

    return-object v0
.end method

.method public getIsDragOverlapping()Z
    .locals 1

    .line 515
    iget-boolean v0, p0, Lcom/android/launcher3/CellLayout;->sH:Z

    return v0
.end method

.method public getShortcutsAndWidgets()Lcom/android/launcher3/ShortcutAndWidgetContainer;
    .locals 1

    .line 1051
    iget-object v0, p0, Lcom/android/launcher3/CellLayout;->sT:Lcom/android/launcher3/ShortcutAndWidgetContainer;

    return-object v0
.end method

.method public getTouchFeedbackView()Lcom/android/launcher3/ClickShadowView;
    .locals 1

    .line 343
    iget-object v0, p0, Lcom/android/launcher3/CellLayout;->sN:Lcom/android/launcher3/ClickShadowView;

    return-object v0
.end method

.method public getUnusedHorizontalSpace()I
    .locals 3

    .line 1027
    invoke-virtual {p0}, Lcom/android/launcher3/CellLayout;->getMeasuredWidth()I

    move-result v0

    invoke-virtual {p0}, Lcom/android/launcher3/CellLayout;->getPaddingLeft()I

    move-result v1

    sub-int/2addr v0, v1

    invoke-virtual {p0}, Lcom/android/launcher3/CellLayout;->getPaddingRight()I

    move-result v1

    sub-int/2addr v0, v1

    iget v1, p0, Lcom/android/launcher3/CellLayout;->sn:I

    iget v2, p0, Lcom/android/launcher3/CellLayout;->sj:I

    mul-int v1, v1, v2

    sub-int/2addr v0, v1

    return v0
.end method

.method public hA()V
    .locals 4

    .line 1226
    iget v0, p0, Lcom/android/launcher3/CellLayout;->sL:I

    .line 1227
    iget-object v1, p0, Lcom/android/launcher3/CellLayout;->sK:[Lcom/android/launcher3/x;

    aget-object v0, v1, v0

    invoke-virtual {v0}, Lcom/android/launcher3/x;->iN()V

    .line 1228
    iget-object v0, p0, Lcom/android/launcher3/CellLayout;->sR:[I

    iget-object v1, p0, Lcom/android/launcher3/CellLayout;->sR:[I

    const/4 v2, 0x1

    const/4 v3, -0x1

    aput v3, v1, v2

    const/4 v1, 0x0

    aput v3, v0, v1

    return-void
.end method

.method hE()V
    .locals 12

    .line 2408
    invoke-direct {p0}, Lcom/android/launcher3/CellLayout;->hC()V

    .line 2409
    invoke-virtual {p0}, Lcom/android/launcher3/CellLayout;->hF()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 2410
    iget-object v0, p0, Lcom/android/launcher3/CellLayout;->sT:Lcom/android/launcher3/ShortcutAndWidgetContainer;

    invoke-virtual {v0}, Lcom/android/launcher3/ShortcutAndWidgetContainer;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_2

    .line 2412
    iget-object v3, p0, Lcom/android/launcher3/CellLayout;->sT:Lcom/android/launcher3/ShortcutAndWidgetContainer;

    invoke-virtual {v3, v2}, Lcom/android/launcher3/ShortcutAndWidgetContainer;->getChildAt(I)Landroid/view/View;

    move-result-object v5

    .line 2413
    invoke-virtual {v5}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    check-cast v3, Lcom/android/launcher3/CellLayout$LayoutParams;

    .line 2414
    iget v4, v3, Lcom/android/launcher3/CellLayout$LayoutParams;->tP:I

    iget v6, v3, Lcom/android/launcher3/CellLayout$LayoutParams;->tN:I

    if-ne v4, v6, :cond_0

    iget v4, v3, Lcom/android/launcher3/CellLayout$LayoutParams;->tQ:I

    iget v6, v3, Lcom/android/launcher3/CellLayout$LayoutParams;->tO:I

    if-eq v4, v6, :cond_1

    .line 2415
    :cond_0
    iget v4, v3, Lcom/android/launcher3/CellLayout$LayoutParams;->tN:I

    iput v4, v3, Lcom/android/launcher3/CellLayout$LayoutParams;->tP:I

    .line 2416
    iget v4, v3, Lcom/android/launcher3/CellLayout$LayoutParams;->tO:I

    iput v4, v3, Lcom/android/launcher3/CellLayout$LayoutParams;->tQ:I

    .line 2417
    iget v6, v3, Lcom/android/launcher3/CellLayout$LayoutParams;->tN:I

    iget v7, v3, Lcom/android/launcher3/CellLayout$LayoutParams;->tO:I

    const/16 v8, 0x96

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    move-object v4, p0

    invoke-virtual/range {v4 .. v11}, Lcom/android/launcher3/CellLayout;->a(Landroid/view/View;IIIIZZ)Z

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 2421
    :cond_2
    invoke-virtual {p0, v1}, Lcom/android/launcher3/CellLayout;->setItemPlacementDirty(Z)V

    :cond_3
    return-void
.end method

.method hF()Z
    .locals 1

    .line 2563
    iget-boolean v0, p0, Lcom/android/launcher3/CellLayout;->sQ:Z

    return v0
.end method

.method hG()Z
    .locals 2

    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 2628
    invoke-virtual {p0, v1, v0, v0}, Lcom/android/launcher3/CellLayout;->a([III)Z

    move-result v0

    return v0
.end method

.method hH()V
    .locals 1

    const/4 v0, 0x1

    .line 2668
    iput-boolean v0, p0, Lcom/android/launcher3/CellLayout;->mDragging:Z

    return-void
.end method

.method hI()V
    .locals 5

    .line 2678
    iget-boolean v0, p0, Lcom/android/launcher3/CellLayout;->mDragging:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 2679
    iput-boolean v1, p0, Lcom/android/launcher3/CellLayout;->mDragging:Z

    .line 2683
    :cond_0
    iget-object v0, p0, Lcom/android/launcher3/CellLayout;->sR:[I

    iget-object v2, p0, Lcom/android/launcher3/CellLayout;->sR:[I

    const/4 v3, -0x1

    const/4 v4, 0x1

    aput v3, v2, v4

    aput v3, v0, v1

    .line 2684
    iget-object v0, p0, Lcom/android/launcher3/CellLayout;->sK:[Lcom/android/launcher3/x;

    iget v2, p0, Lcom/android/launcher3/CellLayout;->sL:I

    aget-object v0, v0, v2

    invoke-virtual {v0}, Lcom/android/launcher3/x;->iN()V

    .line 2685
    iget v0, p0, Lcom/android/launcher3/CellLayout;->sL:I

    add-int/2addr v0, v4

    iget-object v2, p0, Lcom/android/launcher3/CellLayout;->sK:[Lcom/android/launcher3/x;

    array-length v2, v2

    rem-int/2addr v0, v2

    iput v0, p0, Lcom/android/launcher3/CellLayout;->sL:I

    .line 2686
    invoke-virtual {p0}, Lcom/android/launcher3/CellLayout;->hE()V

    .line 2687
    invoke-virtual {p0, v1}, Lcom/android/launcher3/CellLayout;->setIsDragOverlapping(Z)V

    return-void
.end method

.method public hn()V
    .locals 1

    .line 417
    iget-object v0, p0, Lcom/android/launcher3/CellLayout;->sT:Lcom/android/launcher3/ShortcutAndWidgetContainer;

    invoke-virtual {v0}, Lcom/android/launcher3/ShortcutAndWidgetContainer;->buildLayer()V

    return-void
.end method

.method public ho()Z
    .locals 1

    .line 446
    iget-boolean v0, p0, Lcom/android/launcher3/CellLayout;->sp:Z

    return v0
.end method

.method public hp()V
    .locals 1

    const/4 v0, 0x0

    .line 464
    iput-boolean v0, p0, Lcom/android/launcher3/CellLayout;->sq:Z

    return-void
.end method

.method public hq()Z
    .locals 1

    .line 468
    iget-boolean v0, p0, Lcom/android/launcher3/CellLayout;->sq:Z

    return v0
.end method

.method public hr()Z
    .locals 1

    .line 472
    iget-boolean v0, p0, Lcom/android/launcher3/CellLayout;->ss:Z

    return v0
.end method

.method public hs()V
    .locals 1

    const/4 v0, 0x0

    .line 476
    iput-boolean v0, p0, Lcom/android/launcher3/CellLayout;->ss:Z

    return-void
.end method

.method public ht()V
    .locals 1

    const/4 v0, 0x0

    .line 489
    iput-boolean v0, p0, Lcom/android/launcher3/CellLayout;->sr:Z

    return-void
.end method

.method public hu()V
    .locals 2

    .line 618
    iget-object v0, p0, Lcom/android/launcher3/CellLayout;->sy:Lcom/android/launcher3/folder/f;

    const/4 v1, -0x1

    iput v1, v0, Lcom/android/launcher3/folder/f;->aaM:I

    .line 619
    iget-object v0, p0, Lcom/android/launcher3/CellLayout;->sy:Lcom/android/launcher3/folder/f;

    iput v1, v0, Lcom/android/launcher3/folder/f;->aaN:I

    .line 620
    invoke-virtual {p0}, Lcom/android/launcher3/CellLayout;->invalidate()V

    return-void
.end method

.method public hv()Z
    .locals 1

    .line 665
    iget v0, p0, Lcom/android/launcher3/CellLayout;->sY:I

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lcom/android/launcher3/CellLayout;->hz()Z

    move-result v0

    if-eqz v0, :cond_0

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

.method public hw()Z
    .locals 2

    .line 670
    iget v0, p0, Lcom/android/launcher3/CellLayout;->sY:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public hx()Z
    .locals 1

    .line 674
    iget v0, p0, Lcom/android/launcher3/CellLayout;->sY:I

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lcom/android/launcher3/CellLayout;->hz()Z

    move-result v0

    if-eqz v0, :cond_0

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

.method public hy()Z
    .locals 3

    .line 684
    invoke-virtual {p0}, Lcom/android/launcher3/CellLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    .line 685
    instance-of v1, v0, Lcom/android/launcher3/PagedView$LayoutParams;

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    .line 686
    check-cast v0, Lcom/android/launcher3/PagedView$LayoutParams;

    iget-boolean v1, v0, Lcom/android/launcher3/PagedView$LayoutParams;->GV:Z

    if-eqz v1, :cond_0

    iget-boolean v0, v0, Lcom/android/launcher3/PagedView$LayoutParams;->GW:Z

    if-nez v0, :cond_0

    const/4 v2, 0x1

    :cond_0
    return v2

    :cond_1
    return v2
.end method

.method public hz()Z
    .locals 2

    .line 694
    iget v0, p0, Lcom/android/launcher3/CellLayout;->sY:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_0

    const-string v0, "com.mimikko.mimikkoui.servant_service.ServantUIService"

    iget-object v1, p0, Lcom/android/launcher3/CellLayout;->sZ:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public i(II)Landroid/view/View;
    .locals 1

    .line 1055
    iget-object v0, p0, Lcom/android/launcher3/CellLayout;->sT:Lcom/android/launcher3/ShortcutAndWidgetContainer;

    invoke-virtual {v0, p1, p2}, Lcom/android/launcher3/ShortcutAndWidgetContainer;->i(II)Landroid/view/View;

    move-result-object p1

    return-object p1
.end method

.method public j(II)Ljava/lang/String;
    .locals 5

    .line 1216
    iget v0, p0, Lcom/android/launcher3/CellLayout;->sY:I

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_0

    .line 1217
    invoke-virtual {p0}, Lcom/android/launcher3/CellLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    sget v3, Lcom/android/launcher3/ba$q;->move_to_hotseat_position:I

    new-array v4, v2, [Ljava/lang/Object;

    .line 1218
    invoke-static {p1, p2}, Ljava/lang/Math;->max(II)I

    move-result p1

    add-int/2addr p1, v2

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, v4, v1

    .line 1217
    invoke-virtual {v0, v3, v4}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 1220
    :cond_0
    invoke-virtual {p0}, Lcom/android/launcher3/CellLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    sget v3, Lcom/android/launcher3/ba$q;->move_to_empty_cell:I

    const/4 v4, 0x2

    new-array v4, v4, [Ljava/lang/Object;

    add-int/2addr p2, v2

    .line 1221
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    aput-object p2, v4, v1

    add-int/2addr p1, v2

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, v4, v2

    .line 1220
    invoke-virtual {v0, v3, v4}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public k(II)I
    .locals 1

    .line 2659
    iget-object v0, p0, Lcom/android/launcher3/CellLayout;->su:Lcom/android/launcher3/util/h;

    invoke-virtual {v0, p1, p2}, Lcom/android/launcher3/util/h;->W(II)I

    move-result p1

    return p1
.end method

.method public l(II)Z
    .locals 1

    .line 2751
    iget v0, p0, Lcom/android/launcher3/CellLayout;->sn:I

    if-ge p1, v0, :cond_0

    iget v0, p0, Lcom/android/launcher3/CellLayout;->so:I

    if-ge p2, v0, :cond_0

    .line 2752
    iget-object v0, p0, Lcom/android/launcher3/CellLayout;->su:Lcom/android/launcher3/util/h;

    iget-object v0, v0, Lcom/android/launcher3/util/h;->amu:[[Z

    aget-object p1, v0, p1

    aget-boolean p1, p1, p2

    return p1

    .line 2754
    :cond_0
    new-instance p1, Ljava/lang/RuntimeException;

    const-string p2, "Position exceeds the bound of this CellLayout"

    invoke-direct {p1, p2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 7

    .line 520
    iget-boolean v0, p0, Lcom/android/launcher3/CellLayout;->sq:Z

    if-nez v0, :cond_0

    return-void

    .line 529
    :cond_0
    iget v0, p0, Lcom/android/launcher3/CellLayout;->sz:F

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-lez v0, :cond_1

    .line 530
    invoke-virtual {p0}, Lcom/android/launcher3/CellLayout;->hy()Z

    move-result v0

    if-nez v0, :cond_1

    .line 531
    iget-object v0, p0, Lcom/android/launcher3/CellLayout;->mBackground:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    .line 535
    :cond_1
    iget-object v0, p0, Lcom/android/launcher3/CellLayout;->sM:Landroid/graphics/Paint;

    const/4 v2, 0x0

    const/4 v3, 0x0

    .line 536
    :goto_0
    iget-object v4, p0, Lcom/android/launcher3/CellLayout;->sI:[Landroid/graphics/Rect;

    array-length v4, v4

    if-ge v3, v4, :cond_3

    .line 537
    iget-object v4, p0, Lcom/android/launcher3/CellLayout;->sJ:[F

    aget v4, v4, v3

    cmpl-float v5, v4, v1

    if-lez v5, :cond_2

    .line 539
    iget-object v5, p0, Lcom/android/launcher3/CellLayout;->sK:[Lcom/android/launcher3/x;

    aget-object v5, v5, v3

    invoke-virtual {v5}, Lcom/android/launcher3/x;->getTag()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/graphics/Bitmap;

    const/high16 v6, 0x3f000000    # 0.5f

    add-float/2addr v4, v6

    float-to-int v4, v4

    .line 540
    invoke-virtual {v0, v4}, Landroid/graphics/Paint;->setAlpha(I)V

    const/4 v4, 0x0

    .line 541
    iget-object v6, p0, Lcom/android/launcher3/CellLayout;->sI:[Landroid/graphics/Rect;

    aget-object v6, v6, v3

    invoke-virtual {p1, v5, v4, v6, v0}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_3
    const/4 v0, 0x0

    .line 562
    :goto_1
    iget-object v1, p0, Lcom/android/launcher3/CellLayout;->sx:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v3, 0x1

    if-ge v0, v1, :cond_5

    .line 563
    iget-object v1, p0, Lcom/android/launcher3/CellLayout;->sx:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/launcher3/folder/f;

    .line 564
    iget v4, v1, Lcom/android/launcher3/folder/f;->aaM:I

    iget v5, v1, Lcom/android/launcher3/folder/f;->aaN:I

    iget-object v6, p0, Lcom/android/launcher3/CellLayout;->mTempLocation:[I

    invoke-virtual {p0, v4, v5, v6}, Lcom/android/launcher3/CellLayout;->c(II[I)V

    .line 565
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 566
    iget-object v4, p0, Lcom/android/launcher3/CellLayout;->mTempLocation:[I

    aget v4, v4, v2

    int-to-float v4, v4

    iget-object v5, p0, Lcom/android/launcher3/CellLayout;->mTempLocation:[I

    aget v3, v5, v3

    int-to-float v3, v3

    invoke-virtual {p1, v4, v3}, Landroid/graphics/Canvas;->translate(FF)V

    .line 567
    invoke-virtual {v1, p1}, Lcom/android/launcher3/folder/f;->drawBackground(Landroid/graphics/Canvas;)V

    .line 568
    invoke-virtual {v1}, Lcom/android/launcher3/folder/f;->qD()Z

    move-result v3

    if-nez v3, :cond_4

    .line 569
    invoke-virtual {v1, p1}, Lcom/android/launcher3/folder/f;->h(Landroid/graphics/Canvas;)V

    .line 571
    :cond_4
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 574
    :cond_5
    iget-object v0, p0, Lcom/android/launcher3/CellLayout;->sy:Lcom/android/launcher3/folder/f;

    iget v0, v0, Lcom/android/launcher3/folder/f;->aaM:I

    if-ltz v0, :cond_6

    iget-object v0, p0, Lcom/android/launcher3/CellLayout;->sy:Lcom/android/launcher3/folder/f;

    iget v0, v0, Lcom/android/launcher3/folder/f;->aaN:I

    if-ltz v0, :cond_6

    .line 575
    iget-object v0, p0, Lcom/android/launcher3/CellLayout;->sy:Lcom/android/launcher3/folder/f;

    iget v0, v0, Lcom/android/launcher3/folder/f;->aaM:I

    iget-object v1, p0, Lcom/android/launcher3/CellLayout;->sy:Lcom/android/launcher3/folder/f;

    iget v1, v1, Lcom/android/launcher3/folder/f;->aaN:I

    iget-object v4, p0, Lcom/android/launcher3/CellLayout;->mTempLocation:[I

    invoke-virtual {p0, v0, v1, v4}, Lcom/android/launcher3/CellLayout;->c(II[I)V

    .line 577
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 578
    iget-object v0, p0, Lcom/android/launcher3/CellLayout;->mTempLocation:[I

    aget v0, v0, v2

    int-to-float v0, v0

    iget-object v1, p0, Lcom/android/launcher3/CellLayout;->mTempLocation:[I

    aget v1, v1, v3

    int-to-float v1, v1

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->translate(FF)V

    .line 579
    iget-object v0, p0, Lcom/android/launcher3/CellLayout;->sy:Lcom/android/launcher3/folder/f;

    invoke-virtual {v0, p1}, Lcom/android/launcher3/folder/f;->i(Landroid/graphics/Canvas;)V

    .line 580
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    :cond_6
    return-void
.end method

.method public onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 1

    .line 387
    iget-boolean v0, p0, Lcom/android/launcher3/CellLayout;->tt:Z

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/android/launcher3/CellLayout;->sw:Landroid/view/View$OnTouchListener;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/android/launcher3/CellLayout;->sw:Landroid/view/View$OnTouchListener;

    .line 388
    invoke-interface {v0, p0, p1}, Landroid/view/View$OnTouchListener;->onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 391
    :cond_0
    invoke-virtual {p0}, Lcom/android/launcher3/CellLayout;->hw()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 393
    invoke-virtual {p0, p1}, Lcom/android/launcher3/CellLayout;->onTouchEvent(Landroid/view/MotionEvent;)Z

    :cond_1
    const/4 p1, 0x0

    return p1

    :cond_2
    :goto_0
    const/4 p1, 0x1

    return p1
.end method

.method protected onLayout(ZIIII)V
    .locals 3

    .line 974
    iget-object p1, p0, Lcom/android/launcher3/CellLayout;->sT:Lcom/android/launcher3/ShortcutAndWidgetContainer;

    invoke-virtual {p1}, Lcom/android/launcher3/ShortcutAndWidgetContainer;->getChildCount()I

    move-result p1

    const/4 v0, 0x0

    if-lez p1, :cond_0

    iget-object p1, p0, Lcom/android/launcher3/CellLayout;->sT:Lcom/android/launcher3/ShortcutAndWidgetContainer;

    .line 975
    invoke-virtual {p1, v0}, Lcom/android/launcher3/ShortcutAndWidgetContainer;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    check-cast p1, Lcom/android/launcher3/CellLayout$LayoutParams;

    iget-boolean p1, p1, Lcom/android/launcher3/CellLayout$LayoutParams;->tV:Z

    if-eqz p1, :cond_0

    const/4 v0, 0x1

    .line 976
    :cond_0
    invoke-virtual {p0}, Lcom/android/launcher3/CellLayout;->getPaddingLeft()I

    move-result p1

    sub-int/2addr p4, p2

    .line 977
    invoke-virtual {p0}, Lcom/android/launcher3/CellLayout;->getPaddingRight()I

    move-result p2

    sub-int/2addr p4, p2

    const/high16 p2, 0x40000000    # 2.0f

    if-nez v0, :cond_1

    .line 979
    invoke-virtual {p0}, Lcom/android/launcher3/CellLayout;->getUnusedHorizontalSpace()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v1, p2

    float-to-double v1, v1

    invoke-static {v1, v2}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v1

    double-to-int v1, v1

    sub-int/2addr p4, v1

    .line 981
    :cond_1
    invoke-virtual {p0}, Lcom/android/launcher3/CellLayout;->getPaddingTop()I

    move-result v1

    sub-int/2addr p5, p3

    .line 982
    invoke-virtual {p0}, Lcom/android/launcher3/CellLayout;->getPaddingBottom()I

    move-result p3

    sub-int/2addr p5, p3

    .line 983
    invoke-virtual {p0}, Lcom/android/launcher3/CellLayout;->hw()Z

    move-result p3

    if-eqz p3, :cond_2

    .line 984
    iget-object p3, p0, Lcom/android/launcher3/CellLayout;->tu:Landroid/widget/RelativeLayout;

    invoke-virtual {p3, p1, v1, p4, p5}, Landroid/widget/RelativeLayout;->layout(IIII)V

    :cond_2
    if-nez v0, :cond_3

    .line 987
    invoke-virtual {p0}, Lcom/android/launcher3/CellLayout;->getUnusedHorizontalSpace()I

    move-result p3

    int-to-float p3, p3

    div-float/2addr p3, p2

    float-to-double p2, p3

    invoke-static {p2, p3}, Ljava/lang/Math;->ceil(D)D

    move-result-wide p2

    double-to-int p2, p2

    add-int/2addr p1, p2

    .line 989
    :cond_3
    iget p2, p0, Lcom/android/launcher3/CellLayout;->sE:I

    if-lez p2, :cond_4

    .line 990
    iget p2, p0, Lcom/android/launcher3/CellLayout;->sE:I

    add-int/2addr v1, p2

    .line 992
    :cond_4
    iget-object p2, p0, Lcom/android/launcher3/CellLayout;->sN:Lcom/android/launcher3/ClickShadowView;

    iget-object p3, p0, Lcom/android/launcher3/CellLayout;->sN:Lcom/android/launcher3/ClickShadowView;

    .line 993
    invoke-virtual {p3}, Lcom/android/launcher3/ClickShadowView;->getMeasuredWidth()I

    move-result p3

    add-int/2addr p3, p1

    iget-object v0, p0, Lcom/android/launcher3/CellLayout;->sN:Lcom/android/launcher3/ClickShadowView;

    .line 994
    invoke-virtual {v0}, Lcom/android/launcher3/ClickShadowView;->getMeasuredHeight()I

    move-result v0

    add-int/2addr v0, v1

    .line 992
    invoke-virtual {p2, p1, v1, p3, v0}, Lcom/android/launcher3/ClickShadowView;->layout(IIII)V

    .line 995
    iget-object p2, p0, Lcom/android/launcher3/CellLayout;->mBackground:Landroid/graphics/drawable/Drawable;

    iget-object p3, p0, Lcom/android/launcher3/CellLayout;->mTempRect:Landroid/graphics/Rect;

    invoke-virtual {p2, p3}, Landroid/graphics/drawable/Drawable;->getPadding(Landroid/graphics/Rect;)Z

    .line 996
    iget p2, p0, Lcom/android/launcher3/CellLayout;->sF:I

    if-lez p2, :cond_5

    iget p2, p0, Lcom/android/launcher3/CellLayout;->sE:I

    if-lez p2, :cond_5

    iget p2, p0, Lcom/android/launcher3/CellLayout;->sC:I

    if-lez p2, :cond_5

    iget p2, p0, Lcom/android/launcher3/CellLayout;->sD:I

    if-lez p2, :cond_5

    .line 997
    iget-object p2, p0, Lcom/android/launcher3/CellLayout;->sT:Lcom/android/launcher3/ShortcutAndWidgetContainer;

    iget p3, p0, Lcom/android/launcher3/CellLayout;->sC:I

    add-int/2addr p3, p1

    iget p4, p0, Lcom/android/launcher3/CellLayout;->sD:I

    add-int/2addr p4, v1

    invoke-virtual {p2, p1, v1, p3, p4}, Lcom/android/launcher3/ShortcutAndWidgetContainer;->layout(IIII)V

    .line 998
    iget-object p2, p0, Lcom/android/launcher3/CellLayout;->mBackground:Landroid/graphics/drawable/Drawable;

    iget-object p3, p0, Lcom/android/launcher3/CellLayout;->mTempRect:Landroid/graphics/Rect;

    iget p3, p3, Landroid/graphics/Rect;->left:I

    sub-int p3, p1, p3

    .line 999
    invoke-virtual {p0}, Lcom/android/launcher3/CellLayout;->getPaddingLeft()I

    move-result p4

    sub-int/2addr p3, p4

    iget p4, p0, Lcom/android/launcher3/CellLayout;->sG:I

    sub-int/2addr p3, p4

    iget-object p4, p0, Lcom/android/launcher3/CellLayout;->mTempRect:Landroid/graphics/Rect;

    iget p4, p4, Landroid/graphics/Rect;->top:I

    sub-int p4, v1, p4

    .line 1000
    invoke-virtual {p0}, Lcom/android/launcher3/CellLayout;->getPaddingTop()I

    move-result p5

    sub-int/2addr p4, p5

    iget-object p5, p0, Lcom/android/launcher3/CellLayout;->mTempRect:Landroid/graphics/Rect;

    iget p5, p5, Landroid/graphics/Rect;->left:I

    sub-int/2addr p1, p5

    .line 1001
    invoke-virtual {p0}, Lcom/android/launcher3/CellLayout;->getPaddingLeft()I

    move-result p5

    sub-int/2addr p1, p5

    iget p5, p0, Lcom/android/launcher3/CellLayout;->sC:I

    add-int/2addr p1, p5

    iget p5, p0, Lcom/android/launcher3/CellLayout;->sG:I

    add-int/2addr p1, p5

    iget-object p5, p0, Lcom/android/launcher3/CellLayout;->mTempRect:Landroid/graphics/Rect;

    iget p5, p5, Landroid/graphics/Rect;->top:I

    sub-int/2addr v1, p5

    .line 1002
    invoke-virtual {p0}, Lcom/android/launcher3/CellLayout;->getPaddingTop()I

    move-result p5

    sub-int/2addr v1, p5

    iget p5, p0, Lcom/android/launcher3/CellLayout;->sD:I

    add-int/2addr v1, p5

    .line 998
    invoke-virtual {p2, p3, p4, p1, v1}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    goto :goto_0

    .line 1004
    :cond_5
    iget-object p2, p0, Lcom/android/launcher3/CellLayout;->sT:Lcom/android/launcher3/ShortcutAndWidgetContainer;

    invoke-virtual {p2, p1, v1, p4, p5}, Lcom/android/launcher3/ShortcutAndWidgetContainer;->layout(IIII)V

    .line 1005
    iget-object p2, p0, Lcom/android/launcher3/CellLayout;->mBackground:Landroid/graphics/drawable/Drawable;

    iget-object p3, p0, Lcom/android/launcher3/CellLayout;->mTempRect:Landroid/graphics/Rect;

    iget p3, p3, Landroid/graphics/Rect;->left:I

    sub-int/2addr p1, p3

    .line 1006
    invoke-virtual {p0}, Lcom/android/launcher3/CellLayout;->getPaddingLeft()I

    move-result p3

    sub-int/2addr p1, p3

    iget-object p3, p0, Lcom/android/launcher3/CellLayout;->mTempRect:Landroid/graphics/Rect;

    iget p3, p3, Landroid/graphics/Rect;->top:I

    sub-int/2addr v1, p3

    .line 1007
    invoke-virtual {p0}, Lcom/android/launcher3/CellLayout;->getPaddingTop()I

    move-result p3

    sub-int/2addr v1, p3

    iget-object p3, p0, Lcom/android/launcher3/CellLayout;->mTempRect:Landroid/graphics/Rect;

    iget p3, p3, Landroid/graphics/Rect;->right:I

    add-int/2addr p4, p3

    .line 1008
    invoke-virtual {p0}, Lcom/android/launcher3/CellLayout;->getPaddingRight()I

    move-result p3

    add-int/2addr p4, p3

    iget-object p3, p0, Lcom/android/launcher3/CellLayout;->mTempRect:Landroid/graphics/Rect;

    iget p3, p3, Landroid/graphics/Rect;->bottom:I

    add-int/2addr p5, p3

    .line 1009
    invoke-virtual {p0}, Lcom/android/launcher3/CellLayout;->getPaddingBottom()I

    move-result p3

    add-int/2addr p5, p3

    .line 1005
    invoke-virtual {p2, p1, v1, p4, p5}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    :goto_0
    return-void
.end method

.method protected onMeasure(II)V
    .locals 9

    .line 919
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result v0

    .line 920
    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result v1

    .line 921
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p1

    .line 922
    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p2

    .line 923
    invoke-virtual {p0}, Lcom/android/launcher3/CellLayout;->getPaddingLeft()I

    move-result v2

    invoke-virtual {p0}, Lcom/android/launcher3/CellLayout;->getPaddingRight()I

    move-result v3

    add-int/2addr v2, v3

    sub-int v2, p1, v2

    .line 924
    invoke-virtual {p0}, Lcom/android/launcher3/CellLayout;->getPaddingTop()I

    move-result v3

    invoke-virtual {p0}, Lcom/android/launcher3/CellLayout;->getPaddingBottom()I

    move-result v4

    add-int/2addr v3, v4

    sub-int v3, p2, v3

    .line 925
    iget v4, p0, Lcom/android/launcher3/CellLayout;->sl:I

    if-ltz v4, :cond_0

    iget v4, p0, Lcom/android/launcher3/CellLayout;->sm:I

    if-gez v4, :cond_2

    .line 926
    :cond_0
    iget v4, p0, Lcom/android/launcher3/CellLayout;->sn:I

    invoke-static {v2, v4}, Lcom/android/launcher3/k;->n(II)I

    move-result v4

    .line 927
    iget v5, p0, Lcom/android/launcher3/CellLayout;->so:I

    invoke-static {v3, v5}, Lcom/android/launcher3/k;->o(II)I

    move-result v5

    .line 928
    iget v6, p0, Lcom/android/launcher3/CellLayout;->sj:I

    if-ne v4, v6, :cond_1

    iget v6, p0, Lcom/android/launcher3/CellLayout;->sk:I

    if-eq v5, v6, :cond_2

    .line 929
    :cond_1
    iput v4, p0, Lcom/android/launcher3/CellLayout;->sj:I

    .line 930
    iput v5, p0, Lcom/android/launcher3/CellLayout;->sk:I

    .line 931
    iget-object v4, p0, Lcom/android/launcher3/CellLayout;->sT:Lcom/android/launcher3/ShortcutAndWidgetContainer;

    iget v5, p0, Lcom/android/launcher3/CellLayout;->sj:I

    iget v6, p0, Lcom/android/launcher3/CellLayout;->sk:I

    iget v7, p0, Lcom/android/launcher3/CellLayout;->sn:I

    iget v8, p0, Lcom/android/launcher3/CellLayout;->so:I

    invoke-virtual {v4, v5, v6, v7, v8}, Lcom/android/launcher3/ShortcutAndWidgetContainer;->setCellDimensions(IIII)V

    .line 937
    :cond_2
    iget v4, p0, Lcom/android/launcher3/CellLayout;->sC:I

    if-lez v4, :cond_3

    iget v4, p0, Lcom/android/launcher3/CellLayout;->sD:I

    if-lez v4, :cond_3

    .line 938
    iget v0, p0, Lcom/android/launcher3/CellLayout;->sC:I

    .line 939
    iget v1, p0, Lcom/android/launcher3/CellLayout;->sD:I

    goto :goto_0

    :cond_3
    if-eqz v0, :cond_6

    if-eqz v1, :cond_6

    move v0, v2

    move v1, v3

    .line 945
    :goto_0
    iget-object v4, p0, Lcom/android/launcher3/CellLayout;->sN:Lcom/android/launcher3/ClickShadowView;

    iget v5, p0, Lcom/android/launcher3/CellLayout;->sj:I

    iget-object v6, p0, Lcom/android/launcher3/CellLayout;->sN:Lcom/android/launcher3/ClickShadowView;

    .line 946
    invoke-virtual {v6}, Lcom/android/launcher3/ClickShadowView;->getExtraSize()I

    move-result v6

    add-int/2addr v5, v6

    const/high16 v6, 0x40000000    # 2.0f

    invoke-static {v5, v6}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v5

    iget v7, p0, Lcom/android/launcher3/CellLayout;->sk:I

    iget-object v8, p0, Lcom/android/launcher3/CellLayout;->sN:Lcom/android/launcher3/ClickShadowView;

    .line 948
    invoke-virtual {v8}, Lcom/android/launcher3/ClickShadowView;->getExtraSize()I

    move-result v8

    add-int/2addr v7, v8

    invoke-static {v7, v6}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v7

    .line 945
    invoke-virtual {v4, v5, v7}, Lcom/android/launcher3/ClickShadowView;->measure(II)V

    .line 951
    iget-object v4, p0, Lcom/android/launcher3/CellLayout;->sT:Lcom/android/launcher3/ShortcutAndWidgetContainer;

    .line 952
    invoke-static {v0, v6}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v0

    .line 953
    invoke-static {v1, v6}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v1

    .line 951
    invoke-virtual {v4, v0, v1}, Lcom/android/launcher3/ShortcutAndWidgetContainer;->measure(II)V

    .line 956
    invoke-virtual {p0}, Lcom/android/launcher3/CellLayout;->hw()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 957
    iget-object v0, p0, Lcom/android/launcher3/CellLayout;->tu:Landroid/widget/RelativeLayout;

    .line 958
    invoke-static {v2, v6}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v1

    .line 959
    invoke-static {v3, v6}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v2

    .line 957
    invoke-virtual {v0, v1, v2}, Landroid/widget/RelativeLayout;->measure(II)V

    .line 963
    :cond_4
    iget-object v0, p0, Lcom/android/launcher3/CellLayout;->sT:Lcom/android/launcher3/ShortcutAndWidgetContainer;

    invoke-virtual {v0}, Lcom/android/launcher3/ShortcutAndWidgetContainer;->getMeasuredWidth()I

    move-result v0

    .line 964
    iget-object v1, p0, Lcom/android/launcher3/CellLayout;->sT:Lcom/android/launcher3/ShortcutAndWidgetContainer;

    invoke-virtual {v1}, Lcom/android/launcher3/ShortcutAndWidgetContainer;->getMeasuredHeight()I

    move-result v1

    .line 965
    iget v2, p0, Lcom/android/launcher3/CellLayout;->sC:I

    if-lez v2, :cond_5

    iget v2, p0, Lcom/android/launcher3/CellLayout;->sD:I

    if-lez v2, :cond_5

    iget v2, p0, Lcom/android/launcher3/CellLayout;->sE:I

    if-gtz v2, :cond_5

    iget v2, p0, Lcom/android/launcher3/CellLayout;->sF:I

    if-gtz v2, :cond_5

    .line 966
    invoke-virtual {p0, v0, v1}, Lcom/android/launcher3/CellLayout;->setMeasuredDimension(II)V

    goto :goto_1

    .line 968
    :cond_5
    invoke-virtual {p0, p1, p2}, Lcom/android/launcher3/CellLayout;->setMeasuredDimension(II)V

    :goto_1
    return-void

    .line 941
    :cond_6
    new-instance p1, Ljava/lang/RuntimeException;

    const-string p2, "CellLayout cannot have UNSPECIFIED dimensions"

    invoke-direct {p1, p2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 2

    .line 400
    invoke-super {p0, p1}, Landroid/view/ViewGroup;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    .line 405
    iget-object v1, p0, Lcom/android/launcher3/CellLayout;->pD:Lcom/android/launcher3/Launcher;

    iget-object v1, v1, Lcom/android/launcher3/Launcher;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {v1}, Lcom/android/launcher3/Workspace;->ns()Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/android/launcher3/CellLayout;->ry:Lcom/android/launcher3/bd;

    .line 406
    invoke-virtual {v1, p1}, Lcom/android/launcher3/bd;->l(Landroid/view/MotionEvent;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    return v0
.end method

.method public removeAllViews()V
    .locals 1

    .line 744
    iget-object v0, p0, Lcom/android/launcher3/CellLayout;->su:Lcom/android/launcher3/util/h;

    invoke-virtual {v0}, Lcom/android/launcher3/util/h;->clear()V

    .line 745
    iget-object v0, p0, Lcom/android/launcher3/CellLayout;->sT:Lcom/android/launcher3/ShortcutAndWidgetContainer;

    invoke-virtual {v0}, Lcom/android/launcher3/ShortcutAndWidgetContainer;->removeAllViews()V

    return-void
.end method

.method public removeAllViewsInLayout()V
    .locals 1

    .line 751
    iget-object v0, p0, Lcom/android/launcher3/CellLayout;->sT:Lcom/android/launcher3/ShortcutAndWidgetContainer;

    invoke-virtual {v0}, Lcom/android/launcher3/ShortcutAndWidgetContainer;->getChildCount()I

    move-result v0

    if-lez v0, :cond_0

    .line 752
    iget-object v0, p0, Lcom/android/launcher3/CellLayout;->su:Lcom/android/launcher3/util/h;

    invoke-virtual {v0}, Lcom/android/launcher3/util/h;->clear()V

    .line 753
    iget-object v0, p0, Lcom/android/launcher3/CellLayout;->sT:Lcom/android/launcher3/ShortcutAndWidgetContainer;

    invoke-virtual {v0}, Lcom/android/launcher3/ShortcutAndWidgetContainer;->removeAllViewsInLayout()V

    :cond_0
    return-void
.end method

.method public removeView(Landroid/view/View;)V
    .locals 1

    .line 759
    invoke-virtual {p0, p1}, Lcom/android/launcher3/CellLayout;->c(Landroid/view/View;)V

    .line 760
    iget-object v0, p0, Lcom/android/launcher3/CellLayout;->sT:Lcom/android/launcher3/ShortcutAndWidgetContainer;

    invoke-virtual {v0, p1}, Lcom/android/launcher3/ShortcutAndWidgetContainer;->removeView(Landroid/view/View;)V

    return-void
.end method

.method public removeViewAt(I)V
    .locals 1

    .line 765
    iget-object v0, p0, Lcom/android/launcher3/CellLayout;->sT:Lcom/android/launcher3/ShortcutAndWidgetContainer;

    invoke-virtual {v0, p1}, Lcom/android/launcher3/ShortcutAndWidgetContainer;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/android/launcher3/CellLayout;->c(Landroid/view/View;)V

    .line 766
    iget-object v0, p0, Lcom/android/launcher3/CellLayout;->sT:Lcom/android/launcher3/ShortcutAndWidgetContainer;

    invoke-virtual {v0, p1}, Lcom/android/launcher3/ShortcutAndWidgetContainer;->removeViewAt(I)V

    return-void
.end method

.method public removeViewInLayout(Landroid/view/View;)V
    .locals 1

    .line 771
    invoke-virtual {p0, p1}, Lcom/android/launcher3/CellLayout;->c(Landroid/view/View;)V

    .line 772
    iget-object v0, p0, Lcom/android/launcher3/CellLayout;->sT:Lcom/android/launcher3/ShortcutAndWidgetContainer;

    invoke-virtual {v0, p1}, Lcom/android/launcher3/ShortcutAndWidgetContainer;->removeViewInLayout(Landroid/view/View;)V

    return-void
.end method

.method public removeViews(II)V
    .locals 2

    move v0, p1

    :goto_0
    add-int v1, p1, p2

    if-ge v0, v1, :cond_0

    .line 778
    iget-object v1, p0, Lcom/android/launcher3/CellLayout;->sT:Lcom/android/launcher3/ShortcutAndWidgetContainer;

    invoke-virtual {v1, v0}, Lcom/android/launcher3/ShortcutAndWidgetContainer;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/android/launcher3/CellLayout;->c(Landroid/view/View;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 780
    :cond_0
    iget-object v0, p0, Lcom/android/launcher3/CellLayout;->sT:Lcom/android/launcher3/ShortcutAndWidgetContainer;

    invoke-virtual {v0, p1, p2}, Lcom/android/launcher3/ShortcutAndWidgetContainer;->removeViews(II)V

    return-void
.end method

.method public removeViewsInLayout(II)V
    .locals 2

    move v0, p1

    :goto_0
    add-int v1, p1, p2

    if-ge v0, v1, :cond_0

    .line 786
    iget-object v1, p0, Lcom/android/launcher3/CellLayout;->sT:Lcom/android/launcher3/ShortcutAndWidgetContainer;

    invoke-virtual {v1, v0}, Lcom/android/launcher3/ShortcutAndWidgetContainer;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/android/launcher3/CellLayout;->c(Landroid/view/View;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 788
    :cond_0
    iget-object v0, p0, Lcom/android/launcher3/CellLayout;->sT:Lcom/android/launcher3/ShortcutAndWidgetContainer;

    invoke-virtual {v0, p1, p2}, Lcom/android/launcher3/ShortcutAndWidgetContainer;->removeViewsInLayout(II)V

    return-void
.end method

.method public setBackgroundAlpha(F)V
    .locals 2

    .line 1035
    iget v0, p0, Lcom/android/launcher3/CellLayout;->sz:F

    cmpl-float v0, v0, p1

    if-eqz v0, :cond_0

    .line 1036
    iput p1, p0, Lcom/android/launcher3/CellLayout;->sz:F

    .line 1037
    iget-object p1, p0, Lcom/android/launcher3/CellLayout;->mBackground:Landroid/graphics/drawable/Drawable;

    iget v0, p0, Lcom/android/launcher3/CellLayout;->sz:F

    const/high16 v1, 0x437f0000    # 255.0f

    mul-float v0, v0, v1

    float-to-int v0, v0

    invoke-virtual {p1, v0}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V

    :cond_0
    return-void
.end method

.method public setBindFullScreenWidgetAction(Ljava/lang/String;)V
    .locals 0

    .line 704
    iput-object p1, p0, Lcom/android/launcher3/CellLayout;->sZ:Ljava/lang/String;

    return-void
.end method

.method public setCellDimensions(II)V
    .locals 3

    .line 421
    iput p1, p0, Lcom/android/launcher3/CellLayout;->sj:I

    iput p1, p0, Lcom/android/launcher3/CellLayout;->sl:I

    .line 422
    iput p2, p0, Lcom/android/launcher3/CellLayout;->sk:I

    iput p2, p0, Lcom/android/launcher3/CellLayout;->sm:I

    .line 423
    iget-object p1, p0, Lcom/android/launcher3/CellLayout;->sT:Lcom/android/launcher3/ShortcutAndWidgetContainer;

    iget p2, p0, Lcom/android/launcher3/CellLayout;->sj:I

    iget v0, p0, Lcom/android/launcher3/CellLayout;->sk:I

    iget v1, p0, Lcom/android/launcher3/CellLayout;->sn:I

    iget v2, p0, Lcom/android/launcher3/CellLayout;->so:I

    invoke-virtual {p1, p2, v0, v1, v2}, Lcom/android/launcher3/ShortcutAndWidgetContainer;->setCellDimensions(IIII)V

    return-void
.end method

.method public setDropPending(Z)V
    .locals 0

    .line 442
    iput-boolean p1, p0, Lcom/android/launcher3/CellLayout;->sp:Z

    return-void
.end method

.method public setFixedSize(II)V
    .locals 0

    .line 895
    iput p1, p0, Lcom/android/launcher3/CellLayout;->sC:I

    .line 896
    iput p2, p0, Lcom/android/launcher3/CellLayout;->sD:I

    return-void
.end method

.method public setFolderLeaveBehindCell(II)V
    .locals 5

    .line 608
    invoke-virtual {p0, p1, p2}, Lcom/android/launcher3/CellLayout;->i(II)Landroid/view/View;

    move-result-object v0

    .line 609
    iget-object v1, p0, Lcom/android/launcher3/CellLayout;->sy:Lcom/android/launcher3/folder/f;

    iget-object v2, p0, Lcom/android/launcher3/CellLayout;->pD:Lcom/android/launcher3/Launcher;

    .line 610
    invoke-virtual {v0}, Landroid/view/View;->getMeasuredWidth()I

    move-result v3

    invoke-virtual {v0}, Landroid/view/View;->getPaddingTop()I

    move-result v0

    const/4 v4, 0x0

    .line 609
    invoke-virtual {v1, v2, v4, v3, v0}, Lcom/android/launcher3/folder/f;->a(Lcom/android/launcher3/Launcher;Landroid/view/View;II)V

    .line 612
    iget-object v0, p0, Lcom/android/launcher3/CellLayout;->sy:Lcom/android/launcher3/folder/f;

    iput p1, v0, Lcom/android/launcher3/folder/f;->aaM:I

    .line 613
    iget-object p1, p0, Lcom/android/launcher3/CellLayout;->sy:Lcom/android/launcher3/folder/f;

    iput p2, p1, Lcom/android/launcher3/folder/f;->aaN:I

    .line 614
    invoke-virtual {p0}, Lcom/android/launcher3/CellLayout;->invalidate()V

    return-void
.end method

.method public setGridSize(II)V
    .locals 3

    .line 427
    iput p1, p0, Lcom/android/launcher3/CellLayout;->sn:I

    .line 428
    iput p2, p0, Lcom/android/launcher3/CellLayout;->so:I

    .line 429
    new-instance p1, Lcom/android/launcher3/util/h;

    iget p2, p0, Lcom/android/launcher3/CellLayout;->sn:I

    iget v0, p0, Lcom/android/launcher3/CellLayout;->so:I

    invoke-direct {p1, p2, v0}, Lcom/android/launcher3/util/h;-><init>(II)V

    iput-object p1, p0, Lcom/android/launcher3/CellLayout;->su:Lcom/android/launcher3/util/h;

    .line 430
    new-instance p1, Lcom/android/launcher3/util/h;

    iget p2, p0, Lcom/android/launcher3/CellLayout;->sn:I

    iget v0, p0, Lcom/android/launcher3/CellLayout;->so:I

    invoke-direct {p1, p2, v0}, Lcom/android/launcher3/util/h;-><init>(II)V

    iput-object p1, p0, Lcom/android/launcher3/CellLayout;->sv:Lcom/android/launcher3/util/h;

    .line 431
    iget-object p1, p0, Lcom/android/launcher3/CellLayout;->tv:Ljava/util/Stack;

    invoke-virtual {p1}, Ljava/util/Stack;->clear()V

    .line 432
    iget-object p1, p0, Lcom/android/launcher3/CellLayout;->sT:Lcom/android/launcher3/ShortcutAndWidgetContainer;

    iget p2, p0, Lcom/android/launcher3/CellLayout;->sj:I

    iget v0, p0, Lcom/android/launcher3/CellLayout;->sk:I

    iget v1, p0, Lcom/android/launcher3/CellLayout;->sn:I

    iget v2, p0, Lcom/android/launcher3/CellLayout;->so:I

    invoke-virtual {p1, p2, v0, v1, v2}, Lcom/android/launcher3/ShortcutAndWidgetContainer;->setCellDimensions(IIII)V

    .line 433
    invoke-virtual {p0}, Lcom/android/launcher3/CellLayout;->requestLayout()V

    return-void
.end method

.method public setInvertIfRtl(Z)V
    .locals 1

    .line 438
    iget-object v0, p0, Lcom/android/launcher3/CellLayout;->sT:Lcom/android/launcher3/ShortcutAndWidgetContainer;

    invoke-virtual {v0, p1}, Lcom/android/launcher3/ShortcutAndWidgetContainer;->setInvertIfRtl(Z)V

    return-void
.end method

.method setIsDragOverlapping(Z)V
    .locals 1

    .line 480
    iget-boolean v0, p0, Lcom/android/launcher3/CellLayout;->sH:Z

    if-eq v0, p1, :cond_1

    .line 481
    iput-boolean p1, p0, Lcom/android/launcher3/CellLayout;->sH:Z

    .line 482
    iget-object p1, p0, Lcom/android/launcher3/CellLayout;->mBackground:Landroid/graphics/drawable/Drawable;

    iget-boolean v0, p0, Lcom/android/launcher3/CellLayout;->sH:Z

    if-eqz v0, :cond_0

    sget-object v0, Lcom/android/launcher3/CellLayout;->sA:[I

    goto :goto_0

    :cond_0
    sget-object v0, Lcom/android/launcher3/CellLayout;->sB:[I

    :goto_0
    invoke-virtual {p1, v0}, Landroid/graphics/drawable/Drawable;->setState([I)Z

    .line 484
    invoke-virtual {p0}, Lcom/android/launcher3/CellLayout;->invalidate()V

    :cond_1
    return-void
.end method

.method setItemPlacementDirty(Z)V
    .locals 0

    .line 2560
    iput-boolean p1, p0, Lcom/android/launcher3/CellLayout;->sQ:Z

    return-void
.end method

.method public setNormalFixedSize(IIII)V
    .locals 2

    .line 900
    iget-object v0, p0, Lcom/android/launcher3/CellLayout;->pD:Lcom/android/launcher3/Launcher;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/android/launcher3/CellLayout;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->gT()Lcom/android/launcher3/k;

    move-result-object v0

    iget v0, v0, Lcom/android/launcher3/k;->vm:I

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    mul-int/lit8 v1, v0, 0x2

    sub-int/2addr p1, v1

    .line 901
    iput p1, p0, Lcom/android/launcher3/CellLayout;->sC:I

    .line 902
    iput p2, p0, Lcom/android/launcher3/CellLayout;->sD:I

    .line 903
    iget p1, p0, Lcom/android/launcher3/CellLayout;->sC:I

    iget p2, p0, Lcom/android/launcher3/CellLayout;->sn:I

    div-int/2addr p1, p2

    iget p2, p0, Lcom/android/launcher3/CellLayout;->sD:I

    iget v1, p0, Lcom/android/launcher3/CellLayout;->so:I

    div-int/2addr p2, v1

    invoke-virtual {p0, p1, p2}, Lcom/android/launcher3/CellLayout;->setCellDimensions(II)V

    .line 904
    iput p3, p0, Lcom/android/launcher3/CellLayout;->sE:I

    add-int/2addr p4, v0

    .line 905
    iput p4, p0, Lcom/android/launcher3/CellLayout;->sF:I

    .line 906
    iput v0, p0, Lcom/android/launcher3/CellLayout;->sG:I

    return-void
.end method

.method public setOnInterceptTouchListener(Landroid/view/View$OnTouchListener;)V
    .locals 0

    .line 653
    iput-object p1, p0, Lcom/android/launcher3/CellLayout;->sw:Landroid/view/View$OnTouchListener;

    return-void
.end method

.method public setPressedIcon(Lcom/android/launcher3/BubbleTextView;Landroid/graphics/Bitmap;)V
    .locals 2

    const/4 v0, 0x0

    if-eqz p1, :cond_1

    if-nez p2, :cond_0

    goto :goto_0

    .line 455
    :cond_0
    iget-object v1, p0, Lcom/android/launcher3/CellLayout;->sN:Lcom/android/launcher3/ClickShadowView;

    invoke-virtual {v1, p2}, Lcom/android/launcher3/ClickShadowView;->c(Landroid/graphics/Bitmap;)Z

    move-result p2

    if-eqz p2, :cond_2

    .line 456
    iget-object p2, p0, Lcom/android/launcher3/CellLayout;->sN:Lcom/android/launcher3/ClickShadowView;

    iget-object v1, p0, Lcom/android/launcher3/CellLayout;->sT:Lcom/android/launcher3/ShortcutAndWidgetContainer;

    invoke-virtual {p2, p1, v1, v0}, Lcom/android/launcher3/ClickShadowView;->a(Lcom/android/launcher3/BubbleTextView;Landroid/view/ViewGroup;Landroid/view/View;)V

    .line 458
    iget-object p1, p0, Lcom/android/launcher3/CellLayout;->sN:Lcom/android/launcher3/ClickShadowView;

    invoke-virtual {p1}, Lcom/android/launcher3/ClickShadowView;->hQ()V

    goto :goto_1

    .line 452
    :cond_1
    :goto_0
    iget-object p1, p0, Lcom/android/launcher3/CellLayout;->sN:Lcom/android/launcher3/ClickShadowView;

    invoke-virtual {p1, v0}, Lcom/android/launcher3/ClickShadowView;->c(Landroid/graphics/Bitmap;)Z

    .line 453
    iget-object p1, p0, Lcom/android/launcher3/CellLayout;->sN:Lcom/android/launcher3/ClickShadowView;

    invoke-virtual {p1}, Lcom/android/launcher3/ClickShadowView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->cancel()V

    :cond_2
    :goto_1
    return-void
.end method

.method public setShortcutAndWidgetAlpha(F)V
    .locals 1

    .line 1047
    iget-object v0, p0, Lcom/android/launcher3/CellLayout;->sT:Lcom/android/launcher3/ShortcutAndWidgetContainer;

    invoke-virtual {v0, p1}, Lcom/android/launcher3/ShortcutAndWidgetContainer;->setAlpha(F)V

    return-void
.end method

.method public shouldDelayChildPressedState()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method protected verifyDrawable(Landroid/graphics/drawable/Drawable;)Z
    .locals 1

    .line 1043
    invoke-super {p0, p1}, Landroid/view/ViewGroup;->verifyDrawable(Landroid/graphics/drawable/Drawable;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lcom/android/launcher3/CellLayout;->sq:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/android/launcher3/CellLayout;->mBackground:Landroid/graphics/drawable/Drawable;

    if-ne p1, v0, :cond_0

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
