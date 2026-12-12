.class public Ldef/blg;
.super Ljava/lang/Object;
.source "MyServantTaskUtils.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "MyServantTaskUtils"

.field private static final bXR:Lcom/mimikko/mimikkoui/task/TaskType;

.field private static final bXS:I = 0x1

.field private static final bXT:I = 0x2

.field private static final bXU:I = 0x3

.field private static final bXV:I = 0x4

.field private static final bXW:I = 0x5

.field private static final bXX:I = 0x6

.field private static final bXY:I = 0x7


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 33
    sget-object v0, Lcom/mimikko/mimikkoui/task/TaskType;->MY_SERVANT:Lcom/mimikko/mimikkoui/task/TaskType;

    sput-object v0, Ldef/blg;->bXR:Lcom/mimikko/mimikkoui/task/TaskType;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;)V
    .locals 6
    .param p0    # Landroid/app/Activity;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p1    # Lcom/mimikko/mimikkoui/task/ui/b;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 66
    sget v0, Lcom/mimikko/servant/b$i;->layout_servant_info_container:I

    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 67
    new-instance v1, Landroid/graphics/Rect;

    invoke-direct {v1}, Landroid/graphics/Rect;-><init>()V

    .line 68
    invoke-virtual {v0, v1}, Landroid/view/View;->getGlobalVisibleRect(Landroid/graphics/Rect;)Z

    const/4 v0, 0x0

    .line 69
    invoke-static {p0, v1, v0}, Lcom/mimikko/mimikkoui/task/h;->a(Landroid/app/Activity;Landroid/graphics/Rect;I)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    const/4 v3, 0x2

    .line 71
    invoke-virtual {p1, v3}, Lcom/mimikko/mimikkoui/task/ui/b;->nB(I)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p1

    iget v4, v1, Landroid/graphics/Rect;->left:I

    iget v1, v1, Landroid/graphics/Rect;->top:I

    const/4 v5, 0x5

    .line 72
    invoke-virtual {p1, v2, v5, v4, v1}, Lcom/mimikko/mimikkoui/task/ui/b;->a(Landroid/graphics/drawable/Drawable;III)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p1

    .line 73
    invoke-static {v3}, Ldef/blg;->kd(I)I

    move-result v1

    const/high16 v2, 0x41200000    # 10.0f

    .line 74
    invoke-static {p0, v2}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v2

    const/16 v3, 0x90

    .line 73
    invoke-virtual {p1, v1, v3, v0, v2}, Lcom/mimikko/mimikkoui/task/ui/b;->s(IIII)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p1

    new-instance v0, Ldef/-$$Lambda$blg$c-5Dt6jFqXKrjKsoYhpOzz4pwNE;

    invoke-direct {v0, p0}, Ldef/-$$Lambda$blg$c-5Dt6jFqXKrjKsoYhpOzz4pwNE;-><init>(Landroid/app/Activity;)V

    .line 75
    invoke-virtual {p1, p0, v0}, Lcom/mimikko/mimikkoui/task/ui/b;->a(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/d;)V

    return-void
.end method

.method public static a(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;IILcom/mimikko/mimikkoui/task/ui/d;)V
    .locals 5
    .param p0    # Landroid/app/Activity;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p1    # Lcom/mimikko/mimikkoui/task/ui/b;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # I
        .annotation build Landroid/support/annotation/IdRes;
        .end annotation
    .end param
    .param p4    # Lcom/mimikko/mimikkoui/task/ui/d;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 113
    invoke-virtual {p0, p2}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object p2

    .line 114
    sget v0, Lcom/mimikko/servant/b$i;->icon:I

    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 115
    sget v1, Lcom/mimikko/servant/b$i;->label:I

    invoke-virtual {p2, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    .line 116
    new-instance v1, Landroid/graphics/Rect;

    invoke-direct {v1}, Landroid/graphics/Rect;-><init>()V

    .line 117
    invoke-virtual {v0, v1}, Landroid/view/View;->getGlobalVisibleRect(Landroid/graphics/Rect;)Z

    .line 118
    invoke-static {p2}, Ldef/bhv;->p(Landroid/widget/TextView;)I

    move-result v0

    const/high16 v2, 0x41200000    # 10.0f

    invoke-static {p0, v2}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v2

    add-int/2addr v0, v2

    .line 119
    invoke-virtual {p2}, Landroid/widget/TextView;->getPaint()Landroid/text/TextPaint;

    move-result-object v2

    sget v3, Lcom/mimikko/servant/b$n;->text_current_servant:I

    invoke-virtual {p0, v3}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v2

    float-to-int v2, v2

    .line 120
    iget v3, v1, Landroid/graphics/Rect;->top:I

    invoke-virtual {v1}, Landroid/graphics/Rect;->height()I

    move-result v4

    sub-int/2addr v4, v0

    div-int/lit8 v4, v4, 0x2

    add-int/2addr v3, v4

    iput v3, v1, Landroid/graphics/Rect;->top:I

    .line 121
    iget v3, v1, Landroid/graphics/Rect;->top:I

    add-int/2addr v3, v0

    iput v3, v1, Landroid/graphics/Rect;->bottom:I

    .line 122
    iget v0, v1, Landroid/graphics/Rect;->left:I

    const/high16 v3, 0x40800000    # 4.0f

    invoke-static {p0, v3}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v3

    sub-int/2addr v0, v3

    iput v0, v1, Landroid/graphics/Rect;->left:I

    .line 123
    iget v0, v1, Landroid/graphics/Rect;->right:I

    invoke-virtual {p2}, Landroid/widget/TextView;->getPaddingStart()I

    move-result p2

    add-int/2addr v0, p2

    add-int/2addr v0, v2

    const/high16 p2, 0x41a00000    # 20.0f

    .line 124
    invoke-static {p0, p2}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result p2

    add-int/2addr v0, p2

    iput v0, v1, Landroid/graphics/Rect;->right:I

    .line 125
    invoke-static {p0, v1}, Lcom/mimikko/mimikkoui/task/h;->a(Landroid/app/Activity;Landroid/graphics/Rect;)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    const/4 v0, 0x7

    if-ne p3, v0, :cond_0

    .line 128
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/task/ui/b;->asW()Lcom/mimikko/mimikkoui/task/ui/b;

    .line 130
    :cond_0
    invoke-virtual {p1, p3}, Lcom/mimikko/mimikkoui/task/ui/b;->nB(I)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p1

    const/4 v0, 0x5

    iget v2, v1, Landroid/graphics/Rect;->left:I

    iget v1, v1, Landroid/graphics/Rect;->top:I

    .line 131
    invoke-virtual {p1, p2, v0, v2, v1}, Lcom/mimikko/mimikkoui/task/ui/b;->a(Landroid/graphics/drawable/Drawable;III)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p1

    .line 132
    invoke-static {p3}, Ldef/blg;->kd(I)I

    move-result p2

    const/16 p3, 0x1200

    const/high16 v0, 0x41700000    # 15.0f

    .line 133
    invoke-static {p0, v0}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v0

    const/high16 v1, 0x40000000    # 2.0f

    invoke-static {p0, v1}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v1

    neg-int v1, v1

    .line 132
    invoke-virtual {p1, p2, p3, v0, v1}, Lcom/mimikko/mimikkoui/task/ui/b;->s(IIII)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p1

    .line 134
    invoke-virtual {p1, p0, p4}, Lcom/mimikko/mimikkoui/task/ui/b;->a(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/d;)V

    return-void
.end method

.method public static am(Landroid/app/Activity;)Z
    .locals 3
    .param p0    # Landroid/app/Activity;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 84
    invoke-static {}, Lcom/mimikko/mimikkoui/task/b;->asG()Lcom/mimikko/mimikkoui/task/b;

    move-result-object v0

    sget-object v1, Ldef/blg;->bXR:Lcom/mimikko/mimikkoui/task/TaskType;

    const/4 v2, 0x2

    invoke-virtual {v0, v1, v2}, Lcom/mimikko/mimikkoui/task/b;->a(Lcom/mimikko/mimikkoui/task/TaskType;I)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 85
    invoke-static {}, Lcom/mimikko/mimikkoui/task/b;->asG()Lcom/mimikko/mimikkoui/task/b;

    move-result-object v0

    sget-object v2, Ldef/blg;->bXR:Lcom/mimikko/mimikkoui/task/TaskType;

    invoke-virtual {v0, v2}, Lcom/mimikko/mimikkoui/task/b;->c(Lcom/mimikko/mimikkoui/task/TaskType;)Lcom/mimikko/mimikkoui/task/TaskEvent;

    move-result-object v0

    if-nez v0, :cond_0

    return v1

    .line 89
    :cond_0
    new-instance v1, Lcom/mimikko/mimikkoui/task/ui/b;

    invoke-direct {v1, p0, v0}, Lcom/mimikko/mimikkoui/task/ui/b;-><init>(Landroid/content/Context;Lcom/mimikko/mimikkoui/task/TaskEvent;)V

    invoke-static {p0, v1}, Ldef/blg;->a(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;)V

    const/4 p0, 0x1

    return p0

    :cond_1
    return v1
.end method

.method public static an(Landroid/app/Activity;)Z
    .locals 3
    .param p0    # Landroid/app/Activity;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 101
    invoke-static {}, Lcom/mimikko/mimikkoui/task/b;->asG()Lcom/mimikko/mimikkoui/task/b;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/mimikko/mimikkoui/task/b;->fK(Landroid/content/Context;)Lcom/mimikko/mimikkoui/task/c;

    move-result-object v0

    .line 102
    instance-of v1, v0, Lcom/mimikko/mimikkoui/task/ui/b;

    if-eqz v1, :cond_0

    .line 103
    invoke-interface {v0}, Lcom/mimikko/mimikkoui/task/c;->asL()Lcom/mimikko/mimikkoui/task/TaskEvent;

    move-result-object v1

    iget v1, v1, Lcom/mimikko/mimikkoui/task/TaskEvent;->taskId:I

    sget-object v2, Ldef/blg;->bXR:Lcom/mimikko/mimikkoui/task/TaskType;

    iget v2, v2, Lcom/mimikko/mimikkoui/task/TaskType;->taskId:I

    if-ne v1, v2, :cond_0

    invoke-interface {v0}, Lcom/mimikko/mimikkoui/task/c;->asL()Lcom/mimikko/mimikkoui/task/TaskEvent;

    move-result-object v1

    iget v1, v1, Lcom/mimikko/mimikkoui/task/TaskEvent;->progress:I

    const/4 v2, 0x2

    if-ne v1, v2, :cond_0

    .line 104
    check-cast v0, Lcom/mimikko/mimikkoui/task/ui/b;

    invoke-static {p0, v0}, Ldef/blg;->a(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;)V

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method private static kd(I)I
    .locals 3

    packed-switch p0, :pswitch_data_0

    .line 61
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "MyServantTaskUtils getTipTextResId illegal step="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 59
    :pswitch_0
    sget p0, Lcom/mimikko/servant/b$n;->guide_tip_my_servant_07:I

    return p0

    .line 57
    :pswitch_1
    sget p0, Lcom/mimikko/servant/b$n;->guide_tip_my_servant_06:I

    return p0

    .line 55
    :pswitch_2
    sget p0, Lcom/mimikko/servant/b$n;->guide_tip_my_servant_05:I

    return p0

    .line 53
    :pswitch_3
    sget p0, Lcom/mimikko/servant/b$n;->guide_tip_my_servant_04:I

    return p0

    .line 51
    :pswitch_4
    sget p0, Lcom/mimikko/servant/b$n;->guide_tip_my_servant_03:I

    return p0

    .line 49
    :pswitch_5
    sget p0, Lcom/mimikko/servant/b$n;->guide_tip_my_servant_02:I

    return p0

    .line 47
    :pswitch_6
    sget p0, Lcom/mimikko/servant/b$n;->guide_tip_my_servant_01:I

    return p0

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public static synthetic lambda$0WxYsL49uKFzBOfBC9N9VK3-q3c(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;I)V
    .locals 0

    invoke-static {p0, p1, p2}, Ldef/blg;->v(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;I)V

    return-void
.end method

.method public static synthetic lambda$2rckCy7wNgOlyEspVOZhI8sIVKE(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;I)V
    .locals 0

    invoke-static {p0, p1, p2}, Ldef/blg;->s(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;I)V

    return-void
.end method

.method public static synthetic lambda$9TAT6JWAUJj18Pbs5Seb0bAt3_A(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;I)V
    .locals 0

    invoke-static {p0, p1, p2}, Ldef/blg;->w(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;I)V

    return-void
.end method

.method public static synthetic lambda$MyFvR4AS9eXtsfPlyPoazg24Z3c(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;I)V
    .locals 0

    invoke-static {p0, p1, p2}, Ldef/blg;->t(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;I)V

    return-void
.end method

.method public static synthetic lambda$_2T6apZg0G1vGUX_8q56HK3TW3c(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;I)V
    .locals 0

    invoke-static {p0, p1, p2}, Ldef/blg;->u(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;I)V

    return-void
.end method

.method public static synthetic lambda$c-5Dt6jFqXKrjKsoYhpOzz4pwNE(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;I)V
    .locals 0

    invoke-static {p0, p1, p2}, Ldef/blg;->x(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;I)V

    return-void
.end method

.method public static n(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;)V
    .locals 3
    .param p0    # Landroid/app/Activity;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p1    # Lcom/mimikko/mimikkoui/task/ui/b;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 138
    sget v0, Lcom/mimikko/servant/b$i;->layout_servant:I

    new-instance v1, Ldef/-$$Lambda$blg$9TAT6JWAUJj18Pbs5Seb0bAt3_A;

    invoke-direct {v1, p0}, Ldef/-$$Lambda$blg$9TAT6JWAUJj18Pbs5Seb0bAt3_A;-><init>(Landroid/app/Activity;)V

    const/4 v2, 0x3

    invoke-static {p0, p1, v0, v2, v1}, Ldef/blg;->a(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;IILcom/mimikko/mimikkoui/task/ui/d;)V

    return-void
.end method

.method public static o(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;)V
    .locals 3
    .param p0    # Landroid/app/Activity;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p1    # Lcom/mimikko/mimikkoui/task/ui/b;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 143
    sget v0, Lcom/mimikko/servant/b$i;->layout_servant_appearance:I

    new-instance v1, Ldef/-$$Lambda$blg$0WxYsL49uKFzBOfBC9N9VK3-q3c;

    invoke-direct {v1, p0}, Ldef/-$$Lambda$blg$0WxYsL49uKFzBOfBC9N9VK3-q3c;-><init>(Landroid/app/Activity;)V

    const/4 v2, 0x4

    invoke-static {p0, p1, v0, v2, v1}, Ldef/blg;->a(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;IILcom/mimikko/mimikkoui/task/ui/d;)V

    return-void
.end method

.method public static p(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;)V
    .locals 3
    .param p0    # Landroid/app/Activity;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p1    # Lcom/mimikko/mimikkoui/task/ui/b;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 148
    sget v0, Lcom/mimikko/servant/b$i;->layout_servant_appearance_color:I

    new-instance v1, Ldef/-$$Lambda$blg$_2T6apZg0G1vGUX_8q56HK3TW3c;

    invoke-direct {v1, p0}, Ldef/-$$Lambda$blg$_2T6apZg0G1vGUX_8q56HK3TW3c;-><init>(Landroid/app/Activity;)V

    const/4 v2, 0x5

    invoke-static {p0, p1, v0, v2, v1}, Ldef/blg;->a(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;IILcom/mimikko/mimikkoui/task/ui/d;)V

    return-void
.end method

.method public static q(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;)V
    .locals 3
    .param p0    # Landroid/app/Activity;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p1    # Lcom/mimikko/mimikkoui/task/ui/b;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 153
    sget v0, Lcom/mimikko/servant/b$i;->layout_servant_voice_language:I

    new-instance v1, Ldef/-$$Lambda$blg$MyFvR4AS9eXtsfPlyPoazg24Z3c;

    invoke-direct {v1, p0}, Ldef/-$$Lambda$blg$MyFvR4AS9eXtsfPlyPoazg24Z3c;-><init>(Landroid/app/Activity;)V

    const/4 v2, 0x6

    invoke-static {p0, p1, v0, v2, v1}, Ldef/blg;->a(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;IILcom/mimikko/mimikkoui/task/ui/d;)V

    return-void
.end method

.method public static r(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;)V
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
    sget v0, Lcom/mimikko/servant/b$i;->layout_servant_setting:I

    new-instance v1, Ldef/-$$Lambda$blg$2rckCy7wNgOlyEspVOZhI8sIVKE;

    invoke-direct {v1, p0}, Ldef/-$$Lambda$blg$2rckCy7wNgOlyEspVOZhI8sIVKE;-><init>(Landroid/app/Activity;)V

    const/4 v2, 0x7

    invoke-static {p0, p1, v0, v2, v1}, Ldef/blg;->a(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;IILcom/mimikko/mimikkoui/task/ui/d;)V

    return-void
.end method

.method private static synthetic s(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;I)V
    .locals 0

    .line 160
    sget-object p1, Ldef/blg;->bXR:Lcom/mimikko/mimikkoui/task/TaskType;

    invoke-static {p0, p1}, Lcom/mimikko/mimikkoui/task/h;->a(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/TaskType;)Z

    return-void
.end method

.method private static synthetic t(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;I)V
    .locals 0

    .line 154
    invoke-static {p0, p1}, Ldef/blg;->r(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;)V

    return-void
.end method

.method private static synthetic u(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;I)V
    .locals 0

    .line 149
    invoke-static {p0, p1}, Ldef/blg;->q(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;)V

    return-void
.end method

.method private static synthetic v(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;I)V
    .locals 0

    .line 144
    invoke-static {p0, p1}, Ldef/blg;->p(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;)V

    return-void
.end method

.method private static synthetic w(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;I)V
    .locals 0

    .line 139
    invoke-static {p0, p1}, Ldef/blg;->o(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;)V

    return-void
.end method

.method private static synthetic x(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;I)V
    .locals 0

    .line 75
    invoke-static {p0, p1}, Ldef/blg;->n(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;)V

    return-void
.end method
