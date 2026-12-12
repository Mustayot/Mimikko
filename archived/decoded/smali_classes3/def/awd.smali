.class public Ldef/awd;
.super Ljava/lang/Object;
.source "CheckInTaskUtils.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "CheckInTaskUtils"

.field private static final bXR:Lcom/mimikko/mimikkoui/task/TaskType;

.field private static final bXS:I = 0x1

.field private static final bXT:I = 0x2

.field private static final bXU:I = 0x3

.field private static final bXV:I = 0x4

.field private static final bXW:I = 0x5

.field private static final bXX:I = 0x6

.field private static final bXY:I = 0x7

.field private static final bXZ:I = 0x8

.field private static final bYa:I = 0x9

.field private static bYb:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 37
    sget-object v0, Lcom/mimikko/mimikkoui/task/TaskType;->CHECK_IN:Lcom/mimikko/mimikkoui/task/TaskType;

    sput-object v0, Ldef/awd;->bXR:Lcom/mimikko/mimikkoui/task/TaskType;

    const/4 v0, 0x0

    .line 50
    sput v0, Ldef/awd;->bYb:I

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a(Landroid/app/Activity;Landroid/app/Dialog;)V
    .locals 4
    .param p0    # Landroid/app/Activity;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p1    # Landroid/app/Dialog;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 209
    invoke-static {}, Lcom/mimikko/mimikkoui/task/b;->asG()Lcom/mimikko/mimikkoui/task/b;

    move-result-object v0

    sget-object v1, Ldef/awd;->bXR:Lcom/mimikko/mimikkoui/task/TaskType;

    const/4 v2, 0x4

    invoke-virtual {v0, v1, v2}, Lcom/mimikko/mimikkoui/task/b;->a(Lcom/mimikko/mimikkoui/task/TaskType;I)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 210
    invoke-static {}, Lcom/mimikko/mimikkoui/task/b;->asG()Lcom/mimikko/mimikkoui/task/b;

    move-result-object v0

    sget-object v1, Ldef/awd;->bXR:Lcom/mimikko/mimikkoui/task/TaskType;

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/task/b;->c(Lcom/mimikko/mimikkoui/task/TaskType;)Lcom/mimikko/mimikkoui/task/TaskEvent;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    const-string v1, "CheckInTaskUtils"

    .line 214
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "checkAndTipCheckInStep4: dialog.type="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v3

    iget v3, v3, Landroid/view/WindowManager$LayoutParams;->type:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v1, 0x1

    .line 216
    sput v1, Ldef/awd;->bYb:I

    .line 217
    new-instance v1, Lcom/mimikko/mimikkoui/task/ui/b;

    invoke-direct {v1, p0, v0}, Lcom/mimikko/mimikkoui/task/ui/b;-><init>(Landroid/content/Context;Lcom/mimikko/mimikkoui/task/TaskEvent;)V

    invoke-static {p0, p1, v1}, Ldef/awd;->a(Landroid/app/Activity;Landroid/app/Dialog;Lcom/mimikko/mimikkoui/task/ui/b;)V

    :cond_1
    return-void
.end method

.method private static a(Landroid/app/Activity;Landroid/app/Dialog;Lcom/mimikko/mimikkoui/task/ui/b;)V
    .locals 6
    .param p0    # Landroid/app/Activity;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p1    # Landroid/app/Dialog;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 223
    sget v0, Ldef/awd;->bYb:I

    const/4 v1, 0x5

    if-ge v0, v1, :cond_0

    .line 224
    invoke-static {p0, p1, p2}, Ldef/awd;->b(Landroid/app/Activity;Landroid/app/Dialog;Lcom/mimikko/mimikkoui/task/ui/b;)V

    .line 227
    :cond_0
    invoke-static {p1}, Lcom/mimikko/mimikkoui/task/h;->a(Landroid/app/Dialog;)Landroid/util/Pair;

    move-result-object v0

    .line 228
    iget-object v2, v0, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v2, Landroid/graphics/Rect;

    .line 229
    iget-object v0, v0, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v0, Landroid/graphics/drawable/Drawable;

    .line 231
    invoke-static {p0}, Ldef/bhk;->gl(Landroid/content/Context;)I

    move-result v3

    iget v4, v2, Landroid/graphics/Rect;->right:I

    sub-int/2addr v3, v4

    const/high16 v4, 0x40a00000    # 5.0f

    invoke-static {p0, v4}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v4

    sub-int/2addr v3, v4

    .line 232
    iget v4, v2, Landroid/graphics/Rect;->bottom:I

    const/high16 v5, 0x42200000    # 40.0f

    invoke-static {p0, v5}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v5

    sub-int/2addr v4, v5

    const/4 v5, 0x4

    .line 233
    invoke-virtual {p2, v5}, Lcom/mimikko/mimikkoui/task/ui/b;->nB(I)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p2

    .line 234
    invoke-virtual {p1}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p2, p1}, Lcom/mimikko/mimikkoui/task/ui/b;->c(Landroid/view/Window;)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p1

    iget p2, v2, Landroid/graphics/Rect;->left:I

    iget v2, v2, Landroid/graphics/Rect;->top:I

    .line 235
    invoke-virtual {p1, v0, v1, p2, v2}, Lcom/mimikko/mimikkoui/task/ui/b;->a(Landroid/graphics/drawable/Drawable;III)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p1

    sget p2, Ldef/auu$h;->guide_imge_click:I

    const/4 v0, 0x6

    .line 236
    invoke-virtual {p1, p2, v0, v3, v4}, Lcom/mimikko/mimikkoui/task/ui/b;->r(IIII)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p1

    .line 237
    invoke-static {v5}, Ldef/awd;->kd(I)I

    move-result p2

    const/16 v0, 0x82

    const/4 v1, 0x0

    const/high16 v2, 0x41a00000    # 20.0f

    .line 238
    invoke-static {p0, v2}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v2

    .line 237
    invoke-virtual {p1, p2, v0, v1, v2}, Lcom/mimikko/mimikkoui/task/ui/b;->s(IIII)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p1

    .line 239
    invoke-virtual {p1, p0}, Lcom/mimikko/mimikkoui/task/ui/b;->aa(Landroid/app/Activity;)V

    return-void
.end method

.method public static a(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;)V
    .locals 8
    .param p0    # Landroid/app/Activity;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p1    # Lcom/mimikko/mimikkoui/task/ui/b;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 78
    sget v0, Ldef/auu$i;->button_sign:I

    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/dd/processbutton/iml/ActionProcessButton;

    .line 79
    invoke-static {v0}, Ldef/bhv;->cb(Landroid/view/View;)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    if-nez v1, :cond_0

    const-string p0, "CheckInTaskUtils"

    const-string p1, "tipCheckInStep1 targetDrawable is null"

    .line 81
    invoke-static {p0, p1}, Ldef/bgl;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    const-string v2, "CheckInTaskUtils"

    const-string v3, "updateCheckInStep2: "

    .line 84
    invoke-static {v2, v3}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 85
    new-instance v2, Landroid/graphics/Rect;

    invoke-direct {v2}, Landroid/graphics/Rect;-><init>()V

    .line 86
    invoke-virtual {v0, v2}, Lcom/dd/processbutton/iml/ActionProcessButton;->getGlobalVisibleRect(Landroid/graphics/Rect;)Z

    const/high16 v3, 0x41200000    # 10.0f

    .line 88
    invoke-static {p0, v3}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v3

    neg-int v3, v3

    const/high16 v4, 0x40a00000    # 5.0f

    .line 89
    invoke-static {p0, v4}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v4

    neg-int v4, v4

    const/4 v5, 0x2

    .line 91
    invoke-virtual {p1, v5}, Lcom/mimikko/mimikkoui/task/ui/b;->nB(I)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p1

    const/4 v6, 0x5

    iget v7, v2, Landroid/graphics/Rect;->left:I

    iget v2, v2, Landroid/graphics/Rect;->top:I

    .line 92
    invoke-virtual {p1, v1, v6, v7, v2}, Lcom/mimikko/mimikkoui/task/ui/b;->a(Landroid/graphics/drawable/Drawable;III)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p1

    sget v1, Ldef/auu$h;->guide_imge_click:I

    const/16 v2, 0x1200

    .line 93
    invoke-virtual {p1, v1, v2, v3, v4}, Lcom/mimikko/mimikkoui/task/ui/b;->r(IIII)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p1

    .line 95
    invoke-static {v5}, Ldef/awd;->kd(I)I

    move-result v1

    const/16 v2, 0x82

    const/4 v3, 0x0

    const/high16 v4, 0x41a00000    # 20.0f

    .line 96
    invoke-static {p0, v4}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v4

    .line 95
    invoke-virtual {p1, v1, v2, v3, v4}, Lcom/mimikko/mimikkoui/task/ui/b;->s(IIII)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p1

    new-instance v1, Ldef/-$$Lambda$awd$eyCqMiL-aZnZtNxkX_qGpkCacvY;

    invoke-direct {v1, v0, p0}, Ldef/-$$Lambda$awd$eyCqMiL-aZnZtNxkX_qGpkCacvY;-><init>(Lcom/dd/processbutton/iml/ActionProcessButton;Landroid/app/Activity;)V

    .line 97
    invoke-virtual {p1, p0, v1}, Lcom/mimikko/mimikkoui/task/ui/b;->a(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/d;)V

    return-void
.end method

.method private static synthetic a(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;I)V
    .locals 0

    .line 383
    sget-object p1, Ldef/awd;->bXR:Lcom/mimikko/mimikkoui/task/TaskType;

    invoke-static {p0, p1}, Lcom/mimikko/mimikkoui/task/h;->a(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/TaskType;)Z

    return-void
.end method

.method private static a(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;Landroid/view/View;ILcom/mimikko/mimikkoui/task/ui/d;)V
    .locals 6
    .param p0    # Landroid/app/Activity;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p1    # Lcom/mimikko/mimikkoui/task/ui/b;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Landroid/view/View;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p4    # Lcom/mimikko/mimikkoui/task/ui/d;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 175
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    .line 176
    invoke-virtual {p2, v0}, Landroid/view/View;->getGlobalVisibleRect(Landroid/graphics/Rect;)Z

    .line 177
    iget p2, v0, Landroid/graphics/Rect;->top:I

    const/high16 v1, 0x41500000    # 13.0f

    invoke-static {p0, v1}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v1

    sub-int/2addr p2, v1

    iput p2, v0, Landroid/graphics/Rect;->top:I

    .line 178
    iget p2, v0, Landroid/graphics/Rect;->bottom:I

    const/high16 v1, 0x41200000    # 10.0f

    invoke-static {p0, v1}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v2

    add-int/2addr p2, v2

    iput p2, v0, Landroid/graphics/Rect;->bottom:I

    .line 179
    iget p2, v0, Landroid/graphics/Rect;->left:I

    const/high16 v2, 0x40a00000    # 5.0f

    invoke-static {p0, v2}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v3

    add-int/2addr p2, v3

    iput p2, v0, Landroid/graphics/Rect;->left:I

    .line 180
    iget p2, v0, Landroid/graphics/Rect;->right:I

    invoke-static {p0, v2}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v2

    sub-int/2addr p2, v2

    iput p2, v0, Landroid/graphics/Rect;->right:I

    .line 181
    invoke-static {p0, v0}, Lcom/mimikko/mimikkoui/task/h;->a(Landroid/app/Activity;Landroid/graphics/Rect;)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    if-nez p2, :cond_0

    .line 183
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/task/ui/b;->close()V

    return-void

    .line 186
    :cond_0
    invoke-virtual {p1, p3}, Lcom/mimikko/mimikkoui/task/ui/b;->nB(I)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object v2

    const/4 v3, 0x1

    .line 187
    invoke-virtual {v2, v3}, Lcom/mimikko/mimikkoui/task/ui/b;->eC(Z)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object v2

    iget v3, v0, Landroid/graphics/Rect;->left:I

    iget v0, v0, Landroid/graphics/Rect;->top:I

    const/4 v4, 0x5

    .line 188
    invoke-virtual {v2, p2, v4, v3, v0}, Lcom/mimikko/mimikkoui/task/ui/b;->a(Landroid/graphics/drawable/Drawable;III)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p2

    .line 189
    invoke-static {p3}, Ldef/awd;->kd(I)I

    move-result v0

    const/high16 v2, 0x41a00000    # 20.0f

    .line 191
    invoke-static {p0, v2}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v2

    const/4 v3, 0x0

    const/16 v5, 0x4080

    .line 189
    invoke-virtual {p2, v0, v5, v3, v2}, Lcom/mimikko/mimikkoui/task/ui/b;->s(IIII)Lcom/mimikko/mimikkoui/task/ui/b;

    if-eq p3, v4, :cond_2

    const/4 p2, 0x6

    if-ne p3, p2, :cond_1

    goto :goto_0

    .line 196
    :cond_1
    sget p2, Ldef/auu$h;->guide_imge_click:I

    .line 198
    invoke-static {p0, v1}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result p3

    neg-int p3, p3

    .line 196
    invoke-virtual {p1, p2, v5, v3, p3}, Lcom/mimikko/mimikkoui/task/ui/b;->r(IIII)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p1

    .line 199
    invoke-virtual {p1, p0, p4}, Lcom/mimikko/mimikkoui/task/ui/b;->a(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/d;)V

    return-void

    .line 193
    :cond_2
    :goto_0
    invoke-virtual {p1, p0, p4}, Lcom/mimikko/mimikkoui/task/ui/b;->a(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/d;)V

    return-void
.end method

.method private static synthetic a(Lcom/dd/processbutton/iml/ActionProcessButton;Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;I)V
    .locals 0

    .line 98
    invoke-virtual {p0}, Lcom/dd/processbutton/iml/ActionProcessButton;->isEnabled()Z

    move-result p3

    if-nez p3, :cond_0

    invoke-virtual {p0}, Lcom/dd/processbutton/iml/ActionProcessButton;->getProgress()I

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    .line 100
    invoke-static {p1, p2, p0}, Ldef/awd;->a(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;Z)Z

    goto :goto_0

    .line 102
    :cond_0
    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/task/ui/b;->close()V

    :goto_0
    return-void
.end method

.method public static a(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;Z)Z
    .locals 4
    .param p0    # Landroid/app/Activity;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p1    # Lcom/mimikko/mimikkoui/task/ui/b;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    const/4 v0, 0x3

    const/4 v1, 0x0

    if-nez p1, :cond_1

    .line 138
    invoke-static {}, Lcom/mimikko/mimikkoui/task/b;->asG()Lcom/mimikko/mimikkoui/task/b;

    move-result-object v2

    sget-object v3, Ldef/awd;->bXR:Lcom/mimikko/mimikkoui/task/TaskType;

    invoke-virtual {v2, v3, v0}, Lcom/mimikko/mimikkoui/task/b;->a(Lcom/mimikko/mimikkoui/task/TaskType;I)Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_0

    :cond_0
    return v1

    .line 139
    :cond_1
    :goto_0
    invoke-static {}, Lcom/mimikko/mimikkoui/task/b;->asG()Lcom/mimikko/mimikkoui/task/b;

    move-result-object v2

    sget-object v3, Ldef/awd;->bXR:Lcom/mimikko/mimikkoui/task/TaskType;

    invoke-virtual {v2, v3}, Lcom/mimikko/mimikkoui/task/b;->c(Lcom/mimikko/mimikkoui/task/TaskType;)Lcom/mimikko/mimikkoui/task/TaskEvent;

    move-result-object v2

    if-nez v2, :cond_2

    return v1

    :cond_2
    const/4 v3, 0x1

    if-eqz p2, :cond_3

    .line 145
    sget p2, Ldef/auu$i;->appbar:I

    invoke-virtual {p0, p2}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/support/design/widget/AppBarLayout;

    .line 146
    invoke-virtual {p2, v3, v1}, Landroid/support/design/widget/AppBarLayout;->setExpanded(ZZ)V

    .line 147
    new-instance v0, Ldef/-$$Lambda$awd$zWv2rBeMXQcE98vTdk_y0yIHuWM;

    invoke-direct {v0, p0, p1}, Ldef/-$$Lambda$awd$zWv2rBeMXQcE98vTdk_y0yIHuWM;-><init>(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;)V

    invoke-virtual {p2, v0}, Landroid/support/design/widget/AppBarLayout;->post(Ljava/lang/Runnable;)Z

    return v3

    .line 150
    :cond_3
    sget p2, Ldef/auu$i;->item_checkin_card:I

    invoke-virtual {p0, p2}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object p2

    if-nez p1, :cond_4

    .line 153
    new-instance p1, Lcom/mimikko/mimikkoui/task/ui/b;

    invoke-direct {p1, p0, v2}, Lcom/mimikko/mimikkoui/task/ui/b;-><init>(Landroid/content/Context;Lcom/mimikko/mimikkoui/task/TaskEvent;)V

    :cond_4
    const-string v1, "CheckInTaskUtils"

    const-string v2, "checkAndTipCheckInStep3: "

    .line 155
    invoke-static {v1, v2}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v1, 0x0

    .line 156
    invoke-static {p0, p1, p2, v0, v1}, Ldef/awd;->a(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;Landroid/view/View;ILcom/mimikko/mimikkoui/task/ui/d;)V

    return v3
.end method

.method public static b(Landroid/app/Activity;Landroid/app/Dialog;Lcom/mimikko/mimikkoui/task/ui/b;)V
    .locals 2
    .param p0    # Landroid/app/Activity;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p1    # Landroid/app/Dialog;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 245
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    new-instance v1, Ldef/-$$Lambda$awd$ZGTM3Nf7WD242msICixG5ZoUV9s;

    invoke-direct {v1, p0, p1, p2}, Ldef/-$$Lambda$awd$ZGTM3Nf7WD242msICixG5ZoUV9s;-><init>(Landroid/app/Activity;Landroid/app/Dialog;Lcom/mimikko/mimikkoui/task/ui/b;)V

    const-wide/16 p0, 0x96

    invoke-virtual {v0, v1, p0, p1}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public static b(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;)V
    .locals 3
    .param p0    # Landroid/app/Activity;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p1    # Lcom/mimikko/mimikkoui/task/ui/b;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    const-string v0, "CheckInTaskUtils"

    const-string v1, "tipCheckInStep6: "

    .line 285
    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 286
    sget v0, Ldef/auu$i;->item_today_game:I

    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 287
    new-instance v1, Ldef/-$$Lambda$awd$GREH3WnrNNhDHid33nxyT_hPwD4;

    invoke-direct {v1, p0}, Ldef/-$$Lambda$awd$GREH3WnrNNhDHid33nxyT_hPwD4;-><init>(Landroid/app/Activity;)V

    const/4 v2, 0x6

    invoke-static {p0, p1, v0, v2, v1}, Ldef/awd;->a(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;Landroid/view/View;ILcom/mimikko/mimikkoui/task/ui/d;)V

    return-void
.end method

.method private static synthetic b(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;I)V
    .locals 0

    .line 335
    invoke-static {p0, p1}, Ldef/awd;->d(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;)V

    return-void
.end method

.method private static synthetic c(Landroid/app/Activity;Landroid/app/Dialog;Lcom/mimikko/mimikkoui/task/ui/b;)V
    .locals 1

    .line 246
    invoke-virtual {p0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p1}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 249
    :cond_0
    sget v0, Ldef/awd;->bYb:I

    add-int/lit8 v0, v0, 0x1

    sput v0, Ldef/awd;->bYb:I

    .line 250
    invoke-static {p0, p1, p2}, Ldef/awd;->a(Landroid/app/Activity;Landroid/app/Dialog;Lcom/mimikko/mimikkoui/task/ui/b;)V

    return-void

    :cond_1
    :goto_0
    return-void
.end method

.method public static c(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;)V
    .locals 3
    .param p0    # Landroid/app/Activity;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p1    # Lcom/mimikko/mimikkoui/task/ui/b;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    const-string v0, "CheckInTaskUtils"

    const-string v1, "checkAndTipCheckInStep7: "

    .line 298
    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 299
    sget v0, Ldef/auu$i;->item_today_retroactive:I

    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x7

    const/4 v2, 0x0

    .line 300
    invoke-static {p0, p1, v0, v1, v2}, Ldef/awd;->a(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;Landroid/view/View;ILcom/mimikko/mimikkoui/task/ui/d;)V

    return-void
.end method

.method private static synthetic c(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;I)V
    .locals 0

    .line 288
    invoke-static {p0, p1}, Ldef/awd;->c(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;)V

    return-void
.end method

.method public static c(Landroid/app/Activity;Z)V
    .locals 3
    .param p0    # Landroid/app/Activity;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 260
    invoke-static {}, Lcom/mimikko/mimikkoui/task/b;->asG()Lcom/mimikko/mimikkoui/task/b;

    move-result-object v0

    sget-object v1, Ldef/awd;->bXR:Lcom/mimikko/mimikkoui/task/TaskType;

    const/4 v2, 0x5

    invoke-virtual {v0, v1, v2}, Lcom/mimikko/mimikkoui/task/b;->a(Lcom/mimikko/mimikkoui/task/TaskType;I)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 261
    invoke-static {}, Lcom/mimikko/mimikkoui/task/b;->asG()Lcom/mimikko/mimikkoui/task/b;

    move-result-object v0

    sget-object v1, Ldef/awd;->bXR:Lcom/mimikko/mimikkoui/task/TaskType;

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/task/b;->c(Lcom/mimikko/mimikkoui/task/TaskType;)Lcom/mimikko/mimikkoui/task/TaskEvent;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    if-eqz p1, :cond_1

    .line 266
    sget p1, Ldef/auu$i;->appbar:I

    invoke-virtual {p0, p1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/support/design/widget/AppBarLayout;

    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 267
    invoke-virtual {p1, v0, v1}, Landroid/support/design/widget/AppBarLayout;->setExpanded(ZZ)V

    .line 268
    new-instance v0, Ldef/-$$Lambda$awd$stmeT0h0yOG8EGN-WVZnrlICIaI;

    invoke-direct {v0, p0}, Ldef/-$$Lambda$awd$stmeT0h0yOG8EGN-WVZnrlICIaI;-><init>(Landroid/app/Activity;)V

    invoke-virtual {p1, v0}, Landroid/support/design/widget/AppBarLayout;->post(Ljava/lang/Runnable;)Z

    return-void

    :cond_1
    const-string p1, "CheckInTaskUtils"

    const-string v1, "checkAndTipCheckInStep5: "

    .line 271
    invoke-static {p1, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 272
    sget p1, Ldef/auu$i;->item_today_bangumi:I

    invoke-virtual {p0, p1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    .line 273
    new-instance v1, Lcom/mimikko/mimikkoui/task/ui/b;

    invoke-direct {v1, p0, v0}, Lcom/mimikko/mimikkoui/task/ui/b;-><init>(Landroid/content/Context;Lcom/mimikko/mimikkoui/task/TaskEvent;)V

    new-instance v0, Ldef/-$$Lambda$awd$hivK8_c-vQzOQd5rWVsuWNma1EI;

    invoke-direct {v0, p0}, Ldef/-$$Lambda$awd$hivK8_c-vQzOQd5rWVsuWNma1EI;-><init>(Landroid/app/Activity;)V

    invoke-static {p0, v1, p1, v2, v0}, Ldef/awd;->a(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;Landroid/view/View;ILcom/mimikko/mimikkoui/task/ui/d;)V

    :cond_2
    return-void
.end method

.method public static d(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;)V
    .locals 7
    .param p0    # Landroid/app/Activity;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p1    # Lcom/mimikko/mimikkoui/task/ui/b;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    const-string v0, "CheckInTaskUtils"

    const-string v1, "tipCheckInStep9: "

    .line 348
    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 349
    sget v0, Ldef/auu$i;->introduce_header_container:I

    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 350
    new-instance v1, Landroid/graphics/Rect;

    invoke-direct {v1}, Landroid/graphics/Rect;-><init>()V

    .line 351
    invoke-virtual {v0, v1}, Landroid/view/View;->getGlobalVisibleRect(Landroid/graphics/Rect;)Z

    .line 352
    sget v0, Ldef/auu$i;->replenish_sign_rule_container:I

    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 353
    new-instance v2, Landroid/graphics/Rect;

    invoke-direct {v2}, Landroid/graphics/Rect;-><init>()V

    .line 354
    invoke-virtual {v0, v2}, Landroid/view/View;->getGlobalVisibleRect(Landroid/graphics/Rect;)Z

    .line 355
    iget v0, v2, Landroid/graphics/Rect;->right:I

    iput v0, v1, Landroid/graphics/Rect;->right:I

    .line 356
    iget v0, v2, Landroid/graphics/Rect;->bottom:I

    iput v0, v1, Landroid/graphics/Rect;->bottom:I

    const/high16 v0, 0x40800000    # 4.0f

    .line 358
    invoke-static {p0, v0}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v0

    .line 357
    invoke-static {p0, v1, v0}, Lcom/mimikko/mimikkoui/task/h;->a(Landroid/app/Activity;Landroid/graphics/Rect;I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    if-nez v0, :cond_0

    .line 360
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/task/ui/b;->close()V

    return-void

    .line 365
    :cond_0
    invoke-static {p0}, Ldef/bhk;->gm(Landroid/content/Context;)I

    move-result v2

    const/high16 v3, 0x41500000    # 13.0f

    .line 368
    invoke-static {p0, v3}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v3

    .line 369
    iget v4, v1, Landroid/graphics/Rect;->bottom:I

    const/high16 v5, 0x428c0000    # 70.0f

    invoke-static {p0, v5}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v5

    add-int/2addr v4, v5

    if-ge v4, v2, :cond_1

    const v2, 0x800007

    .line 371
    iget v4, v1, Landroid/graphics/Rect;->top:I

    const/16 v5, 0x90

    goto :goto_0

    :cond_1
    const v2, 0x80000b

    .line 375
    invoke-static {p0}, Lcom/mimikko/mimikkoui/task/h;->Z(Landroid/app/Activity;)I

    move-result v4

    iget v5, v1, Landroid/graphics/Rect;->bottom:I

    sub-int/2addr v4, v5

    const/16 v5, 0x50

    :goto_0
    const/16 v6, 0x9

    .line 378
    invoke-virtual {p1, v6}, Lcom/mimikko/mimikkoui/task/ui/b;->nB(I)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p1

    iget v1, v1, Landroid/graphics/Rect;->left:I

    .line 379
    invoke-virtual {p1, v0, v2, v1, v4}, Lcom/mimikko/mimikkoui/task/ui/b;->a(Landroid/graphics/drawable/Drawable;III)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p1

    .line 380
    invoke-static {v6}, Ldef/awd;->kd(I)I

    move-result v0

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v5, v1, v3}, Lcom/mimikko/mimikkoui/task/ui/b;->s(IIII)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p1

    .line 381
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/task/ui/b;->asW()Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p1

    new-instance v0, Ldef/-$$Lambda$awd$IbsZixs6pkH7m9IRhWFbYJE6yn8;

    invoke-direct {v0, p0}, Ldef/-$$Lambda$awd$IbsZixs6pkH7m9IRhWFbYJE6yn8;-><init>(Landroid/app/Activity;)V

    .line 382
    invoke-virtual {p1, p0, v0}, Lcom/mimikko/mimikkoui/task/ui/b;->a(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/d;)V

    return-void
.end method

.method private static synthetic d(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;I)V
    .locals 0

    .line 274
    invoke-static {p0, p1}, Ldef/awd;->b(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;)V

    return-void
.end method

.method public static d(Landroid/app/Activity;Z)V
    .locals 6
    .param p0    # Landroid/app/Activity;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 309
    invoke-static {}, Lcom/mimikko/mimikkoui/task/b;->asG()Lcom/mimikko/mimikkoui/task/b;

    move-result-object v0

    sget-object v1, Ldef/awd;->bXR:Lcom/mimikko/mimikkoui/task/TaskType;

    const/16 v2, 0x8

    invoke-virtual {v0, v1, v2}, Lcom/mimikko/mimikkoui/task/b;->a(Lcom/mimikko/mimikkoui/task/TaskType;I)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 310
    invoke-static {}, Lcom/mimikko/mimikkoui/task/b;->asG()Lcom/mimikko/mimikkoui/task/b;

    move-result-object v0

    sget-object v1, Ldef/awd;->bXR:Lcom/mimikko/mimikkoui/task/TaskType;

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/task/b;->c(Lcom/mimikko/mimikkoui/task/TaskType;)Lcom/mimikko/mimikkoui/task/TaskEvent;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    const-string v1, "CheckInTaskUtils"

    const-string v3, "checkAndTipCheckInStep8: "

    .line 314
    invoke-static {v1, v3}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v1, 0x0

    const/4 v3, 0x1

    if-eqz p1, :cond_1

    .line 316
    sget p1, Ldef/auu$i;->appbar:I

    invoke-virtual {p0, p1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/support/design/widget/AppBarLayout;

    .line 317
    invoke-virtual {p1, v3, v1}, Landroid/support/design/widget/AppBarLayout;->setExpanded(ZZ)V

    .line 318
    new-instance v0, Ldef/-$$Lambda$awd$JR041QPUJjAtq9Xei-x9jrtJQw8;

    invoke-direct {v0, p0}, Ldef/-$$Lambda$awd$JR041QPUJjAtq9Xei-x9jrtJQw8;-><init>(Landroid/app/Activity;)V

    invoke-virtual {p1, v0}, Landroid/support/design/widget/AppBarLayout;->post(Ljava/lang/Runnable;)Z

    return-void

    .line 321
    :cond_1
    sget p1, Ldef/auu$i;->layout_date_container:I

    invoke-virtual {p0, p1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    .line 322
    new-instance v4, Landroid/graphics/Rect;

    invoke-direct {v4}, Landroid/graphics/Rect;-><init>()V

    .line 323
    invoke-virtual {p1, v4}, Landroid/view/View;->getGlobalVisibleRect(Landroid/graphics/Rect;)Z

    const/high16 p1, 0x40800000    # 4.0f

    .line 325
    invoke-static {p0, p1}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result p1

    .line 324
    invoke-static {p0, v4, p1}, Lcom/mimikko/mimikkoui/task/h;->a(Landroid/app/Activity;Landroid/graphics/Rect;I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    if-nez p1, :cond_2

    return-void

    .line 329
    :cond_2
    new-instance v5, Lcom/mimikko/mimikkoui/task/ui/b;

    invoke-direct {v5, p0, v0}, Lcom/mimikko/mimikkoui/task/ui/b;-><init>(Landroid/content/Context;Lcom/mimikko/mimikkoui/task/TaskEvent;)V

    .line 330
    invoke-virtual {v5, v2}, Lcom/mimikko/mimikkoui/task/ui/b;->nB(I)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object v0

    .line 331
    invoke-virtual {v0, v3}, Lcom/mimikko/mimikkoui/task/ui/b;->eC(Z)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object v0

    const/4 v3, 0x5

    iget v5, v4, Landroid/graphics/Rect;->left:I

    iget v4, v4, Landroid/graphics/Rect;->top:I

    .line 332
    invoke-virtual {v0, p1, v3, v5, v4}, Lcom/mimikko/mimikkoui/task/ui/b;->a(Landroid/graphics/drawable/Drawable;III)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p1

    .line 333
    invoke-static {v2}, Ldef/awd;->kd(I)I

    move-result v0

    const/16 v2, 0x90

    const/high16 v3, 0x41b80000    # 23.0f

    .line 334
    invoke-static {p0, v3}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v3

    .line 333
    invoke-virtual {p1, v0, v2, v1, v3}, Lcom/mimikko/mimikkoui/task/ui/b;->s(IIII)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p1

    new-instance v0, Ldef/-$$Lambda$awd$vFzGZp6TGaqIpW5ez6yJbZrWL6k;

    invoke-direct {v0, p0}, Ldef/-$$Lambda$awd$vFzGZp6TGaqIpW5ez6yJbZrWL6k;-><init>(Landroid/app/Activity;)V

    .line 335
    invoke-virtual {p1, p0, v0}, Lcom/mimikko/mimikkoui/task/ui/b;->a(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/d;)V

    :cond_3
    return-void
.end method

.method private static synthetic e(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;)V
    .locals 1

    const/4 v0, 0x0

    .line 147
    invoke-static {p0, p1, v0}, Ldef/awd;->a(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;Z)Z

    return-void
.end method

.method private static kd(I)I
    .locals 3

    packed-switch p0, :pswitch_data_0

    .line 73
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "CheckInTaskUtils getTipTextResId illegal step="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 71
    :pswitch_0
    sget p0, Ldef/auu$m;->guide_tip_check_in_09:I

    return p0

    .line 69
    :pswitch_1
    sget p0, Ldef/auu$m;->guide_tip_check_in_08:I

    return p0

    .line 67
    :pswitch_2
    sget p0, Ldef/auu$m;->guide_tip_check_in_07:I

    return p0

    .line 65
    :pswitch_3
    sget p0, Ldef/auu$m;->guide_tip_check_in_06:I

    return p0

    .line 63
    :pswitch_4
    sget p0, Ldef/auu$m;->guide_tip_check_in_05:I

    return p0

    .line 61
    :pswitch_5
    sget p0, Ldef/auu$m;->guide_tip_check_in_04:I

    return p0

    .line 59
    :pswitch_6
    sget p0, Ldef/auu$m;->guide_tip_check_in_03:I

    return p0

    .line 57
    :pswitch_7
    sget p0, Ldef/auu$m;->guide_tip_check_in_02:I

    return p0

    .line 55
    :pswitch_8
    sget p0, Ldef/auu$m;->guide_tip_check_in_01:I

    return p0

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_8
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

.method public static synthetic lambda$GREH3WnrNNhDHid33nxyT_hPwD4(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;I)V
    .locals 0

    invoke-static {p0, p1, p2}, Ldef/awd;->c(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;I)V

    return-void
.end method

.method public static synthetic lambda$IbsZixs6pkH7m9IRhWFbYJE6yn8(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;I)V
    .locals 0

    invoke-static {p0, p1, p2}, Ldef/awd;->a(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;I)V

    return-void
.end method

.method public static synthetic lambda$JR041QPUJjAtq9Xei-x9jrtJQw8(Landroid/app/Activity;)V
    .locals 0

    invoke-static {p0}, Ldef/awd;->s(Landroid/app/Activity;)V

    return-void
.end method

.method public static synthetic lambda$ZGTM3Nf7WD242msICixG5ZoUV9s(Landroid/app/Activity;Landroid/app/Dialog;Lcom/mimikko/mimikkoui/task/ui/b;)V
    .locals 0

    invoke-static {p0, p1, p2}, Ldef/awd;->c(Landroid/app/Activity;Landroid/app/Dialog;Lcom/mimikko/mimikkoui/task/ui/b;)V

    return-void
.end method

.method public static synthetic lambda$eyCqMiL-aZnZtNxkX_qGpkCacvY(Lcom/dd/processbutton/iml/ActionProcessButton;Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;I)V
    .locals 0

    invoke-static {p0, p1, p2, p3}, Ldef/awd;->a(Lcom/dd/processbutton/iml/ActionProcessButton;Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;I)V

    return-void
.end method

.method public static synthetic lambda$hivK8_c-vQzOQd5rWVsuWNma1EI(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;I)V
    .locals 0

    invoke-static {p0, p1, p2}, Ldef/awd;->d(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;I)V

    return-void
.end method

.method public static synthetic lambda$stmeT0h0yOG8EGN-WVZnrlICIaI(Landroid/app/Activity;)V
    .locals 0

    invoke-static {p0}, Ldef/awd;->t(Landroid/app/Activity;)V

    return-void
.end method

.method public static synthetic lambda$vFzGZp6TGaqIpW5ez6yJbZrWL6k(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;I)V
    .locals 0

    invoke-static {p0, p1, p2}, Ldef/awd;->b(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;I)V

    return-void
.end method

.method public static synthetic lambda$zWv2rBeMXQcE98vTdk_y0yIHuWM(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;)V
    .locals 0

    invoke-static {p0, p1}, Ldef/awd;->e(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;)V

    return-void
.end method

.method public static p(Landroid/app/Activity;)V
    .locals 3
    .param p0    # Landroid/app/Activity;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 108
    invoke-static {}, Lcom/mimikko/mimikkoui/task/b;->asG()Lcom/mimikko/mimikkoui/task/b;

    move-result-object v0

    sget-object v1, Ldef/awd;->bXR:Lcom/mimikko/mimikkoui/task/TaskType;

    const/4 v2, 0x2

    invoke-virtual {v0, v1, v2}, Lcom/mimikko/mimikkoui/task/b;->a(Lcom/mimikko/mimikkoui/task/TaskType;I)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 109
    invoke-static {}, Lcom/mimikko/mimikkoui/task/b;->asG()Lcom/mimikko/mimikkoui/task/b;

    move-result-object v0

    sget-object v1, Ldef/awd;->bXR:Lcom/mimikko/mimikkoui/task/TaskType;

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/task/b;->c(Lcom/mimikko/mimikkoui/task/TaskType;)Lcom/mimikko/mimikkoui/task/TaskEvent;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 113
    :cond_0
    new-instance v1, Lcom/mimikko/mimikkoui/task/ui/b;

    invoke-direct {v1, p0, v0}, Lcom/mimikko/mimikkoui/task/ui/b;-><init>(Landroid/content/Context;Lcom/mimikko/mimikkoui/task/TaskEvent;)V

    invoke-static {p0, v1}, Ldef/awd;->a(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;)V

    :cond_1
    return-void
.end method

.method public static q(Landroid/app/Activity;)V
    .locals 3
    .param p0    # Landroid/app/Activity;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 123
    invoke-static {}, Lcom/mimikko/mimikkoui/task/b;->asG()Lcom/mimikko/mimikkoui/task/b;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/mimikko/mimikkoui/task/b;->fK(Landroid/content/Context;)Lcom/mimikko/mimikkoui/task/c;

    move-result-object v0

    .line 124
    instance-of v1, v0, Lcom/mimikko/mimikkoui/task/ui/b;

    if-eqz v1, :cond_0

    .line 125
    invoke-interface {v0}, Lcom/mimikko/mimikkoui/task/c;->asL()Lcom/mimikko/mimikkoui/task/TaskEvent;

    move-result-object v1

    iget v1, v1, Lcom/mimikko/mimikkoui/task/TaskEvent;->taskId:I

    sget-object v2, Ldef/awd;->bXR:Lcom/mimikko/mimikkoui/task/TaskType;

    iget v2, v2, Lcom/mimikko/mimikkoui/task/TaskType;->taskId:I

    if-ne v1, v2, :cond_0

    invoke-interface {v0}, Lcom/mimikko/mimikkoui/task/c;->asL()Lcom/mimikko/mimikkoui/task/TaskEvent;

    move-result-object v1

    iget v1, v1, Lcom/mimikko/mimikkoui/task/TaskEvent;->progress:I

    const/4 v2, 0x2

    if-ne v1, v2, :cond_0

    .line 126
    check-cast v0, Lcom/mimikko/mimikkoui/task/ui/b;

    invoke-static {p0, v0}, Ldef/awd;->a(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;)V

    :cond_0
    return-void
.end method

.method public static r(Landroid/app/Activity;)V
    .locals 1
    .param p0    # Landroid/app/Activity;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 388
    sget-object v0, Ldef/awd;->bXR:Lcom/mimikko/mimikkoui/task/TaskType;

    invoke-static {p0, v0}, Lcom/mimikko/mimikkoui/task/h;->a(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/TaskType;)Z

    return-void
.end method

.method private static synthetic s(Landroid/app/Activity;)V
    .locals 1

    const/4 v0, 0x0

    .line 318
    invoke-static {p0, v0}, Ldef/awd;->d(Landroid/app/Activity;Z)V

    return-void
.end method

.method private static synthetic t(Landroid/app/Activity;)V
    .locals 1

    const/4 v0, 0x0

    .line 268
    invoke-static {p0, v0}, Ldef/awd;->c(Landroid/app/Activity;Z)V

    return-void
.end method
