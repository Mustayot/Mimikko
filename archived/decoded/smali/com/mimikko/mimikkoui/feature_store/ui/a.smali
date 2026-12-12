.class public Lcom/mimikko/mimikkoui/feature_store/ui/a;
.super Ljava/lang/Object;
.source "ShopCenterTaskUtils.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "ShopCenterTaskUtils"

.field public static final bXR:Lcom/mimikko/mimikkoui/task/TaskType;

.field private static final bXS:I = 0x1

.field private static final bXT:I = 0x2

.field private static final bXU:I = 0x3

.field private static final bXV:I = 0x4

.field private static final bXW:I = 0x5


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 25
    sget-object v0, Lcom/mimikko/mimikkoui/task/TaskType;->STORE:Lcom/mimikko/mimikkoui/task/TaskType;

    sput-object v0, Lcom/mimikko/mimikkoui/feature_store/ui/a;->bXR:Lcom/mimikko/mimikkoui/task/TaskType;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static a(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;ILcom/mimikko/mimikkoui/task/ui/d;)V
    .locals 4
    .param p0    # Landroid/app/Activity;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p1    # Lcom/mimikko/mimikkoui/task/ui/b;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p3    # Lcom/mimikko/mimikkoui/task/ui/d;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 67
    invoke-static {p0}, Ldef/bhk;->gm(Landroid/content/Context;)I

    move-result v0

    const/high16 v1, 0x43910000    # 290.0f

    .line 68
    invoke-static {p0, v1}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v1

    sub-int/2addr v0, v1

    div-int/lit8 v0, v0, 0x2

    const/4 v1, 0x5

    if-ne p2, v1, :cond_0

    .line 70
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/task/ui/b;->asW()Lcom/mimikko/mimikkoui/task/ui/b;

    .line 72
    :cond_0
    invoke-virtual {p1, p2}, Lcom/mimikko/mimikkoui/task/ui/b;->nB(I)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p1

    .line 73
    invoke-static {p2}, Lcom/mimikko/mimikkoui/feature_store/ui/a;->kM(I)I

    move-result v1

    const/16 v2, 0x14

    const/4 v3, 0x0

    invoke-virtual {p1, v1, v2, v3, v0}, Lcom/mimikko/mimikkoui/task/ui/b;->q(IIII)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p1

    .line 74
    invoke-static {p2}, Lcom/mimikko/mimikkoui/feature_store/ui/a;->kd(I)I

    move-result p2

    const/16 v0, 0x90

    const/high16 v1, 0x41c80000    # 25.0f

    .line 75
    invoke-static {p0, v1}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v1

    .line 74
    invoke-virtual {p1, p2, v0, v3, v1}, Lcom/mimikko/mimikkoui/task/ui/b;->s(IIII)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p1

    .line 76
    invoke-virtual {p1, p0, p3}, Lcom/mimikko/mimikkoui/task/ui/b;->a(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/d;)V

    return-void
.end method

.method private static synthetic e(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;I)V
    .locals 0

    .line 101
    sget-object p1, Lcom/mimikko/mimikkoui/feature_store/ui/a;->bXR:Lcom/mimikko/mimikkoui/task/TaskType;

    invoke-static {p0, p1}, Lcom/mimikko/mimikkoui/task/h;->a(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/TaskType;)Z

    return-void
.end method

.method private static f(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;)V
    .locals 2
    .param p0    # Landroid/app/Activity;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 92
    new-instance v0, Lcom/mimikko/mimikkoui/feature_store/ui/-$$Lambda$a$vbH1INCSBNBW_7d64suzSH6VyJ4;

    invoke-direct {v0, p0}, Lcom/mimikko/mimikkoui/feature_store/ui/-$$Lambda$a$vbH1INCSBNBW_7d64suzSH6VyJ4;-><init>(Landroid/app/Activity;)V

    const/4 v1, 0x3

    invoke-static {p0, p1, v1, v0}, Lcom/mimikko/mimikkoui/feature_store/ui/a;->a(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;ILcom/mimikko/mimikkoui/task/ui/d;)V

    return-void
.end method

.method private static synthetic f(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;I)V
    .locals 0

    .line 96
    invoke-static {p0, p1}, Lcom/mimikko/mimikkoui/feature_store/ui/a;->h(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;)V

    return-void
.end method

.method private static g(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;)V
    .locals 2
    .param p0    # Landroid/app/Activity;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 96
    new-instance v0, Lcom/mimikko/mimikkoui/feature_store/ui/-$$Lambda$a$_jY6RpdP0q3Gc3tAgM5mTKGVCio;

    invoke-direct {v0, p0}, Lcom/mimikko/mimikkoui/feature_store/ui/-$$Lambda$a$_jY6RpdP0q3Gc3tAgM5mTKGVCio;-><init>(Landroid/app/Activity;)V

    const/4 v1, 0x4

    invoke-static {p0, p1, v1, v0}, Lcom/mimikko/mimikkoui/feature_store/ui/a;->a(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;ILcom/mimikko/mimikkoui/task/ui/d;)V

    return-void
.end method

.method private static synthetic g(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;I)V
    .locals 0

    .line 92
    invoke-static {p0, p1}, Lcom/mimikko/mimikkoui/feature_store/ui/a;->g(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;)V

    return-void
.end method

.method private static h(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;)V
    .locals 2
    .param p0    # Landroid/app/Activity;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 100
    new-instance v0, Lcom/mimikko/mimikkoui/feature_store/ui/-$$Lambda$a$gPyD1O4OzJ3afN0jGhGpZfPioKs;

    invoke-direct {v0, p0}, Lcom/mimikko/mimikkoui/feature_store/ui/-$$Lambda$a$gPyD1O4OzJ3afN0jGhGpZfPioKs;-><init>(Landroid/app/Activity;)V

    const/4 v1, 0x5

    invoke-static {p0, p1, v1, v0}, Lcom/mimikko/mimikkoui/feature_store/ui/a;->a(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;ILcom/mimikko/mimikkoui/task/ui/d;)V

    return-void
.end method

.method private static synthetic h(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;I)V
    .locals 0

    .line 88
    invoke-static {p0, p1}, Lcom/mimikko/mimikkoui/feature_store/ui/a;->f(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;)V

    return-void
.end method

.method private static kM(I)I
    .locals 3

    packed-switch p0, :pswitch_data_0

    .line 61
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "ShopCenterTaskUtils getHotImageResId illegal step="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 59
    :pswitch_0
    sget p0, Ldef/axq$h;->guide_task_image_store_05:I

    return p0

    .line 57
    :pswitch_1
    sget p0, Ldef/axq$h;->guide_task_image_store_04:I

    return p0

    .line 55
    :pswitch_2
    sget p0, Ldef/axq$h;->guide_task_image_store_03:I

    return p0

    .line 53
    :pswitch_3
    sget p0, Ldef/axq$h;->guide_task_image_store_02:I

    return p0

    :pswitch_data_0
    .packed-switch 0x2
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private static kd(I)I
    .locals 3

    packed-switch p0, :pswitch_data_0

    .line 46
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "ShopCenterTaskUtils getTipTextResId illegal step="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 44
    :pswitch_0
    sget p0, Ldef/axq$m;->guide_tip_store_05:I

    return p0

    .line 42
    :pswitch_1
    sget p0, Ldef/axq$m;->guide_tip_store_04:I

    return p0

    .line 40
    :pswitch_2
    sget p0, Ldef/axq$m;->guide_tip_store_03:I

    return p0

    .line 38
    :pswitch_3
    sget p0, Ldef/axq$m;->guide_tip_store_02:I

    return p0

    .line 36
    :pswitch_4
    sget p0, Ldef/axq$m;->guide_tip_store_01:I

    return p0

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public static synthetic lambda$RbTPTGpx9Ya_eEhuO95sy1h0MzY(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;I)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/mimikko/mimikkoui/feature_store/ui/a;->h(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;I)V

    return-void
.end method

.method public static synthetic lambda$_jY6RpdP0q3Gc3tAgM5mTKGVCio(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;I)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/mimikko/mimikkoui/feature_store/ui/a;->f(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;I)V

    return-void
.end method

.method public static synthetic lambda$gPyD1O4OzJ3afN0jGhGpZfPioKs(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;I)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/mimikko/mimikkoui/feature_store/ui/a;->e(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;I)V

    return-void
.end method

.method public static synthetic lambda$vbH1INCSBNBW_7d64suzSH6VyJ4(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;I)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/mimikko/mimikkoui/feature_store/ui/a;->g(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;I)V

    return-void
.end method

.method public static u(Landroid/app/Activity;)V
    .locals 3
    .param p0    # Landroid/app/Activity;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 81
    invoke-static {}, Lcom/mimikko/mimikkoui/task/b;->asG()Lcom/mimikko/mimikkoui/task/b;

    move-result-object v0

    sget-object v1, Lcom/mimikko/mimikkoui/feature_store/ui/a;->bXR:Lcom/mimikko/mimikkoui/task/TaskType;

    const/4 v2, 0x2

    invoke-virtual {v0, v1, v2}, Lcom/mimikko/mimikkoui/task/b;->a(Lcom/mimikko/mimikkoui/task/TaskType;I)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 84
    :cond_0
    invoke-static {}, Lcom/mimikko/mimikkoui/task/b;->asG()Lcom/mimikko/mimikkoui/task/b;

    move-result-object v0

    sget-object v1, Lcom/mimikko/mimikkoui/feature_store/ui/a;->bXR:Lcom/mimikko/mimikkoui/task/TaskType;

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/task/b;->c(Lcom/mimikko/mimikkoui/task/TaskType;)Lcom/mimikko/mimikkoui/task/TaskEvent;

    move-result-object v0

    if-nez v0, :cond_1

    return-void

    .line 88
    :cond_1
    new-instance v1, Lcom/mimikko/mimikkoui/task/ui/b;

    invoke-direct {v1, p0, v0}, Lcom/mimikko/mimikkoui/task/ui/b;-><init>(Landroid/content/Context;Lcom/mimikko/mimikkoui/task/TaskEvent;)V

    new-instance v0, Lcom/mimikko/mimikkoui/feature_store/ui/-$$Lambda$a$RbTPTGpx9Ya_eEhuO95sy1h0MzY;

    invoke-direct {v0, p0}, Lcom/mimikko/mimikkoui/feature_store/ui/-$$Lambda$a$RbTPTGpx9Ya_eEhuO95sy1h0MzY;-><init>(Landroid/app/Activity;)V

    invoke-static {p0, v1, v2, v0}, Lcom/mimikko/mimikkoui/feature_store/ui/a;->a(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;ILcom/mimikko/mimikkoui/task/ui/d;)V

    return-void
.end method
