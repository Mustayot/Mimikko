.class public Ldef/blr;
.super Ljava/lang/Object;
.source "UserCenterTaskUtils.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "UserCenterTaskUtils"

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

.field private static final dvg:I = 0xa


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 33
    sget-object v0, Lcom/mimikko/mimikkoui/task/TaskType;->USER_CENTER:Lcom/mimikko/mimikkoui/task/TaskType;

    sput-object v0, Ldef/blr;->bXR:Lcom/mimikko/mimikkoui/task/TaskType;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static synthetic C(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;I)V
    .locals 0

    .line 204
    invoke-static {}, Lcom/mimikko/mimikkoui/task/b;->asG()Lcom/mimikko/mimikkoui/task/b;

    move-result-object p1

    sget-object p2, Ldef/blr;->bXR:Lcom/mimikko/mimikkoui/task/TaskType;

    invoke-virtual {p1, p2, p0}, Lcom/mimikko/mimikkoui/task/b;->a(Lcom/mimikko/mimikkoui/task/TaskType;Landroid/content/Context;)Z

    return-void
.end method

.method private static synthetic D(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;I)V
    .locals 0

    .line 168
    invoke-static {p0, p1}, Ldef/blr;->y(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;)V

    return-void
.end method

.method private static synthetic E(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;I)V
    .locals 0

    .line 160
    invoke-static {p0, p1}, Ldef/blr;->x(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;)V

    return-void
.end method

.method private static synthetic F(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;I)V
    .locals 0

    .line 153
    invoke-static {p0, p1}, Ldef/blr;->w(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;)V

    return-void
.end method

.method public static ar(Landroid/app/Activity;)V
    .locals 6
    .param p0    # Landroid/app/Activity;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 190
    invoke-static {}, Lcom/mimikko/mimikkoui/task/b;->asG()Lcom/mimikko/mimikkoui/task/b;

    move-result-object v0

    sget-object v1, Ldef/blr;->bXR:Lcom/mimikko/mimikkoui/task/TaskType;

    const/16 v2, 0xa

    invoke-virtual {v0, v1, v2}, Lcom/mimikko/mimikkoui/task/b;->a(Lcom/mimikko/mimikkoui/task/TaskType;I)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 191
    invoke-static {}, Lcom/mimikko/mimikkoui/task/b;->asG()Lcom/mimikko/mimikkoui/task/b;

    move-result-object v0

    sget-object v1, Ldef/blr;->bXR:Lcom/mimikko/mimikkoui/task/TaskType;

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/task/b;->c(Lcom/mimikko/mimikkoui/task/TaskType;)Lcom/mimikko/mimikkoui/task/TaskEvent;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 196
    :cond_0
    new-instance v1, Lcom/mimikko/mimikkoui/task/ui/b;

    invoke-direct {v1, p0, v0}, Lcom/mimikko/mimikkoui/task/ui/b;-><init>(Landroid/content/Context;Lcom/mimikko/mimikkoui/task/TaskEvent;)V

    .line 197
    invoke-virtual {v1, v2}, Lcom/mimikko/mimikkoui/task/ui/b;->nB(I)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object v0

    sget v1, Lcom/mimikko/user/b$h;->guide_task_image_favorite:I

    const/16 v3, 0x30

    const/high16 v4, 0x42480000    # 50.0f

    .line 199
    invoke-static {p0, v4}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v4

    const/4 v5, 0x0

    .line 198
    invoke-virtual {v0, v1, v3, v5, v4}, Lcom/mimikko/mimikkoui/task/ui/b;->q(IIII)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object v0

    .line 200
    invoke-static {v2}, Ldef/blr;->kd(I)I

    move-result v1

    const/16 v2, 0x90

    const/high16 v3, 0x41a00000    # 20.0f

    .line 201
    invoke-static {p0, v3}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v3

    .line 200
    invoke-virtual {v0, v1, v2, v5, v3}, Lcom/mimikko/mimikkoui/task/ui/b;->s(IIII)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object v0

    .line 202
    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/task/ui/b;->asW()Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object v0

    new-instance v1, Ldef/-$$Lambda$blr$dmT2LQ68FI_Z_APSxTYVSBVVmrs;

    invoke-direct {v1, p0}, Ldef/-$$Lambda$blr$dmT2LQ68FI_Z_APSxTYVSBVVmrs;-><init>(Landroid/app/Activity;)V

    .line 203
    invoke-virtual {v0, p0, v1}, Lcom/mimikko/mimikkoui/task/ui/b;->a(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/d;)V

    :cond_1
    return-void
.end method

.method private static b(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;IILcom/mimikko/mimikkoui/task/ui/d;)V
    .locals 3
    .param p0    # Landroid/app/Activity;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p1    # Lcom/mimikko/mimikkoui/task/ui/b;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p4    # Lcom/mimikko/mimikkoui/task/ui/d;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 115
    invoke-static {p0, p3}, Ldef/blr;->h(Landroid/app/Activity;I)Landroid/util/Pair;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 116
    iget-object v1, v0, Landroid/util/Pair;->first:Ljava/lang/Object;

    if-nez v1, :cond_0

    goto :goto_0

    .line 122
    :cond_0
    invoke-virtual {p1, p2}, Lcom/mimikko/mimikkoui/task/ui/b;->nB(I)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p1

    iget-object p3, v0, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast p3, Landroid/graphics/drawable/Drawable;

    const/4 v1, 0x5

    iget-object v2, v0, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v2, Landroid/graphics/Rect;

    iget v2, v2, Landroid/graphics/Rect;->left:I

    iget-object v0, v0, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v0, Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->top:I

    .line 123
    invoke-virtual {p1, p3, v1, v2, v0}, Lcom/mimikko/mimikkoui/task/ui/b;->a(Landroid/graphics/drawable/Drawable;III)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p1

    .line 124
    invoke-static {p2}, Ldef/blr;->kd(I)I

    move-result p2

    const/16 p3, 0x4080

    const/4 v0, 0x0

    const/high16 v1, 0x41a00000    # 20.0f

    .line 125
    invoke-static {p0, v1}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v1

    .line 124
    invoke-virtual {p1, p2, p3, v0, v1}, Lcom/mimikko/mimikkoui/task/ui/b;->s(IIII)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p1

    .line 126
    invoke-virtual {p1, p0, p4}, Lcom/mimikko/mimikkoui/task/ui/b;->a(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/d;)V

    return-void

    :cond_1
    :goto_0
    const-string p0, "UserCenterTaskUtils"

    .line 117
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p4, "tipCommonUserItemStep: can not found view targeTag = "

    invoke-virtual {p2, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p0, p2}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 118
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/task/ui/b;->close()V

    return-void
.end method

.method private static synthetic e(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;I)V
    .locals 0

    .line 146
    invoke-static {p0, p1}, Ldef/blr;->v(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;)V

    return-void
.end method

.method private static f(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;)V
    .locals 3
    .param p0    # Landroid/app/Activity;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p1    # Lcom/mimikko/mimikkoui/task/ui/b;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 130
    sget v0, Lcom/mimikko/user/b$q;->mine_page_card_title_user_info:I

    new-instance v1, Ldef/-$$Lambda$blr$cO926TpP7y8M_USoEVggee5rXkk;

    invoke-direct {v1, p0}, Ldef/-$$Lambda$blr$cO926TpP7y8M_USoEVggee5rXkk;-><init>(Landroid/app/Activity;)V

    const/4 v2, 0x3

    invoke-static {p0, p1, v2, v0, v1}, Ldef/blr;->b(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;IILcom/mimikko/mimikkoui/task/ui/d;)V

    return-void
.end method

.method private static synthetic f(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;I)V
    .locals 0

    .line 139
    invoke-static {p0, p1}, Ldef/blr;->h(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;)V

    return-void
.end method

.method private static g(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;)V
    .locals 3
    .param p0    # Landroid/app/Activity;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p1    # Lcom/mimikko/mimikkoui/task/ui/b;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 137
    sget v0, Lcom/mimikko/user/b$q;->mine_page_card_title_my_award:I

    new-instance v1, Ldef/-$$Lambda$blr$W_h6T11CJUYGzgwAgJLM7kns9-I;

    invoke-direct {v1, p0}, Ldef/-$$Lambda$blr$W_h6T11CJUYGzgwAgJLM7kns9-I;-><init>(Landroid/app/Activity;)V

    const/4 v2, 0x4

    invoke-static {p0, p1, v2, v0, v1}, Ldef/blr;->b(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;IILcom/mimikko/mimikkoui/task/ui/d;)V

    return-void
.end method

.method private static synthetic g(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;I)V
    .locals 0

    .line 132
    invoke-static {p0, p1}, Ldef/blr;->g(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;)V

    return-void
.end method

.method private static h(Landroid/app/Activity;I)Landroid/util/Pair;
    .locals 3
    .param p0    # Landroid/app/Activity;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            "I)",
            "Landroid/util/Pair<",
            "Landroid/graphics/drawable/Drawable;",
            "Landroid/graphics/Rect;",
            ">;"
        }
    .end annotation

    .line 99
    sget v0, Lcom/mimikko/user/b$i;->function_list:I

    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/support/v7/widget/RecyclerView;

    .line 100
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/support/v7/widget/RecyclerView;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    .line 102
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    .line 103
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->getGlobalVisibleRect(Landroid/graphics/Rect;)Z

    .line 104
    invoke-static {p1}, Ldef/bhv;->q(Landroid/widget/TextView;)I

    move-result p1

    const/high16 v1, 0x41200000    # 10.0f

    invoke-static {p0, v1}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v1

    mul-int/lit8 v1, v1, 0x2

    add-int/2addr p1, v1

    .line 105
    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v1

    sub-int/2addr v1, p1

    div-int/lit8 v1, v1, 0x2

    const/high16 p1, 0x40a00000    # 5.0f

    invoke-static {p0, p1}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Rect;->inset(II)V

    .line 108
    invoke-static {p0, p1}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result p1

    .line 107
    invoke-static {p0, v0, p1}, Lcom/mimikko/mimikkoui/task/h;->a(Landroid/app/Activity;Landroid/graphics/Rect;I)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    .line 109
    new-instance p1, Landroid/util/Pair;

    invoke-direct {p1, p0, v0}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object p1
.end method

.method private static h(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;)V
    .locals 3
    .param p0    # Landroid/app/Activity;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p1    # Lcom/mimikko/mimikkoui/task/ui/b;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 144
    sget v0, Lcom/mimikko/user/b$q;->mine_page_card_title_account_bind:I

    new-instance v1, Ldef/-$$Lambda$blr$XbhCWOOejDWhKr2UbVqjFgcnr00;

    invoke-direct {v1, p0}, Ldef/-$$Lambda$blr$XbhCWOOejDWhKr2UbVqjFgcnr00;-><init>(Landroid/app/Activity;)V

    const/4 v2, 0x5

    invoke-static {p0, p1, v2, v0, v1}, Ldef/blr;->b(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;IILcom/mimikko/mimikkoui/task/ui/d;)V

    return-void
.end method

.method private static synthetic h(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;I)V
    .locals 0

    .line 94
    invoke-static {p0, p1}, Ldef/blr;->f(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;)V

    return-void
.end method

.method private static kd(I)I
    .locals 3

    packed-switch p0, :pswitch_data_0

    .line 69
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "UserCenterTaskUtils getTipTextResId illegal step="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 67
    :pswitch_0
    sget p0, Lcom/mimikko/user/b$q;->guide_tip_user_center_10:I

    return p0

    .line 65
    :pswitch_1
    sget p0, Lcom/mimikko/user/b$q;->guide_tip_user_center_09:I

    return p0

    .line 63
    :pswitch_2
    sget p0, Lcom/mimikko/user/b$q;->guide_tip_user_center_08:I

    return p0

    .line 61
    :pswitch_3
    sget p0, Lcom/mimikko/user/b$q;->guide_tip_user_center_07:I

    return p0

    .line 59
    :pswitch_4
    sget p0, Lcom/mimikko/user/b$q;->guide_tip_user_center_06:I

    return p0

    .line 57
    :pswitch_5
    sget p0, Lcom/mimikko/user/b$q;->guide_tip_user_center_05:I

    return p0

    .line 55
    :pswitch_6
    sget p0, Lcom/mimikko/user/b$q;->guide_tip_user_center_04:I

    return p0

    .line 53
    :pswitch_7
    sget p0, Lcom/mimikko/user/b$q;->guide_tip_user_center_03:I

    return p0

    .line 51
    :pswitch_8
    sget p0, Lcom/mimikko/user/b$q;->guide_tip_user_center_02:I

    return p0

    .line 49
    :pswitch_9
    sget p0, Lcom/mimikko/user/b$q;->guide_tip_user_center_01:I

    return p0

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_9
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

.method public static synthetic lambda$-6MYPh3zsO78rvY7URqTNpiQuA8(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;I)V
    .locals 0

    invoke-static {p0, p1, p2}, Ldef/blr;->E(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;I)V

    return-void
.end method

.method public static synthetic lambda$4-eq_Pp2Xb8faiKn90KFmdcmebE(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;I)V
    .locals 0

    invoke-static {p0, p1, p2}, Ldef/blr;->h(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;I)V

    return-void
.end method

.method public static synthetic lambda$W_h6T11CJUYGzgwAgJLM7kns9-I(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;I)V
    .locals 0

    invoke-static {p0, p1, p2}, Ldef/blr;->f(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;I)V

    return-void
.end method

.method public static synthetic lambda$XbhCWOOejDWhKr2UbVqjFgcnr00(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;I)V
    .locals 0

    invoke-static {p0, p1, p2}, Ldef/blr;->e(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;I)V

    return-void
.end method

.method public static synthetic lambda$cO926TpP7y8M_USoEVggee5rXkk(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;I)V
    .locals 0

    invoke-static {p0, p1, p2}, Ldef/blr;->g(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;I)V

    return-void
.end method

.method public static synthetic lambda$dmT2LQ68FI_Z_APSxTYVSBVVmrs(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;I)V
    .locals 0

    invoke-static {p0, p1, p2}, Ldef/blr;->C(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;I)V

    return-void
.end method

.method public static synthetic lambda$fTpoXv2VdPH6iZpcJxzWxQz-WS8(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;I)V
    .locals 0

    invoke-static {p0, p1, p2}, Ldef/blr;->D(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;I)V

    return-void
.end method

.method public static synthetic lambda$zgWiCLEF6eQZHa-qnq0Dm2S8iro(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;I)V
    .locals 0

    invoke-static {p0, p1, p2}, Ldef/blr;->F(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;I)V

    return-void
.end method

.method public static u(Landroid/app/Activity;)V
    .locals 6
    .param p0    # Landroid/app/Activity;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 74
    invoke-static {}, Lcom/mimikko/mimikkoui/task/b;->asG()Lcom/mimikko/mimikkoui/task/b;

    move-result-object v0

    sget-object v1, Ldef/blr;->bXR:Lcom/mimikko/mimikkoui/task/TaskType;

    const/4 v2, 0x2

    invoke-virtual {v0, v1, v2}, Lcom/mimikko/mimikkoui/task/b;->a(Lcom/mimikko/mimikkoui/task/TaskType;I)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 77
    :cond_0
    invoke-static {}, Lcom/mimikko/mimikkoui/task/b;->asG()Lcom/mimikko/mimikkoui/task/b;

    move-result-object v0

    sget-object v1, Ldef/blr;->bXR:Lcom/mimikko/mimikkoui/task/TaskType;

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/task/b;->c(Lcom/mimikko/mimikkoui/task/TaskType;)Lcom/mimikko/mimikkoui/task/TaskEvent;

    move-result-object v0

    if-nez v0, :cond_1

    return-void

    .line 81
    :cond_1
    sget v1, Lcom/mimikko/user/b$i;->user_avatar:I

    invoke-virtual {p0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    .line 82
    new-instance v3, Landroid/graphics/Rect;

    invoke-direct {v3}, Landroid/graphics/Rect;-><init>()V

    .line 83
    invoke-virtual {v1, v3}, Landroid/view/View;->getGlobalVisibleRect(Landroid/graphics/Rect;)Z

    .line 84
    invoke-static {v1}, Ldef/bhv;->cb(Landroid/view/View;)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    if-nez v1, :cond_2

    return-void

    .line 89
    :cond_2
    new-instance v4, Lcom/mimikko/mimikkoui/task/ui/b;

    invoke-direct {v4, p0, v0}, Lcom/mimikko/mimikkoui/task/ui/b;-><init>(Landroid/content/Context;Lcom/mimikko/mimikkoui/task/TaskEvent;)V

    .line 90
    invoke-virtual {v4, v2}, Lcom/mimikko/mimikkoui/task/ui/b;->nB(I)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object v0

    const/4 v4, 0x5

    iget v5, v3, Landroid/graphics/Rect;->left:I

    iget v3, v3, Landroid/graphics/Rect;->top:I

    .line 91
    invoke-virtual {v0, v1, v4, v5, v3}, Lcom/mimikko/mimikkoui/task/ui/b;->a(Landroid/graphics/drawable/Drawable;III)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object v0

    .line 92
    invoke-static {v2}, Ldef/blr;->kd(I)I

    move-result v1

    const/16 v2, 0x4080

    const/4 v3, 0x0

    const/high16 v4, 0x41a00000    # 20.0f

    .line 93
    invoke-static {p0, v4}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v4

    .line 92
    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/mimikko/mimikkoui/task/ui/b;->s(IIII)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object v0

    new-instance v1, Ldef/-$$Lambda$blr$4-eq_Pp2Xb8faiKn90KFmdcmebE;

    invoke-direct {v1, p0}, Ldef/-$$Lambda$blr$4-eq_Pp2Xb8faiKn90KFmdcmebE;-><init>(Landroid/app/Activity;)V

    .line 94
    invoke-virtual {v0, p0, v1}, Lcom/mimikko/mimikkoui/task/ui/b;->a(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/d;)V

    return-void
.end method

.method private static v(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;)V
    .locals 3
    .param p0    # Landroid/app/Activity;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p1    # Lcom/mimikko/mimikkoui/task/ui/b;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 151
    sget v0, Lcom/mimikko/user/b$q;->mine_page_card_title_invite_friends:I

    new-instance v1, Ldef/-$$Lambda$blr$zgWiCLEF6eQZHa-qnq0Dm2S8iro;

    invoke-direct {v1, p0}, Ldef/-$$Lambda$blr$zgWiCLEF6eQZHa-qnq0Dm2S8iro;-><init>(Landroid/app/Activity;)V

    const/4 v2, 0x6

    invoke-static {p0, p1, v2, v0, v1}, Ldef/blr;->b(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;IILcom/mimikko/mimikkoui/task/ui/d;)V

    return-void
.end method

.method private static w(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;)V
    .locals 3
    .param p0    # Landroid/app/Activity;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p1    # Lcom/mimikko/mimikkoui/task/ui/b;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 158
    sget v0, Lcom/mimikko/user/b$q;->mine_page_card_title_custom_skin:I

    new-instance v1, Ldef/-$$Lambda$blr$-6MYPh3zsO78rvY7URqTNpiQuA8;

    invoke-direct {v1, p0}, Ldef/-$$Lambda$blr$-6MYPh3zsO78rvY7URqTNpiQuA8;-><init>(Landroid/app/Activity;)V

    const/4 v2, 0x7

    invoke-static {p0, p1, v2, v0, v1}, Ldef/blr;->b(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;IILcom/mimikko/mimikkoui/task/ui/d;)V

    return-void
.end method

.method private static x(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;)V
    .locals 3
    .param p0    # Landroid/app/Activity;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p1    # Lcom/mimikko/mimikkoui/task/ui/b;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 166
    sget v0, Lcom/mimikko/user/b$q;->mine_page_card_title_feedback:I

    new-instance v1, Ldef/-$$Lambda$blr$fTpoXv2VdPH6iZpcJxzWxQz-WS8;

    invoke-direct {v1, p0}, Ldef/-$$Lambda$blr$fTpoXv2VdPH6iZpcJxzWxQz-WS8;-><init>(Landroid/app/Activity;)V

    const/16 v2, 0x8

    invoke-static {p0, p1, v2, v0, v1}, Ldef/blr;->b(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;IILcom/mimikko/mimikkoui/task/ui/d;)V

    return-void
.end method

.method private static y(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;)V
    .locals 6
    .param p0    # Landroid/app/Activity;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p1    # Lcom/mimikko/mimikkoui/task/ui/b;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 173
    sget v0, Lcom/mimikko/user/b$q;->mine_page_card_title_user_info:I

    invoke-static {p0, v0}, Ldef/blr;->h(Landroid/app/Activity;I)Landroid/util/Pair;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 174
    iget-object v1, v0, Landroid/util/Pair;->first:Ljava/lang/Object;

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    const/16 v1, 0x9

    .line 179
    invoke-virtual {p1, v1}, Lcom/mimikko/mimikkoui/task/ui/b;->nB(I)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p1

    iget-object v2, v0, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v2, Landroid/graphics/drawable/Drawable;

    const/4 v3, 0x5

    iget-object v4, v0, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v4, Landroid/graphics/Rect;

    iget v4, v4, Landroid/graphics/Rect;->left:I

    iget-object v0, v0, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v0, Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->top:I

    .line 180
    invoke-virtual {p1, v2, v3, v4, v0}, Lcom/mimikko/mimikkoui/task/ui/b;->a(Landroid/graphics/drawable/Drawable;III)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p1

    sget v0, Lcom/mimikko/user/b$h;->guide_imge_click:I

    const/16 v2, 0x280

    const/high16 v3, 0x41a00000    # 20.0f

    .line 182
    invoke-static {p0, v3}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v4

    neg-int v4, v4

    const/high16 v5, 0x41f00000    # 30.0f

    invoke-static {p0, v5}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v5

    neg-int v5, v5

    .line 181
    invoke-virtual {p1, v0, v2, v4, v5}, Lcom/mimikko/mimikkoui/task/ui/b;->r(IIII)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p1

    .line 183
    invoke-static {v1}, Ldef/blr;->kd(I)I

    move-result v0

    const/16 v1, 0x4080

    const/4 v2, 0x0

    .line 184
    invoke-static {p0, v3}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v3

    .line 183
    invoke-virtual {p1, v0, v1, v2, v3}, Lcom/mimikko/mimikkoui/task/ui/b;->s(IIII)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p1

    .line 185
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/task/ui/b;->asW()Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p1

    .line 186
    invoke-virtual {p1, p0}, Lcom/mimikko/mimikkoui/task/ui/b;->aa(Landroid/app/Activity;)V

    return-void

    :cond_1
    :goto_0
    const-string p0, "UserCenterTaskUtils"

    const-string v0, "tipCommonUserItemStep: can not found view step = 9"

    .line 175
    invoke-static {p0, v0}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 176
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/task/ui/b;->close()V

    return-void
.end method
