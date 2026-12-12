.class public Ldef/azn;
.super Ljava/lang/Object;
.source "OverViewQuickEntryTaskUtils.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "OverViewQuickEntryTaskU"

.field private static final bXR:Lcom/mimikko/mimikkoui/task/TaskType;

.field private static final bXS:I = 0x1

.field private static final bXT:I = 0x2

.field private static final bXU:I = 0x3

.field private static final bXV:I = 0x4

.field private static final bXW:I = 0x5

.field private static final bXX:I = 0x6

.field private static final bXY:I = 0x7

.field private static final bXZ:I = 0x8

.field private static final cuf:I = 0x2710


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 40
    sget-object v0, Lcom/mimikko/mimikkoui/task/TaskType;->OVERVIEW_QUICK_ENTRY:Lcom/mimikko/mimikkoui/task/TaskType;

    sput-object v0, Ldef/azn;->bXR:Lcom/mimikko/mimikkoui/task/TaskType;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static G(Landroid/app/Activity;)Z
    .locals 6
    .param p0    # Landroid/app/Activity;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 76
    invoke-static {}, Lcom/mimikko/mimikkoui/task/b;->asG()Lcom/mimikko/mimikkoui/task/b;

    move-result-object v0

    sget-object v1, Ldef/azn;->bXR:Lcom/mimikko/mimikkoui/task/TaskType;

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Lcom/mimikko/mimikkoui/task/b;->a(Lcom/mimikko/mimikkoui/task/TaskType;I)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 77
    invoke-static {}, Lcom/mimikko/mimikkoui/task/b;->asG()Lcom/mimikko/mimikkoui/task/b;

    move-result-object v0

    sget-object v3, Ldef/azn;->bXR:Lcom/mimikko/mimikkoui/task/TaskType;

    invoke-virtual {v0, v3}, Lcom/mimikko/mimikkoui/task/b;->c(Lcom/mimikko/mimikkoui/task/TaskType;)Lcom/mimikko/mimikkoui/task/TaskEvent;

    move-result-object v0

    const-string v3, "OverViewQuickEntryTaskU"

    .line 78
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "tipLongClickWorkspace "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    if-nez v0, :cond_0

    return v1

    .line 82
    :cond_0
    invoke-static {p0}, Ldef/bhk;->gm(Landroid/content/Context;)I

    move-result v3

    div-int/lit8 v3, v3, 0x2

    const/high16 v4, 0x42a00000    # 80.0f

    invoke-static {p0, v4}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v4

    sub-int/2addr v3, v4

    .line 83
    new-instance v4, Lcom/mimikko/mimikkoui/task/ui/b;

    invoke-direct {v4, p0, v0}, Lcom/mimikko/mimikkoui/task/ui/b;-><init>(Landroid/content/Context;Lcom/mimikko/mimikkoui/task/TaskEvent;)V

    .line 84
    invoke-virtual {v4, v2}, Lcom/mimikko/mimikkoui/task/ui/b;->nB(I)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object v0

    sget v4, Lcom/android/launcher3/ba$h;->guide_imge_long_click:I

    const/16 v5, 0x10

    .line 85
    invoke-virtual {v0, v4, v5, v1, v3}, Lcom/mimikko/mimikkoui/task/ui/b;->q(IIII)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object v0

    .line 86
    invoke-static {v2}, Ldef/azn;->lR(I)I

    move-result v2

    const/16 v3, 0x90

    const/high16 v4, 0x42000000    # 32.0f

    .line 88
    invoke-static {p0, v4}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v4

    .line 86
    invoke-virtual {v0, v2, v3, v1, v4}, Lcom/mimikko/mimikkoui/task/ui/b;->s(IIII)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object v0

    .line 89
    invoke-virtual {v0, p0}, Lcom/mimikko/mimikkoui/task/ui/b;->aa(Landroid/app/Activity;)V

    :cond_1
    return v1
.end method

.method private static a(Landroid/content/Context;Landroid/graphics/Rect;Landroid/graphics/Rect;)Landroid/util/Pair;
    .locals 7
    .param p0    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p1    # Landroid/graphics/Rect;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Landroid/graphics/Rect;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Landroid/graphics/Rect;",
            "Landroid/graphics/Rect;",
            ")",
            "Landroid/util/Pair<",
            "Landroid/graphics/drawable/Drawable;",
            "Landroid/graphics/Rect;",
            ">;"
        }
    .end annotation

    .line 201
    sget v0, Lcom/android/launcher3/ba$h;->ic_guide_arrow_rotate:I

    .line 202
    invoke-static {p0, v0}, Ldef/bgo;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    check-cast p0, Landroid/graphics/drawable/RotateDrawable;

    .line 203
    invoke-virtual {p0}, Landroid/graphics/drawable/RotateDrawable;->getIntrinsicWidth()I

    move-result v0

    .line 204
    invoke-virtual {p0}, Landroid/graphics/drawable/RotateDrawable;->getIntrinsicHeight()I

    move-result v1

    .line 205
    new-instance v2, Landroid/graphics/Rect;

    invoke-direct {v2}, Landroid/graphics/Rect;-><init>()V

    .line 206
    invoke-virtual {p1}, Landroid/graphics/Rect;->centerX()I

    move-result v3

    div-int/lit8 v4, v0, 0x2

    sub-int/2addr v3, v4

    iget v5, p2, Landroid/graphics/Rect;->left:I

    if-ge v3, v5, :cond_0

    .line 207
    iget v3, p2, Landroid/graphics/Rect;->left:I

    iput v3, v2, Landroid/graphics/Rect;->left:I

    goto :goto_0

    .line 208
    :cond_0
    invoke-virtual {p1}, Landroid/graphics/Rect;->centerX()I

    move-result v3

    add-int/2addr v3, v4

    iget v5, p2, Landroid/graphics/Rect;->right:I

    if-le v3, v5, :cond_1

    .line 209
    iget v3, p2, Landroid/graphics/Rect;->right:I

    sub-int/2addr v3, v0

    iput v3, v2, Landroid/graphics/Rect;->left:I

    goto :goto_0

    .line 211
    :cond_1
    invoke-virtual {p1}, Landroid/graphics/Rect;->centerX()I

    move-result v3

    sub-int/2addr v3, v4

    iput v3, v2, Landroid/graphics/Rect;->left:I

    .line 213
    :goto_0
    iget v3, v2, Landroid/graphics/Rect;->left:I

    add-int/2addr v3, v0

    iput v3, v2, Landroid/graphics/Rect;->right:I

    .line 214
    invoke-virtual {p1}, Landroid/graphics/Rect;->centerY()I

    move-result v0

    invoke-virtual {p2}, Landroid/graphics/Rect;->centerY()I

    move-result v3

    if-ge v0, v3, :cond_2

    .line 215
    iget v0, p2, Landroid/graphics/Rect;->top:I

    iput v0, v2, Landroid/graphics/Rect;->top:I

    goto :goto_1

    .line 217
    :cond_2
    iget v0, p2, Landroid/graphics/Rect;->bottom:I

    sub-int/2addr v0, v1

    iput v0, v2, Landroid/graphics/Rect;->top:I

    .line 219
    :goto_1
    iget p2, p2, Landroid/graphics/Rect;->top:I

    add-int/2addr p2, v1

    iput p2, v2, Landroid/graphics/Rect;->bottom:I

    .line 222
    invoke-virtual {p1}, Landroid/graphics/Rect;->centerX()I

    move-result p2

    invoke-virtual {v2}, Landroid/graphics/Rect;->centerX()I

    move-result v0

    sub-int/2addr p2, v0

    .line 223
    invoke-virtual {p1}, Landroid/graphics/Rect;->centerY()I

    move-result p1

    invoke-virtual {v2}, Landroid/graphics/Rect;->centerY()I

    move-result v0

    sub-int/2addr p1, v0

    if-nez p2, :cond_4

    if-lez p1, :cond_3

    const/16 p1, 0x1388

    .line 226
    invoke-virtual {p0, p1}, Landroid/graphics/drawable/RotateDrawable;->setLevel(I)Z

    goto :goto_3

    :cond_3
    const/4 p1, 0x0

    .line 228
    invoke-virtual {p0, p1}, Landroid/graphics/drawable/RotateDrawable;->setLevel(I)Z

    goto :goto_3

    :cond_4
    if-eqz p1, :cond_8

    int-to-float v0, p2

    int-to-float v1, p1

    div-float/2addr v0, v1

    .line 232
    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    float-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->atan(D)D

    move-result-wide v0

    const-wide v3, 0x401921fb54442d18L    # 6.283185307179586

    if-gez p2, :cond_5

    if-gez p1, :cond_5

    sub-double v0, v3, v0

    goto :goto_2

    :cond_5
    if-lez p2, :cond_6

    if-gez p1, :cond_6

    goto :goto_2

    :cond_6
    const-wide v5, 0x400921fb54442d18L    # Math.PI

    if-gez p2, :cond_7

    if-lez p1, :cond_7

    add-double/2addr v0, v5

    goto :goto_2

    :cond_7
    const/4 p1, 0x0

    sub-double v0, v5, v0

    :goto_2
    const-wide p1, 0x40c3880000000000L    # 10000.0

    mul-double v0, v0, p1

    div-double/2addr v0, v3

    .line 243
    invoke-static {v0, v1}, Ljava/lang/Math;->ceil(D)D

    move-result-wide p1

    double-to-int p1, p1

    const-string p2, "OverViewQuickEntryTaskU"

    .line 244
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "getArrowDrawable rotation="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p2, v0}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 245
    invoke-virtual {p0, p1}, Landroid/graphics/drawable/RotateDrawable;->setLevel(I)Z

    .line 248
    :cond_8
    :goto_3
    new-instance p1, Landroid/util/Pair;

    invoke-direct {p1, p0, v2}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object p1
.end method

.method private static a(Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;Landroid/view/View;Lcom/mimikko/mimikkoui/task/ui/b;ILcom/mimikko/mimikkoui/task/ui/d;)V
    .locals 8
    .param p0    # Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p1    # Landroid/view/View;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 262
    invoke-static {p1}, Ldef/bhv;->cb(Landroid/view/View;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 267
    :cond_0
    new-instance v1, Landroid/graphics/Rect;

    invoke-direct {v1}, Landroid/graphics/Rect;-><init>()V

    .line 268
    invoke-virtual {p1, v1}, Landroid/view/View;->getGlobalVisibleRect(Landroid/graphics/Rect;)Z

    .line 271
    invoke-static {p0}, Ldef/azn;->l(Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;)Landroid/graphics/Rect;

    move-result-object p1

    .line 272
    invoke-virtual {p1}, Landroid/graphics/Rect;->width()I

    move-result v2

    .line 275
    invoke-static {p0, v1, p1}, Ldef/azn;->a(Landroid/content/Context;Landroid/graphics/Rect;Landroid/graphics/Rect;)Landroid/util/Pair;

    move-result-object v3

    .line 280
    invoke-virtual {v1}, Landroid/graphics/Rect;->centerY()I

    move-result v4

    invoke-virtual {p1}, Landroid/graphics/Rect;->centerY()I

    move-result p1

    const/high16 v5, 0x41200000    # 10.0f

    if-ge v4, p1, :cond_1

    .line 281
    iget-object p1, v3, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast p1, Landroid/graphics/Rect;

    iget p1, p1, Landroid/graphics/Rect;->bottom:I

    .line 282
    invoke-static {p0, v5}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v4

    add-int/2addr p1, v4

    const/16 v4, 0x14

    const/16 v5, 0x80

    goto :goto_0

    .line 286
    :cond_1
    invoke-static {p0}, Ldef/bhk;->gm(Landroid/content/Context;)I

    move-result p1

    iget-object v4, v3, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v4, Landroid/graphics/Rect;

    iget v4, v4, Landroid/graphics/Rect;->top:I

    sub-int/2addr p1, v4

    .line 287
    invoke-static {p0, v5}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v4

    add-int/2addr p1, v4

    const/16 v4, 0x18

    const/16 v5, 0x40

    .line 292
    :goto_0
    invoke-virtual {p2, p3}, Lcom/mimikko/mimikkoui/task/ui/b;->nB(I)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p2

    const/4 v6, 0x1

    .line 293
    invoke-virtual {p2, v6}, Lcom/mimikko/mimikkoui/task/ui/b;->eC(Z)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p2

    iget v6, v1, Landroid/graphics/Rect;->left:I

    iget v1, v1, Landroid/graphics/Rect;->top:I

    const/4 v7, 0x5

    .line 294
    invoke-virtual {p2, v0, v7, v6, v1}, Lcom/mimikko/mimikkoui/task/ui/b;->a(Landroid/graphics/drawable/Drawable;III)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p2

    iget-object v0, v3, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v0, Landroid/graphics/drawable/Drawable;

    iget-object v1, v3, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v1, Landroid/graphics/Rect;

    iget v1, v1, Landroid/graphics/Rect;->left:I

    iget-object v3, v3, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v3, Landroid/graphics/Rect;

    iget v3, v3, Landroid/graphics/Rect;->top:I

    .line 295
    invoke-virtual {p2, v0, v7, v1, v3}, Lcom/mimikko/mimikkoui/task/ui/b;->b(Landroid/graphics/drawable/Drawable;III)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p2

    .line 296
    invoke-static {p3}, Ldef/azn;->lR(I)I

    move-result p3

    const/4 v0, 0x0

    invoke-virtual {p2, p3, v4, v0, p1}, Lcom/mimikko/mimikkoui/task/ui/b;->s(IIII)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p1

    .line 297
    invoke-virtual {p1, v2}, Lcom/mimikko/mimikkoui/task/ui/b;->nC(I)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p1

    const p2, 0x800003

    .line 298
    invoke-virtual {p1, p2}, Lcom/mimikko/mimikkoui/task/ui/b;->nD(I)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p1

    .line 299
    invoke-virtual {p1, v5}, Lcom/mimikko/mimikkoui/task/ui/b;->nE(I)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p1

    new-instance p2, Ldef/-$$Lambda$azn$3PfaGOWgYmXAEzO1dipu_08apSo;

    invoke-direct {p2, p4}, Ldef/-$$Lambda$azn$3PfaGOWgYmXAEzO1dipu_08apSo;-><init>(Lcom/mimikko/mimikkoui/task/ui/d;)V

    .line 300
    invoke-virtual {p1, p0, p2}, Lcom/mimikko/mimikkoui/task/ui/b;->a(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/d;)V

    return-void
.end method

.method private static synthetic a(Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;Lcom/mimikko/mimikkoui/task/ui/b;I)V
    .locals 0

    .line 168
    invoke-static {p1, p0}, Ldef/azn;->f(Lcom/mimikko/mimikkoui/task/ui/b;Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;)V

    return-void
.end method

.method private static a(Lcom/mimikko/mimikkoui/task/ui/b;Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;)V
    .locals 3
    .param p0    # Lcom/mimikko/mimikkoui/task/ui/b;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p1    # Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 133
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->aiB()Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar;

    move-result-object v0

    .line 135
    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar;->getSystemSettingButton()Landroid/widget/ImageView;

    move-result-object v0

    .line 136
    new-instance v1, Ldef/-$$Lambda$azn$U8fvb2K4_a5SVzSWmLLFSJ9JiTY;

    invoke-direct {v1, p1}, Ldef/-$$Lambda$azn$U8fvb2K4_a5SVzSWmLLFSJ9JiTY;-><init>(Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;)V

    const/4 v2, 0x3

    invoke-static {p1, v0, p0, v2, v1}, Ldef/azn;->a(Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;Landroid/view/View;Lcom/mimikko/mimikkoui/task/ui/b;ILcom/mimikko/mimikkoui/task/ui/d;)V

    return-void
.end method

.method private static synthetic a(Lcom/mimikko/mimikkoui/task/ui/d;Lcom/mimikko/mimikkoui/task/ui/b;I)V
    .locals 0

    if-eqz p0, :cond_0

    .line 302
    invoke-interface {p0, p1, p2}, Lcom/mimikko/mimikkoui/task/ui/d;->onNextStep(Lcom/mimikko/mimikkoui/task/ui/b;I)V

    :cond_0
    return-void
.end method

.method private static synthetic b(Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;Lcom/mimikko/mimikkoui/task/ui/b;I)V
    .locals 0

    .line 161
    invoke-static {p1, p0}, Ldef/azn;->e(Lcom/mimikko/mimikkoui/task/ui/b;Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;)V

    return-void
.end method

.method private static b(Lcom/mimikko/mimikkoui/task/ui/b;Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;)V
    .locals 3
    .param p0    # Lcom/mimikko/mimikkoui/task/ui/b;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p1    # Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 142
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->jv()Landroid/view/ViewGroup;

    move-result-object v0

    .line 143
    sget v1, Lcom/android/launcher3/ba$j;->settings_button:I

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 144
    new-instance v1, Ldef/-$$Lambda$azn$3coOLBHTld275BvJnd8GiiQmiE8;

    invoke-direct {v1, p1}, Ldef/-$$Lambda$azn$3coOLBHTld275BvJnd8GiiQmiE8;-><init>(Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;)V

    const/4 v2, 0x4

    invoke-static {p1, v0, p0, v2, v1}, Ldef/azn;->a(Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;Landroid/view/View;Lcom/mimikko/mimikkoui/task/ui/b;ILcom/mimikko/mimikkoui/task/ui/d;)V

    return-void
.end method

.method private static synthetic c(Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;Lcom/mimikko/mimikkoui/task/ui/b;I)V
    .locals 0

    .line 153
    invoke-static {p1, p0}, Ldef/azn;->d(Lcom/mimikko/mimikkoui/task/ui/b;Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;)V

    return-void
.end method

.method private static c(Lcom/mimikko/mimikkoui/task/ui/b;Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;)V
    .locals 3
    .param p0    # Lcom/mimikko/mimikkoui/task/ui/b;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p1    # Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 150
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->jv()Landroid/view/ViewGroup;

    move-result-object v0

    .line 151
    sget v1, Lcom/android/launcher3/ba$j;->app_hide_button:I

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 152
    new-instance v1, Ldef/-$$Lambda$azn$kiltHlLx5N2dEXB1Onl2M4KEles;

    invoke-direct {v1, p1}, Ldef/-$$Lambda$azn$kiltHlLx5N2dEXB1Onl2M4KEles;-><init>(Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;)V

    const/4 v2, 0x5

    invoke-static {p1, v0, p0, v2, v1}, Ldef/azn;->a(Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;Landroid/view/View;Lcom/mimikko/mimikkoui/task/ui/b;ILcom/mimikko/mimikkoui/task/ui/d;)V

    return-void
.end method

.method private static synthetic d(Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;Lcom/mimikko/mimikkoui/task/ui/b;I)V
    .locals 0

    .line 145
    invoke-static {p1, p0}, Ldef/azn;->c(Lcom/mimikko/mimikkoui/task/ui/b;Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;)V

    return-void
.end method

.method public static d(Lcom/mimikko/mimikkoui/task/ui/b;Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;)V
    .locals 3
    .param p0    # Lcom/mimikko/mimikkoui/task/ui/b;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p1    # Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 158
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->jv()Landroid/view/ViewGroup;

    move-result-object v0

    .line 159
    sget v1, Lcom/android/launcher3/ba$j;->widget_button:I

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 160
    new-instance v1, Ldef/-$$Lambda$azn$urSaJQdIrD-2oLMyZJBMfhMR8To;

    invoke-direct {v1, p1}, Ldef/-$$Lambda$azn$urSaJQdIrD-2oLMyZJBMfhMR8To;-><init>(Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;)V

    const/4 v2, 0x6

    invoke-static {p1, v0, p0, v2, v1}, Ldef/azn;->a(Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;Landroid/view/View;Lcom/mimikko/mimikkoui/task/ui/b;ILcom/mimikko/mimikkoui/task/ui/d;)V

    return-void
.end method

.method private static synthetic e(Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;Lcom/mimikko/mimikkoui/task/ui/b;I)V
    .locals 0

    .line 137
    invoke-static {p1, p0}, Ldef/azn;->b(Lcom/mimikko/mimikkoui/task/ui/b;Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;)V

    return-void
.end method

.method private static e(Lcom/mimikko/mimikkoui/task/ui/b;Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;)V
    .locals 3
    .param p0    # Lcom/mimikko/mimikkoui/task/ui/b;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p1    # Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 165
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->jv()Landroid/view/ViewGroup;

    move-result-object v0

    .line 166
    sget v1, Lcom/android/launcher3/ba$j;->sign_button:I

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 167
    new-instance v1, Ldef/-$$Lambda$azn$-fyTq43UnQDVhrUp8OtzC4SvXmQ;

    invoke-direct {v1, p1}, Ldef/-$$Lambda$azn$-fyTq43UnQDVhrUp8OtzC4SvXmQ;-><init>(Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;)V

    const/4 v2, 0x7

    invoke-static {p1, v0, p0, v2, v1}, Ldef/azn;->a(Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;Landroid/view/View;Lcom/mimikko/mimikkoui/task/ui/b;ILcom/mimikko/mimikkoui/task/ui/d;)V

    return-void
.end method

.method private static synthetic f(Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;Lcom/mimikko/mimikkoui/task/ui/b;I)V
    .locals 0

    .line 127
    invoke-static {p1, p0}, Ldef/azn;->a(Lcom/mimikko/mimikkoui/task/ui/b;Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;)V

    return-void
.end method

.method private static f(Lcom/mimikko/mimikkoui/task/ui/b;Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;)V
    .locals 5

    .line 177
    invoke-static {p1}, Ldef/bhk;->gm(Landroid/content/Context;)I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    const/high16 v1, 0x42a00000    # 80.0f

    invoke-static {p1, v1}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v1

    sub-int/2addr v0, v1

    const/16 v1, 0x8

    .line 178
    invoke-virtual {p0, v1}, Lcom/mimikko/mimikkoui/task/ui/b;->nB(I)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p0

    sget v2, Lcom/android/launcher3/ba$h;->guide_imge_long_click:I

    const/4 v3, 0x0

    const/16 v4, 0x10

    .line 179
    invoke-virtual {p0, v2, v4, v3, v0}, Lcom/mimikko/mimikkoui/task/ui/b;->q(IIII)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p0

    .line 180
    invoke-static {v1}, Ldef/azn;->lR(I)I

    move-result v0

    const/high16 v1, 0x42000000    # 32.0f

    .line 182
    invoke-static {p1, v1}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result p1

    const/16 v1, 0x90

    .line 180
    invoke-virtual {p0, v0, v1, v3, p1}, Lcom/mimikko/mimikkoui/task/ui/b;->s(IIII)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p0

    .line 183
    invoke-virtual {p0, v3}, Lcom/mimikko/mimikkoui/task/ui/b;->nE(I)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p0

    .line 184
    invoke-virtual {p0, v3}, Lcom/mimikko/mimikkoui/task/ui/b;->nC(I)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p0

    const/16 p1, 0x11

    .line 185
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/task/ui/b;->nD(I)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p0

    const/4 p1, 0x0

    .line 186
    invoke-virtual {p0, p1, v3, v3, v3}, Lcom/mimikko/mimikkoui/task/ui/b;->b(Landroid/graphics/drawable/Drawable;III)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p0

    .line 187
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/task/ui/b;->a(Lcom/mimikko/mimikkoui/task/ui/d;)V

    return-void
.end method

.method private static l(Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;)Landroid/graphics/Rect;
    .locals 2
    .param p0    # Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 96
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->jt()Lcom/android/launcher3/Workspace;

    move-result-object v0

    .line 97
    invoke-virtual {v0}, Lcom/android/launcher3/Workspace;->getCurrentPage()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/launcher3/Workspace;->ah(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/android/launcher3/CellLayout;

    .line 99
    invoke-virtual {v0}, Lcom/android/launcher3/CellLayout;->hz()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 100
    invoke-virtual {v0}, Lcom/android/launcher3/CellLayout;->getShortcutsAndWidgets()Lcom/android/launcher3/ShortcutAndWidgetContainer;

    move-result-object v0

    .line 102
    :cond_0
    new-instance v1, Landroid/graphics/Rect;

    invoke-direct {v1}, Landroid/graphics/Rect;-><init>()V

    .line 103
    invoke-virtual {v0, v1}, Landroid/view/View;->getGlobalVisibleRect(Landroid/graphics/Rect;)Z

    const/high16 v0, 0x41600000    # 14.0f

    .line 104
    invoke-static {p0, v0}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result p0

    .line 105
    invoke-virtual {v1, p0, p0}, Landroid/graphics/Rect;->inset(II)V

    return-object v1
.end method

.method private static lR(I)I
    .locals 3
    .annotation build Landroid/support/annotation/StringRes;
    .end annotation

    packed-switch p0, :pswitch_data_0

    .line 65
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "OverViewQuickEntryTaskU, illegal step = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 63
    :pswitch_0
    sget p0, Lcom/android/launcher3/ba$q;->guide_tip_overview_quick_entry_08:I

    return p0

    .line 62
    :pswitch_1
    sget p0, Lcom/android/launcher3/ba$q;->guide_tip_overview_quick_entry_07:I

    return p0

    .line 61
    :pswitch_2
    sget p0, Lcom/android/launcher3/ba$q;->guide_tip_overview_quick_entry_06:I

    return p0

    .line 60
    :pswitch_3
    sget p0, Lcom/android/launcher3/ba$q;->guide_tip_overview_quick_entry_05:I

    return p0

    .line 59
    :pswitch_4
    sget p0, Lcom/android/launcher3/ba$q;->guide_tip_overview_quick_entry_04:I

    return p0

    .line 58
    :pswitch_5
    sget p0, Lcom/android/launcher3/ba$q;->guide_tip_overview_quick_entry_03:I

    return p0

    .line 57
    :pswitch_6
    sget p0, Lcom/android/launcher3/ba$q;->guide_tip_overview_quick_entry_02:I

    return p0

    .line 56
    :pswitch_7
    sget p0, Lcom/android/launcher3/ba$q;->guide_tip_overview_quick_entry_01:I

    return p0

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public static synthetic lambda$-fyTq43UnQDVhrUp8OtzC4SvXmQ(Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;Lcom/mimikko/mimikkoui/task/ui/b;I)V
    .locals 0

    invoke-static {p0, p1, p2}, Ldef/azn;->a(Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;Lcom/mimikko/mimikkoui/task/ui/b;I)V

    return-void
.end method

.method public static synthetic lambda$3PfaGOWgYmXAEzO1dipu_08apSo(Lcom/mimikko/mimikkoui/task/ui/d;Lcom/mimikko/mimikkoui/task/ui/b;I)V
    .locals 0

    invoke-static {p0, p1, p2}, Ldef/azn;->a(Lcom/mimikko/mimikkoui/task/ui/d;Lcom/mimikko/mimikkoui/task/ui/b;I)V

    return-void
.end method

.method public static synthetic lambda$3coOLBHTld275BvJnd8GiiQmiE8(Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;Lcom/mimikko/mimikkoui/task/ui/b;I)V
    .locals 0

    invoke-static {p0, p1, p2}, Ldef/azn;->d(Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;Lcom/mimikko/mimikkoui/task/ui/b;I)V

    return-void
.end method

.method public static synthetic lambda$TvLx4_sfY75wOfapsDjHRCnuQ4c(Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;Lcom/mimikko/mimikkoui/task/ui/b;I)V
    .locals 0

    invoke-static {p0, p1, p2}, Ldef/azn;->f(Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;Lcom/mimikko/mimikkoui/task/ui/b;I)V

    return-void
.end method

.method public static synthetic lambda$U8fvb2K4_a5SVzSWmLLFSJ9JiTY(Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;Lcom/mimikko/mimikkoui/task/ui/b;I)V
    .locals 0

    invoke-static {p0, p1, p2}, Ldef/azn;->e(Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;Lcom/mimikko/mimikkoui/task/ui/b;I)V

    return-void
.end method

.method public static synthetic lambda$kiltHlLx5N2dEXB1Onl2M4KEles(Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;Lcom/mimikko/mimikkoui/task/ui/b;I)V
    .locals 0

    invoke-static {p0, p1, p2}, Ldef/azn;->c(Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;Lcom/mimikko/mimikkoui/task/ui/b;I)V

    return-void
.end method

.method public static synthetic lambda$urSaJQdIrD-2oLMyZJBMfhMR8To(Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;Lcom/mimikko/mimikkoui/task/ui/b;I)V
    .locals 0

    invoke-static {p0, p1, p2}, Ldef/azn;->b(Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;Lcom/mimikko/mimikkoui/task/ui/b;I)V

    return-void
.end method

.method public static m(Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;)V
    .locals 5
    .param p0    # Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 117
    invoke-static {}, Lcom/mimikko/mimikkoui/task/b;->asG()Lcom/mimikko/mimikkoui/task/b;

    move-result-object v0

    sget-object v1, Ldef/azn;->bXR:Lcom/mimikko/mimikkoui/task/TaskType;

    const/4 v2, 0x2

    invoke-virtual {v0, v1, v2}, Lcom/mimikko/mimikkoui/task/b;->a(Lcom/mimikko/mimikkoui/task/TaskType;I)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 118
    invoke-static {}, Lcom/mimikko/mimikkoui/task/b;->asG()Lcom/mimikko/mimikkoui/task/b;

    move-result-object v0

    sget-object v1, Ldef/azn;->bXR:Lcom/mimikko/mimikkoui/task/TaskType;

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/task/b;->c(Lcom/mimikko/mimikkoui/task/TaskType;)Lcom/mimikko/mimikkoui/task/TaskEvent;

    move-result-object v0

    const-string v1, "OverViewQuickEntryTaskU"

    .line 119
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "tipLongClickWorkspace "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    if-nez v0, :cond_0

    return-void

    .line 123
    :cond_0
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->aiB()Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar;

    move-result-object v1

    .line 125
    invoke-virtual {v1}, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar;->getHelpButton()Landroid/widget/ImageView;

    move-result-object v1

    new-instance v3, Lcom/mimikko/mimikkoui/task/ui/b;

    invoke-direct {v3, p0, v0}, Lcom/mimikko/mimikkoui/task/ui/b;-><init>(Landroid/content/Context;Lcom/mimikko/mimikkoui/task/TaskEvent;)V

    new-instance v0, Ldef/-$$Lambda$azn$TvLx4_sfY75wOfapsDjHRCnuQ4c;

    invoke-direct {v0, p0}, Ldef/-$$Lambda$azn$TvLx4_sfY75wOfapsDjHRCnuQ4c;-><init>(Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;)V

    invoke-static {p0, v1, v3, v2, v0}, Ldef/azn;->a(Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;Landroid/view/View;Lcom/mimikko/mimikkoui/task/ui/b;ILcom/mimikko/mimikkoui/task/ui/d;)V

    :cond_1
    return-void
.end method
