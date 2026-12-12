.class public Ldef/bam;
.super Ljava/lang/Object;
.source "BangumiTaskUtils.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "BangumiTaskUtils"

.field public static final bXR:Lcom/mimikko/mimikkoui/task/TaskType;

.field public static final bXS:I = 0x1

.field public static final bXT:I = 0x2

.field public static final bXU:I = 0x3

.field public static final bXV:I = 0x4

.field public static final bXW:I = 0x5

.field public static final bXX:I = 0x6

.field public static final bXY:I = 0x7

.field private static bYb:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 32
    sget-object v0, Lcom/mimikko/mimikkoui/task/TaskType;->BANGUMI:Lcom/mimikko/mimikkoui/task/TaskType;

    sput-object v0, Ldef/bam;->bXR:Lcom/mimikko/mimikkoui/task/TaskType;

    const/4 v0, 0x0

    .line 42
    sput v0, Ldef/bam;->bYb:I

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a(Landroid/app/Activity;Landroid/support/v4/app/Fragment;Lcom/mimikko/mimikkoui/task/ui/b;)V
    .locals 4
    .param p0    # Landroid/app/Activity;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p1    # Landroid/support/v4/app/Fragment;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Lcom/mimikko/mimikkoui/task/ui/b;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 222
    invoke-virtual {p1}, Landroid/support/v4/app/Fragment;->getView()Landroid/view/View;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    const-string v0, "BangumiTaskUtils"

    const-string v1, "checkAndTipTaskStep7: "

    .line 225
    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 226
    invoke-virtual {p1}, Landroid/support/v4/app/Fragment;->getView()Landroid/view/View;

    move-result-object p1

    sget v0, Ldef/bak$i;->home:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    if-nez p1, :cond_1

    return-void

    .line 230
    :cond_1
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    .line 231
    invoke-virtual {p1, v0}, Landroid/view/View;->getGlobalVisibleRect(Landroid/graphics/Rect;)Z

    const/high16 p1, 0x40c00000    # 6.0f

    .line 232
    invoke-static {p0, p1}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v1

    invoke-static {p0, p1}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result p1

    invoke-virtual {v0, v1, p1}, Landroid/graphics/Rect;->inset(II)V

    const/high16 p1, 0x41000000    # 8.0f

    .line 234
    invoke-static {p0, p1}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result p1

    invoke-static {p0, v0, p1}, Lcom/mimikko/mimikkoui/task/h;->a(Landroid/app/Activity;Landroid/graphics/Rect;I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    if-nez p1, :cond_2

    return-void

    :cond_2
    const/4 v1, 0x7

    .line 238
    invoke-virtual {p2, v1}, Lcom/mimikko/mimikkoui/task/ui/b;->nB(I)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p2

    const/16 v2, 0x8

    .line 239
    invoke-virtual {p2, v2}, Lcom/mimikko/mimikkoui/task/ui/b;->nE(I)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p2

    const/4 v2, 0x5

    iget v3, v0, Landroid/graphics/Rect;->left:I

    iget v0, v0, Landroid/graphics/Rect;->top:I

    .line 240
    invoke-virtual {p2, p1, v2, v3, v0}, Lcom/mimikko/mimikkoui/task/ui/b;->a(Landroid/graphics/drawable/Drawable;III)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p1

    .line 241
    invoke-static {v1}, Ldef/bam;->kd(I)I

    move-result p2

    const/16 v0, 0x480

    const/4 v1, 0x0

    const/high16 v2, 0x41700000    # 15.0f

    .line 242
    invoke-static {p0, v2}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v2

    .line 241
    invoke-virtual {p1, p2, v0, v1, v2}, Lcom/mimikko/mimikkoui/task/ui/b;->s(IIII)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p1

    .line 243
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/task/ui/b;->asW()Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p1

    new-instance p2, Ldef/-$$Lambda$bam$BtOFMT_NhGNfEVABTTzgJJz7IXY;

    invoke-direct {p2, p0}, Ldef/-$$Lambda$bam$BtOFMT_NhGNfEVABTTzgJJz7IXY;-><init>(Landroid/app/Activity;)V

    .line 244
    invoke-virtual {p1, p2}, Lcom/mimikko/mimikkoui/task/ui/b;->a(Lcom/mimikko/mimikkoui/task/ui/d;)V

    return-void
.end method

.method private static synthetic a(Landroid/app/Activity;Landroid/support/v4/app/Fragment;Lcom/mimikko/mimikkoui/task/ui/b;I)V
    .locals 0

    .line 216
    invoke-static {p0, p1, p2}, Ldef/bam;->a(Landroid/app/Activity;Landroid/support/v4/app/Fragment;Lcom/mimikko/mimikkoui/task/ui/b;)V

    return-void
.end method

.method private static a(Landroid/app/Activity;Landroid/view/View;Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a;)V
    .locals 3
    .param p0    # Landroid/app/Activity;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p1    # Landroid/view/View;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 107
    new-instance v0, Ldef/-$$Lambda$bam$wXj8hqXPWxAzEOTUVLARcahp9W0;

    invoke-direct {v0, p0, p1, p2}, Ldef/-$$Lambda$bam$wXj8hqXPWxAzEOTUVLARcahp9W0;-><init>(Landroid/app/Activity;Landroid/view/View;Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a;)V

    const-wide/16 v1, 0x64

    invoke-virtual {p1, v0, v1, v2}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method private static a(Landroid/app/Activity;Landroid/view/View;Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a;Lcom/mimikko/mimikkoui/task/ui/b;)V
    .locals 4
    .param p0    # Landroid/app/Activity;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p1    # Landroid/view/View;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p3    # Lcom/mimikko/mimikkoui/task/ui/b;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 92
    invoke-static {p0, p1, p2}, Ldef/bam;->a(Landroid/app/Activity;Landroid/view/View;Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a;)V

    .line 93
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    .line 94
    invoke-virtual {p1, v0}, Landroid/view/View;->getGlobalVisibleRect(Landroid/graphics/Rect;)Z

    const/high16 p1, 0x40c00000    # 6.0f

    .line 95
    invoke-static {p0, p1}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result p1

    invoke-static {p0, v0, p1}, Lcom/mimikko/mimikkoui/task/h;->a(Landroid/app/Activity;Landroid/graphics/Rect;I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    if-nez p1, :cond_0

    return-void

    :cond_0
    const/4 v1, 0x2

    .line 99
    invoke-virtual {p3, v1}, Lcom/mimikko/mimikkoui/task/ui/b;->nB(I)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p3

    const/4 v2, 0x5

    iget v3, v0, Landroid/graphics/Rect;->left:I

    iget v0, v0, Landroid/graphics/Rect;->top:I

    .line 100
    invoke-virtual {p3, p1, v2, v3, v0}, Lcom/mimikko/mimikkoui/task/ui/b;->a(Landroid/graphics/drawable/Drawable;III)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p1

    .line 101
    invoke-static {v1}, Ldef/bam;->kd(I)I

    move-result p3

    const/16 v0, 0x82

    const/high16 v1, 0x41000000    # 8.0f

    .line 102
    invoke-static {p0, v1}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v1

    const/high16 v2, 0x41400000    # 12.0f

    invoke-static {p0, v2}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v2

    .line 101
    invoke-virtual {p1, p3, v0, v1, v2}, Lcom/mimikko/mimikkoui/task/ui/b;->s(IIII)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p1

    new-instance p3, Ldef/-$$Lambda$bam$NjRqNoLteW4KbZLkuoBMhQDmzrU;

    invoke-direct {p3, p0, p2}, Ldef/-$$Lambda$bam$NjRqNoLteW4KbZLkuoBMhQDmzrU;-><init>(Landroid/app/Activity;Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a;)V

    .line 103
    invoke-virtual {p1, p0, p3}, Lcom/mimikko/mimikkoui/task/ui/b;->a(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/d;)V

    return-void
.end method

.method public static a(Landroid/app/Activity;Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a;)V
    .locals 3
    .param p0    # Landroid/app/Activity;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p1    # Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 68
    invoke-static {}, Lcom/mimikko/mimikkoui/task/b;->asG()Lcom/mimikko/mimikkoui/task/b;

    move-result-object v0

    sget-object v1, Ldef/bam;->bXR:Lcom/mimikko/mimikkoui/task/TaskType;

    const/4 v2, 0x2

    invoke-virtual {v0, v1, v2}, Lcom/mimikko/mimikkoui/task/b;->a(Lcom/mimikko/mimikkoui/task/TaskType;I)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 71
    :cond_0
    invoke-static {}, Lcom/mimikko/mimikkoui/task/b;->asG()Lcom/mimikko/mimikkoui/task/b;

    move-result-object v0

    sget-object v1, Ldef/bam;->bXR:Lcom/mimikko/mimikkoui/task/TaskType;

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/task/b;->c(Lcom/mimikko/mimikkoui/task/TaskType;)Lcom/mimikko/mimikkoui/task/TaskEvent;

    move-result-object v0

    .line 72
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a;->getView()Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_4

    if-nez v0, :cond_1

    goto :goto_0

    .line 75
    :cond_1
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a;->getView()Landroid/view/View;

    move-result-object v1

    sget v2, Ldef/bak$i;->recycler_view:I

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/support/v7/widget/RecyclerView;

    .line 76
    invoke-virtual {v1}, Landroid/support/v7/widget/RecyclerView;->getChildCount()I

    move-result v2

    if-gez v2, :cond_2

    return-void

    :cond_2
    const/4 v2, 0x0

    .line 81
    sput v2, Ldef/bam;->bYb:I

    .line 82
    invoke-virtual {v1, v2}, Landroid/support/v7/widget/RecyclerView;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    if-nez v1, :cond_3

    return-void

    .line 86
    :cond_3
    sget v2, Ldef/bak$i;->bangumi_container:I

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    .line 87
    new-instance v2, Lcom/mimikko/mimikkoui/task/ui/b;

    invoke-direct {v2, p0, v0}, Lcom/mimikko/mimikkoui/task/ui/b;-><init>(Landroid/content/Context;Lcom/mimikko/mimikkoui/task/TaskEvent;)V

    invoke-static {p0, v1, p1, v2}, Ldef/bam;->a(Landroid/app/Activity;Landroid/view/View;Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a;Lcom/mimikko/mimikkoui/task/ui/b;)V

    return-void

    :cond_4
    :goto_0
    return-void
.end method

.method public static a(Landroid/app/Activity;Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a;Lcom/mimikko/mimikkoui/task/ui/b;)V
    .locals 5
    .param p0    # Landroid/app/Activity;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p1    # Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Lcom/mimikko/mimikkoui/task/ui/b;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 124
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a;->getParentFragment()Landroid/support/v4/app/Fragment;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 125
    invoke-virtual {v0}, Landroid/support/v4/app/Fragment;->getView()Landroid/view/View;

    move-result-object v1

    if-nez v1, :cond_0

    goto :goto_0

    .line 129
    :cond_0
    invoke-virtual {v0}, Landroid/support/v4/app/Fragment;->getView()Landroid/view/View;

    move-result-object v0

    sget v1, Ldef/bak$i;->tab_layout:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 130
    new-instance v1, Landroid/graphics/Rect;

    invoke-direct {v1}, Landroid/graphics/Rect;-><init>()V

    .line 131
    invoke-virtual {v0, v1}, Landroid/view/View;->getGlobalVisibleRect(Landroid/graphics/Rect;)Z

    const/high16 v0, 0x40c00000    # 6.0f

    .line 132
    invoke-static {p0, v0}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v0

    const/high16 v2, 0x40800000    # 4.0f

    invoke-static {p0, v2}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v3

    invoke-virtual {v1, v0, v3}, Landroid/graphics/Rect;->inset(II)V

    .line 133
    invoke-static {p0, v2}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v0

    invoke-static {p0, v1, v0}, Lcom/mimikko/mimikkoui/task/h;->a(Landroid/app/Activity;Landroid/graphics/Rect;I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    if-nez v0, :cond_1

    .line 135
    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/task/ui/b;->close()V

    return-void

    :cond_1
    const/4 v2, 0x3

    .line 138
    invoke-virtual {p2, v2}, Lcom/mimikko/mimikkoui/task/ui/b;->nB(I)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p2

    const/4 v3, 0x5

    iget v4, v1, Landroid/graphics/Rect;->left:I

    iget v1, v1, Landroid/graphics/Rect;->top:I

    .line 139
    invoke-virtual {p2, v0, v3, v4, v1}, Lcom/mimikko/mimikkoui/task/ui/b;->a(Landroid/graphics/drawable/Drawable;III)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p2

    .line 140
    invoke-static {v2}, Ldef/bam;->kd(I)I

    move-result v0

    const/16 v1, 0x90

    const/4 v2, 0x0

    const/high16 v3, 0x41a00000    # 20.0f

    .line 141
    invoke-static {p0, v3}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v3

    .line 140
    invoke-virtual {p2, v0, v1, v2, v3}, Lcom/mimikko/mimikkoui/task/ui/b;->s(IIII)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p2

    new-instance v0, Ldef/-$$Lambda$bam$NanjwWv_hIvJ50l9-k2n_wBdEgc;

    invoke-direct {v0, p0, p1}, Ldef/-$$Lambda$bam$NanjwWv_hIvJ50l9-k2n_wBdEgc;-><init>(Landroid/app/Activity;Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a;)V

    .line 142
    invoke-virtual {p2, v0}, Lcom/mimikko/mimikkoui/task/ui/b;->a(Lcom/mimikko/mimikkoui/task/ui/d;)V

    return-void

    .line 126
    :cond_2
    :goto_0
    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/task/ui/b;->close()V

    return-void
.end method

.method private static synthetic a(Landroid/app/Activity;Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a;Lcom/mimikko/mimikkoui/task/ui/b;I)V
    .locals 0

    .line 142
    invoke-static {p0, p1, p2}, Ldef/bam;->b(Landroid/app/Activity;Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a;Lcom/mimikko/mimikkoui/task/ui/b;)V

    return-void
.end method

.method private static synthetic b(Landroid/app/Activity;Landroid/view/View;Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a;)V
    .locals 3

    .line 108
    invoke-static {}, Lcom/mimikko/mimikkoui/task/b;->asG()Lcom/mimikko/mimikkoui/task/b;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/mimikko/mimikkoui/task/b;->fK(Landroid/content/Context;)Lcom/mimikko/mimikkoui/task/c;

    move-result-object v0

    .line 109
    instance-of v1, v0, Lcom/mimikko/mimikkoui/task/ui/b;

    if-eqz v1, :cond_1

    invoke-interface {v0}, Lcom/mimikko/mimikkoui/task/c;->asL()Lcom/mimikko/mimikkoui/task/TaskEvent;

    move-result-object v1

    iget v1, v1, Lcom/mimikko/mimikkoui/task/TaskEvent;->progress:I

    const/4 v2, 0x2

    if-ne v1, v2, :cond_1

    invoke-virtual {p0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v1

    if-nez v1, :cond_1

    .line 110
    sget v1, Ldef/bam;->bYb:I

    add-int/lit8 v1, v1, 0x1

    sput v1, Ldef/bam;->bYb:I

    .line 111
    sget v1, Ldef/bam;->bYb:I

    const/4 v2, 0x6

    if-le v1, v2, :cond_0

    return-void

    .line 114
    :cond_0
    check-cast v0, Lcom/mimikko/mimikkoui/task/ui/b;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/task/ui/b;->eD(Z)V

    .line 116
    invoke-static {p0, p1, p2, v0}, Ldef/bam;->a(Landroid/app/Activity;Landroid/view/View;Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a;Lcom/mimikko/mimikkoui/task/ui/b;)V

    :cond_1
    return-void
.end method

.method public static b(Landroid/app/Activity;Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a;Lcom/mimikko/mimikkoui/task/ui/b;)V
    .locals 4
    .param p0    # Landroid/app/Activity;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p1    # Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Lcom/mimikko/mimikkoui/task/ui/b;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 147
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a;->getView()Landroid/view/View;

    move-result-object v0

    if-nez v0, :cond_0

    .line 148
    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/task/ui/b;->close()V

    return-void

    .line 151
    :cond_0
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a;->getView()Landroid/view/View;

    move-result-object p1

    sget v0, Ldef/bak$i;->recycler_view:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/support/v7/widget/RecyclerView;

    .line 152
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    .line 153
    invoke-virtual {p1, v0}, Landroid/support/v7/widget/RecyclerView;->getGlobalVisibleRect(Landroid/graphics/Rect;)Z

    .line 154
    iget p1, v0, Landroid/graphics/Rect;->left:I

    const/high16 v1, 0x41000000    # 8.0f

    invoke-static {p0, v1}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v1

    add-int/2addr p1, v1

    iput p1, v0, Landroid/graphics/Rect;->left:I

    .line 155
    iget p1, v0, Landroid/graphics/Rect;->left:I

    const/high16 v1, 0x42880000    # 68.0f

    invoke-static {p0, v1}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v1

    add-int/2addr p1, v1

    iput p1, v0, Landroid/graphics/Rect;->right:I

    .line 156
    iget p1, v0, Landroid/graphics/Rect;->top:I

    const/high16 v1, 0x40800000    # 4.0f

    invoke-static {p0, v1}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v2

    add-int/2addr p1, v2

    iput p1, v0, Landroid/graphics/Rect;->top:I

    .line 157
    iget p1, v0, Landroid/graphics/Rect;->bottom:I

    invoke-static {p0, v1}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v2

    sub-int/2addr p1, v2

    iput p1, v0, Landroid/graphics/Rect;->bottom:I

    .line 158
    invoke-static {p0, v1}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result p1

    invoke-static {p0, v0, p1}, Lcom/mimikko/mimikkoui/task/h;->a(Landroid/app/Activity;Landroid/graphics/Rect;I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    if-nez p1, :cond_1

    .line 160
    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/task/ui/b;->close()V

    return-void

    :cond_1
    const/4 v1, 0x4

    .line 163
    invoke-virtual {p2, v1}, Lcom/mimikko/mimikkoui/task/ui/b;->nB(I)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p2

    const/4 v2, 0x5

    iget v3, v0, Landroid/graphics/Rect;->left:I

    iget v0, v0, Landroid/graphics/Rect;->top:I

    .line 164
    invoke-virtual {p2, p1, v2, v3, v0}, Lcom/mimikko/mimikkoui/task/ui/b;->a(Landroid/graphics/drawable/Drawable;III)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p1

    .line 165
    invoke-static {v1}, Ldef/bam;->kd(I)I

    move-result p2

    const v0, 0x8200

    const/high16 v1, 0x41a00000    # 20.0f

    .line 166
    invoke-static {p0, v1}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v1

    const/4 v2, 0x0

    .line 165
    invoke-virtual {p1, p2, v0, v1, v2}, Lcom/mimikko/mimikkoui/task/ui/b;->s(IIII)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p1

    new-instance p2, Ldef/-$$Lambda$bam$QBwK7OX0KatyWkjbdTvlsKI1IuQ;

    invoke-direct {p2, p0}, Ldef/-$$Lambda$bam$QBwK7OX0KatyWkjbdTvlsKI1IuQ;-><init>(Landroid/app/Activity;)V

    .line 167
    invoke-virtual {p1, p2}, Lcom/mimikko/mimikkoui/task/ui/b;->a(Lcom/mimikko/mimikkoui/task/ui/d;)V

    return-void
.end method

.method private static synthetic b(Landroid/app/Activity;Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a;Lcom/mimikko/mimikkoui/task/ui/b;I)V
    .locals 0

    .line 103
    invoke-static {p0, p1, p2}, Ldef/bam;->a(Landroid/app/Activity;Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a;Lcom/mimikko/mimikkoui/task/ui/b;)V

    return-void
.end method

.method public static d(Landroid/app/Activity;Landroid/support/v4/app/Fragment;)V
    .locals 7
    .param p0    # Landroid/app/Activity;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p1    # Landroid/support/v4/app/Fragment;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 193
    invoke-static {}, Lcom/mimikko/mimikkoui/task/b;->asG()Lcom/mimikko/mimikkoui/task/b;

    move-result-object v0

    sget-object v1, Ldef/bam;->bXR:Lcom/mimikko/mimikkoui/task/TaskType;

    const/4 v2, 0x6

    invoke-virtual {v0, v1, v2}, Lcom/mimikko/mimikkoui/task/b;->a(Lcom/mimikko/mimikkoui/task/TaskType;I)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    const-string v0, "BangumiTaskUtils"

    const-string v1, "checkAndTipTaskStep6: "

    .line 196
    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 197
    invoke-static {}, Lcom/mimikko/mimikkoui/task/b;->asG()Lcom/mimikko/mimikkoui/task/b;

    move-result-object v0

    sget-object v1, Ldef/bam;->bXR:Lcom/mimikko/mimikkoui/task/TaskType;

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/task/b;->c(Lcom/mimikko/mimikkoui/task/TaskType;)Lcom/mimikko/mimikkoui/task/TaskEvent;

    move-result-object v0

    .line 198
    invoke-virtual {p1}, Landroid/support/v4/app/Fragment;->getView()Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_3

    if-nez v0, :cond_1

    goto :goto_0

    .line 202
    :cond_1
    invoke-virtual {p1}, Landroid/support/v4/app/Fragment;->getView()Landroid/view/View;

    move-result-object v1

    sget v3, Ldef/bak$i;->tab_layout:I

    invoke-virtual {v1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    .line 203
    new-instance v3, Landroid/graphics/Rect;

    invoke-direct {v3}, Landroid/graphics/Rect;-><init>()V

    .line 204
    invoke-virtual {v1, v3}, Landroid/view/View;->getGlobalVisibleRect(Landroid/graphics/Rect;)Z

    .line 205
    iget v1, v3, Landroid/graphics/Rect;->top:I

    const/high16 v4, 0x40800000    # 4.0f

    invoke-static {p0, v4}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v5

    add-int/2addr v1, v5

    iput v1, v3, Landroid/graphics/Rect;->top:I

    .line 206
    iget v1, v3, Landroid/graphics/Rect;->bottom:I

    invoke-static {p0, v4}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v4

    sub-int/2addr v1, v4

    iput v1, v3, Landroid/graphics/Rect;->bottom:I

    const/4 v1, 0x0

    .line 207
    invoke-static {p0, v3, v1}, Lcom/mimikko/mimikkoui/task/h;->a(Landroid/app/Activity;Landroid/graphics/Rect;I)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    if-nez v4, :cond_2

    return-void

    .line 211
    :cond_2
    new-instance v5, Lcom/mimikko/mimikkoui/task/ui/b;

    invoke-direct {v5, p0, v0}, Lcom/mimikko/mimikkoui/task/ui/b;-><init>(Landroid/content/Context;Lcom/mimikko/mimikkoui/task/TaskEvent;)V

    .line 212
    invoke-virtual {v5, v2}, Lcom/mimikko/mimikkoui/task/ui/b;->nB(I)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object v0

    const/4 v5, 0x5

    iget v6, v3, Landroid/graphics/Rect;->left:I

    iget v3, v3, Landroid/graphics/Rect;->top:I

    .line 213
    invoke-virtual {v0, v4, v5, v6, v3}, Lcom/mimikko/mimikkoui/task/ui/b;->a(Landroid/graphics/drawable/Drawable;III)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object v0

    .line 214
    invoke-static {v2}, Ldef/bam;->kd(I)I

    move-result v2

    const/16 v3, 0x84

    const/high16 v4, 0x41a00000    # 20.0f

    .line 215
    invoke-static {p0, v4}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v4

    .line 214
    invoke-virtual {v0, v2, v3, v1, v4}, Lcom/mimikko/mimikkoui/task/ui/b;->s(IIII)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object v0

    new-instance v1, Ldef/-$$Lambda$bam$hMz7OlIWxavTvq1Z9la7t4v2atY;

    invoke-direct {v1, p0, p1}, Ldef/-$$Lambda$bam$hMz7OlIWxavTvq1Z9la7t4v2atY;-><init>(Landroid/app/Activity;Landroid/support/v4/app/Fragment;)V

    .line 216
    invoke-virtual {v0, p0, v1}, Lcom/mimikko/mimikkoui/task/ui/b;->a(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/d;)V

    return-void

    :cond_3
    :goto_0
    return-void
.end method

.method private static kd(I)I
    .locals 3

    packed-switch p0, :pswitch_data_0

    .line 62
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "BangumiTaskUtils getTipTextResId illegal step="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 60
    :pswitch_0
    sget p0, Ldef/bak$o;->guide_tip_bangumi_07:I

    return p0

    .line 58
    :pswitch_1
    sget p0, Ldef/bak$o;->guide_tip_bangumi_06:I

    return p0

    .line 56
    :pswitch_2
    sget p0, Ldef/bak$o;->guide_tip_bangumi_05:I

    return p0

    .line 54
    :pswitch_3
    sget p0, Ldef/bak$o;->guide_tip_bangumi_04:I

    return p0

    .line 52
    :pswitch_4
    sget p0, Ldef/bak$o;->guide_tip_bangumi_03:I

    return p0

    .line 50
    :pswitch_5
    sget p0, Ldef/bak$o;->guide_tip_bangumi_02:I

    return p0

    .line 48
    :pswitch_6
    sget p0, Ldef/bak$o;->guide_tip_bangumi_01:I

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

.method public static synthetic lambda$BtOFMT_NhGNfEVABTTzgJJz7IXY(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;I)V
    .locals 0

    invoke-static {p0, p1, p2}, Ldef/bam;->n(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;I)V

    return-void
.end method

.method public static synthetic lambda$NanjwWv_hIvJ50l9-k2n_wBdEgc(Landroid/app/Activity;Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a;Lcom/mimikko/mimikkoui/task/ui/b;I)V
    .locals 0

    invoke-static {p0, p1, p2, p3}, Ldef/bam;->a(Landroid/app/Activity;Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a;Lcom/mimikko/mimikkoui/task/ui/b;I)V

    return-void
.end method

.method public static synthetic lambda$NjRqNoLteW4KbZLkuoBMhQDmzrU(Landroid/app/Activity;Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a;Lcom/mimikko/mimikkoui/task/ui/b;I)V
    .locals 0

    invoke-static {p0, p1, p2, p3}, Ldef/bam;->b(Landroid/app/Activity;Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a;Lcom/mimikko/mimikkoui/task/ui/b;I)V

    return-void
.end method

.method public static synthetic lambda$QBwK7OX0KatyWkjbdTvlsKI1IuQ(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;I)V
    .locals 0

    invoke-static {p0, p1, p2}, Ldef/bam;->o(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;I)V

    return-void
.end method

.method public static synthetic lambda$hMz7OlIWxavTvq1Z9la7t4v2atY(Landroid/app/Activity;Landroid/support/v4/app/Fragment;Lcom/mimikko/mimikkoui/task/ui/b;I)V
    .locals 0

    invoke-static {p0, p1, p2, p3}, Ldef/bam;->a(Landroid/app/Activity;Landroid/support/v4/app/Fragment;Lcom/mimikko/mimikkoui/task/ui/b;I)V

    return-void
.end method

.method public static synthetic lambda$wXj8hqXPWxAzEOTUVLARcahp9W0(Landroid/app/Activity;Landroid/view/View;Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a;)V
    .locals 0

    invoke-static {p0, p1, p2}, Ldef/bam;->b(Landroid/app/Activity;Landroid/view/View;Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a;)V

    return-void
.end method

.method public static m(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;)V
    .locals 5
    .param p0    # Landroid/app/Activity;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p1    # Lcom/mimikko/mimikkoui/task/ui/b;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 172
    sget v0, Ldef/bak$i;->navigation:I

    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 173
    sget v1, Ldef/bak$i;->navigation_bangumi_follow:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 174
    invoke-static {v0}, Ldef/bhv;->cb(Landroid/view/View;)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    .line 175
    new-instance v2, Landroid/graphics/Rect;

    invoke-direct {v2}, Landroid/graphics/Rect;-><init>()V

    .line 176
    invoke-virtual {v0, v2}, Landroid/view/View;->getGlobalVisibleRect(Landroid/graphics/Rect;)Z

    if-nez v1, :cond_0

    .line 178
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/task/ui/b;->close()V

    return-void

    :cond_0
    const/4 v0, 0x5

    .line 181
    invoke-virtual {p1, v0}, Lcom/mimikko/mimikkoui/task/ui/b;->nB(I)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p1

    const/16 v3, 0x9

    iget v4, v2, Landroid/graphics/Rect;->left:I

    .line 183
    invoke-static {p0}, Lcom/mimikko/mimikkoui/task/h;->Z(Landroid/app/Activity;)I

    move-result p0

    iget v2, v2, Landroid/graphics/Rect;->bottom:I

    sub-int/2addr p0, v2

    .line 182
    invoke-virtual {p1, v1, v3, v4, p0}, Lcom/mimikko/mimikkoui/task/ui/b;->a(Landroid/graphics/drawable/Drawable;III)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p0

    sget p1, Ldef/bak$h;->guide_task_arrow_to_bottom:I

    const/16 v1, 0x4040

    const/4 v2, 0x0

    .line 184
    invoke-virtual {p0, p1, v1, v2, v2}, Lcom/mimikko/mimikkoui/task/ui/b;->r(IIII)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p0

    .line 186
    invoke-static {v0}, Ldef/bam;->kd(I)I

    move-result p1

    invoke-virtual {p0, p1, v1, v2, v2}, Lcom/mimikko/mimikkoui/task/ui/b;->s(IIII)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p0

    const/4 p1, 0x0

    .line 188
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/task/ui/b;->a(Lcom/mimikko/mimikkoui/task/ui/d;)V

    return-void
.end method

.method private static synthetic n(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;I)V
    .locals 0

    .line 245
    sget-object p1, Ldef/bam;->bXR:Lcom/mimikko/mimikkoui/task/TaskType;

    invoke-static {p0, p1}, Lcom/mimikko/mimikkoui/task/h;->a(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/TaskType;)Z

    return-void
.end method

.method private static synthetic o(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;I)V
    .locals 0

    .line 167
    invoke-static {p0, p1}, Ldef/bam;->m(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;)V

    return-void
.end method
