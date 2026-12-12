.class public Ldef/aya;
.super Ljava/lang/Object;
.source "NewsTaskNewVersionUtils.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldef/aya$a;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "NewsTaskNewVersionUtils"

.field private static final bXR:Lcom/mimikko/mimikkoui/task/TaskType;

.field private static bYb:I

.field private static cjk:Ldef/aya$a;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 31
    sget-object v0, Lcom/mimikko/mimikkoui/task/TaskType;->NEWS:Lcom/mimikko/mimikkoui/task/TaskType;

    sput-object v0, Ldef/aya;->bXR:Lcom/mimikko/mimikkoui/task/TaskType;

    const/4 v0, 0x0

    .line 32
    sput v0, Ldef/aya;->bYb:I

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a(Landroid/app/Activity;Landroid/support/v4/app/Fragment;)V
    .locals 4
    .param p0    # Landroid/app/Activity;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 61
    invoke-static {}, Ldef/aya;->ahQ()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 64
    :cond_0
    invoke-static {}, Ldef/aya;->ahP()Lcom/mimikko/mimikkoui/task/b;

    move-result-object v0

    sget-object v1, Ldef/aya;->bXR:Lcom/mimikko/mimikkoui/task/TaskType;

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/task/b;->c(Lcom/mimikko/mimikkoui/task/TaskType;)Lcom/mimikko/mimikkoui/task/TaskEvent;

    move-result-object v0

    const-string v1, "NewsTaskNewVersionUtils"

    .line 65
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "postDelayed...event="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz v0, :cond_3

    .line 66
    invoke-virtual {p1}, Landroid/support/v4/app/Fragment;->getView()Landroid/view/View;

    move-result-object v1

    instance-of v1, v1, Landroid/view/ViewGroup;

    if-eqz v1, :cond_3

    invoke-virtual {p0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_1

    .line 69
    :cond_1
    invoke-virtual {p1}, Landroid/support/v4/app/Fragment;->getView()Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup;

    .line 70
    new-instance v2, Lcom/mimikko/mimikkoui/task/ui/b;

    invoke-direct {v2, p0, v0}, Lcom/mimikko/mimikkoui/task/ui/b;-><init>(Landroid/content/Context;Lcom/mimikko/mimikkoui/task/TaskEvent;)V

    invoke-static {p0, v1, v2}, Ldef/aya;->a(Landroid/app/Activity;Landroid/view/ViewGroup;Lcom/mimikko/mimikkoui/task/ui/b;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 71
    new-instance v0, Ldef/-$$Lambda$aya$Po-bSw8AFHQBlWn0hn9EaeFzwGw;

    invoke-direct {v0, p0, p1}, Ldef/-$$Lambda$aya$Po-bSw8AFHQBlWn0hn9EaeFzwGw;-><init>(Landroid/app/Activity;Landroid/support/v4/app/Fragment;)V

    const-wide/16 p0, 0x64

    invoke-virtual {v1, v0, p0, p1}, Landroid/view/ViewGroup;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_0

    :cond_2
    const/4 p0, 0x0

    .line 73
    sput p0, Ldef/aya;->bYb:I

    :goto_0
    return-void

    :cond_3
    :goto_1
    return-void
.end method

.method private static a(Landroid/app/Activity;Landroid/view/ViewGroup;)V
    .locals 2
    .param p0    # Landroid/app/Activity;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p1    # Landroid/view/ViewGroup;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 109
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    new-instance v1, Ldef/-$$Lambda$aya$fG9cAQLENS05_4_7OBr8O5mYeIo;

    invoke-direct {v1, p0, p1}, Ldef/-$$Lambda$aya$fG9cAQLENS05_4_7OBr8O5mYeIo;-><init>(Landroid/app/Activity;Landroid/view/ViewGroup;)V

    const-wide/16 p0, 0x64

    invoke-virtual {v0, v1, p0, p1}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public static a(Ldef/aya$a;)V
    .locals 0

    .line 40
    sput-object p0, Ldef/aya;->cjk:Ldef/aya$a;

    return-void
.end method

.method private static a(Landroid/app/Activity;Landroid/view/ViewGroup;Lcom/mimikko/mimikkoui/task/ui/b;)Z
    .locals 4
    .param p0    # Landroid/app/Activity;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p1    # Landroid/view/ViewGroup;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 85
    invoke-static {p1}, Ldef/aya;->j(Landroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    const-string v1, "NewsTaskNewVersionUtils"

    .line 86
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "postDelayed...findTargetView view="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 90
    :cond_0
    invoke-static {p0, p1}, Ldef/aya;->a(Landroid/app/Activity;Landroid/view/ViewGroup;)V

    .line 91
    new-instance p1, Landroid/graphics/Rect;

    invoke-direct {p1}, Landroid/graphics/Rect;-><init>()V

    .line 92
    invoke-virtual {v0, p1}, Landroid/view/View;->getGlobalVisibleRect(Landroid/graphics/Rect;)Z

    .line 93
    iget v0, p1, Landroid/graphics/Rect;->bottom:I

    const/high16 v2, 0x41c00000    # 24.0f

    invoke-static {p0, v2}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v2

    add-int/2addr v0, v2

    iput v0, p1, Landroid/graphics/Rect;->bottom:I

    const/high16 v0, 0x40e00000    # 7.0f

    .line 95
    invoke-static {p0, v0}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v0

    .line 94
    invoke-static {p0, p1, v0}, Lcom/mimikko/mimikkoui/task/h;->a(Landroid/app/Activity;Landroid/graphics/Rect;I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    if-nez v0, :cond_1

    return v1

    :cond_1
    const/4 v2, 0x2

    .line 100
    invoke-virtual {p2, v2}, Lcom/mimikko/mimikkoui/task/ui/b;->nB(I)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p2

    const/4 v2, 0x5

    iget v3, p1, Landroid/graphics/Rect;->left:I

    iget p1, p1, Landroid/graphics/Rect;->top:I

    .line 101
    invoke-virtual {p2, v0, v2, v3, p1}, Lcom/mimikko/mimikkoui/task/ui/b;->a(Landroid/graphics/drawable/Drawable;III)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p1

    sget p2, Lcom/mimikko/mimikkoui/information_feature/c$o;->guide_tip_news_02:I

    const/16 v0, 0x90

    const/high16 v2, 0x41a00000    # 20.0f

    .line 103
    invoke-static {p0, v2}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v2

    .line 102
    invoke-virtual {p1, p2, v0, v1, v2}, Lcom/mimikko/mimikkoui/task/ui/b;->s(IIII)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p1

    new-instance p2, Ldef/-$$Lambda$aya$fX3q3PSovTrUpjEZNne5vTDp8vc;

    invoke-direct {p2, p0}, Ldef/-$$Lambda$aya$fX3q3PSovTrUpjEZNne5vTDp8vc;-><init>(Landroid/app/Activity;)V

    .line 104
    invoke-virtual {p1, p0, p2}, Lcom/mimikko/mimikkoui/task/ui/b;->a(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/d;)V

    const/4 p0, 0x1

    return p0
.end method

.method private static ahP()Lcom/mimikko/mimikkoui/task/b;
    .locals 1

    .line 57
    invoke-static {}, Lcom/mimikko/mimikkoui/task/b;->asG()Lcom/mimikko/mimikkoui/task/b;

    move-result-object v0

    return-object v0
.end method

.method public static ahQ()Z
    .locals 4

    .line 78
    invoke-static {}, Ldef/aya;->ahP()Lcom/mimikko/mimikkoui/task/b;

    move-result-object v0

    sget-object v1, Ldef/aya;->bXR:Lcom/mimikko/mimikkoui/task/TaskType;

    const/4 v2, 0x2

    invoke-virtual {v0, v1, v2}, Lcom/mimikko/mimikkoui/task/b;->a(Lcom/mimikko/mimikkoui/task/TaskType;I)Z

    move-result v0

    const-string v1, "NewsTaskNewVersionUtils"

    .line 79
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v3, "   shouldShowTask"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    return v0
.end method

.method public static b(Landroid/app/Activity;Landroid/support/v4/app/Fragment;)V
    .locals 5
    .param p0    # Landroid/app/Activity;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p1    # Landroid/support/v4/app/Fragment;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 149
    invoke-static {}, Ldef/aya;->ahP()Lcom/mimikko/mimikkoui/task/b;

    move-result-object v0

    sget-object v1, Ldef/aya;->bXR:Lcom/mimikko/mimikkoui/task/TaskType;

    const/4 v2, 0x4

    invoke-virtual {v0, v1, v2}, Lcom/mimikko/mimikkoui/task/b;->a(Lcom/mimikko/mimikkoui/task/TaskType;I)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 152
    :cond_0
    invoke-static {}, Ldef/aya;->ahP()Lcom/mimikko/mimikkoui/task/b;

    move-result-object v0

    sget-object v1, Ldef/aya;->bXR:Lcom/mimikko/mimikkoui/task/TaskType;

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/task/b;->c(Lcom/mimikko/mimikkoui/task/TaskType;)Lcom/mimikko/mimikkoui/task/TaskEvent;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 153
    invoke-virtual {p1}, Landroid/support/v4/app/Fragment;->getView()Landroid/view/View;

    move-result-object v1

    instance-of v1, v1, Landroid/view/ViewGroup;

    if-nez v1, :cond_1

    goto :goto_0

    .line 156
    :cond_1
    invoke-virtual {p1}, Landroid/support/v4/app/Fragment;->getView()Landroid/view/View;

    move-result-object p1

    sget v1, Lcom/mimikko/mimikkoui/information_feature/c$i;->news_common_type_tab_layout:I

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    .line 157
    new-instance v1, Landroid/graphics/Rect;

    invoke-direct {v1}, Landroid/graphics/Rect;-><init>()V

    .line 158
    invoke-virtual {p1, v1}, Landroid/view/View;->getGlobalVisibleRect(Landroid/graphics/Rect;)Z

    const/high16 p1, 0x40c00000    # 6.0f

    .line 160
    invoke-static {p0, p1}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result p1

    const/high16 v3, 0x40800000    # 4.0f

    invoke-static {p0, v3}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v4

    invoke-virtual {v1, p1, v4}, Landroid/graphics/Rect;->inset(II)V

    .line 162
    invoke-static {p0, v3}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result p1

    .line 161
    invoke-static {p0, v1, p1}, Lcom/mimikko/mimikkoui/task/h;->a(Landroid/app/Activity;Landroid/graphics/Rect;I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    if-nez p1, :cond_2

    return-void

    .line 167
    :cond_2
    new-instance v3, Lcom/mimikko/mimikkoui/task/ui/b;

    invoke-direct {v3, p0, v0}, Lcom/mimikko/mimikkoui/task/ui/b;-><init>(Landroid/content/Context;Lcom/mimikko/mimikkoui/task/TaskEvent;)V

    .line 168
    invoke-virtual {v3, v2}, Lcom/mimikko/mimikkoui/task/ui/b;->nB(I)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object v0

    const/4 v2, 0x5

    iget v3, v1, Landroid/graphics/Rect;->left:I

    iget v1, v1, Landroid/graphics/Rect;->top:I

    .line 169
    invoke-virtual {v0, p1, v2, v3, v1}, Lcom/mimikko/mimikkoui/task/ui/b;->a(Landroid/graphics/drawable/Drawable;III)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p1

    sget v0, Lcom/mimikko/mimikkoui/information_feature/c$o;->guide_tip_news_04:I

    const/16 v1, 0x90

    const/4 v2, 0x0

    const/high16 v3, 0x41a00000    # 20.0f

    .line 171
    invoke-static {p0, v3}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v3

    .line 170
    invoke-virtual {p1, v0, v1, v2, v3}, Lcom/mimikko/mimikkoui/task/ui/b;->s(IIII)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p1

    .line 172
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/task/ui/b;->asW()Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p1

    new-instance v0, Ldef/-$$Lambda$aya$rDVudrKHopEi8mW2R0vdhRDeZXM;

    invoke-direct {v0, p0}, Ldef/-$$Lambda$aya$rDVudrKHopEi8mW2R0vdhRDeZXM;-><init>(Landroid/app/Activity;)V

    .line 173
    invoke-virtual {p1, p0, v0}, Lcom/mimikko/mimikkoui/task/ui/b;->a(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/d;)V

    return-void

    :cond_3
    :goto_0
    return-void
.end method

.method private static synthetic b(Landroid/app/Activity;Landroid/view/ViewGroup;)V
    .locals 3

    .line 110
    invoke-static {}, Lcom/mimikko/mimikkoui/task/b;->asG()Lcom/mimikko/mimikkoui/task/b;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/mimikko/mimikkoui/task/b;->fK(Landroid/content/Context;)Lcom/mimikko/mimikkoui/task/c;

    move-result-object v0

    .line 111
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

    .line 112
    sget v1, Ldef/aya;->bYb:I

    add-int/lit8 v1, v1, 0x1

    sput v1, Ldef/aya;->bYb:I

    .line 113
    sget v1, Ldef/aya;->bYb:I

    const/4 v2, 0x6

    if-le v1, v2, :cond_0

    return-void

    .line 116
    :cond_0
    check-cast v0, Lcom/mimikko/mimikkoui/task/ui/b;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/task/ui/b;->eD(Z)V

    .line 117
    invoke-static {p0, p1, v0}, Ldef/aya;->a(Landroid/app/Activity;Landroid/view/ViewGroup;Lcom/mimikko/mimikkoui/task/ui/b;)Z

    :cond_1
    return-void
.end method

.method private static synthetic c(Landroid/app/Activity;Landroid/support/v4/app/Fragment;)V
    .locals 0

    .line 71
    invoke-static {p0, p1}, Ldef/aya;->a(Landroid/app/Activity;Landroid/support/v4/app/Fragment;)V

    return-void
.end method

.method private static f(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;)V
    .locals 4
    .param p0    # Landroid/app/Activity;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p1    # Lcom/mimikko/mimikkoui/task/ui/b;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 123
    sget-object v0, Ldef/aya;->cjk:Ldef/aya$a;

    invoke-interface {v0}, Ldef/aya$a;->ahF()V

    .line 124
    sget v0, Lcom/mimikko/mimikkoui/information_feature/c$i;->news_bottom_navigation:I

    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 125
    sget v1, Lcom/mimikko/mimikkoui/information_feature/c$i;->navigation_discovery:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 129
    :cond_0
    new-instance v1, Landroid/graphics/Rect;

    invoke-direct {v1}, Landroid/graphics/Rect;-><init>()V

    .line 130
    invoke-virtual {v0, v1}, Landroid/view/View;->getGlobalVisibleRect(Landroid/graphics/Rect;)Z

    .line 131
    invoke-static {p0, v1}, Lcom/mimikko/mimikkoui/task/h;->a(Landroid/app/Activity;Landroid/graphics/Rect;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    if-nez v0, :cond_1

    .line 133
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/task/ui/b;->close()V

    return-void

    :cond_1
    const/4 v2, 0x3

    .line 137
    invoke-virtual {p1, v2}, Lcom/mimikko/mimikkoui/task/ui/b;->nB(I)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p1

    const/16 v2, 0x9

    iget v3, v1, Landroid/graphics/Rect;->left:I

    .line 139
    invoke-static {p0}, Lcom/mimikko/mimikkoui/task/h;->Z(Landroid/app/Activity;)I

    move-result p0

    iget v1, v1, Landroid/graphics/Rect;->bottom:I

    sub-int/2addr p0, v1

    .line 138
    invoke-virtual {p1, v0, v2, v3, p0}, Lcom/mimikko/mimikkoui/task/ui/b;->a(Landroid/graphics/drawable/Drawable;III)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p0

    sget p1, Lcom/mimikko/mimikkoui/information_feature/c$h;->guide_task_arrow_to_bottom:I

    const/16 v0, 0x4040

    const/4 v1, 0x0

    .line 140
    invoke-virtual {p0, p1, v0, v1, v1}, Lcom/mimikko/mimikkoui/task/ui/b;->r(IIII)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p0

    sget p1, Lcom/mimikko/mimikkoui/information_feature/c$o;->guide_tip_news_03:I

    .line 142
    invoke-virtual {p0, p1, v0, v1, v1}, Lcom/mimikko/mimikkoui/task/ui/b;->s(IIII)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p0

    const/4 p1, 0x0

    .line 145
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/task/ui/b;->a(Lcom/mimikko/mimikkoui/task/ui/d;)V

    return-void
.end method

.method private static j(Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 1
    .param p0    # Landroid/view/ViewGroup;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 45
    :try_start_0
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    if-lez v0, :cond_0

    const/4 v0, 0x1

    .line 46
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object p0

    check-cast p0, Landroid/view/ViewGroup;

    const/4 v0, 0x0

    .line 47
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object p0

    check-cast p0, Landroid/view/ViewGroup;

    .line 48
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p0

    const-string v0, "NewsTaskNewVersionUtils"

    .line 51
    invoke-virtual {p0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Ldef/bgl;->e(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method private static synthetic l(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;I)V
    .locals 0

    .line 173
    sget-object p1, Ldef/aya;->bXR:Lcom/mimikko/mimikkoui/task/TaskType;

    invoke-static {p0, p1}, Lcom/mimikko/mimikkoui/task/h;->a(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/TaskType;)Z

    return-void
.end method

.method public static synthetic lambda$Po-bSw8AFHQBlWn0hn9EaeFzwGw(Landroid/app/Activity;Landroid/support/v4/app/Fragment;)V
    .locals 0

    invoke-static {p0, p1}, Ldef/aya;->c(Landroid/app/Activity;Landroid/support/v4/app/Fragment;)V

    return-void
.end method

.method public static synthetic lambda$fG9cAQLENS05_4_7OBr8O5mYeIo(Landroid/app/Activity;Landroid/view/ViewGroup;)V
    .locals 0

    invoke-static {p0, p1}, Ldef/aya;->b(Landroid/app/Activity;Landroid/view/ViewGroup;)V

    return-void
.end method

.method public static synthetic lambda$fX3q3PSovTrUpjEZNne5vTDp8vc(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;I)V
    .locals 0

    invoke-static {p0, p1, p2}, Ldef/aya;->m(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;I)V

    return-void
.end method

.method public static synthetic lambda$rDVudrKHopEi8mW2R0vdhRDeZXM(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;I)V
    .locals 0

    invoke-static {p0, p1, p2}, Ldef/aya;->l(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;I)V

    return-void
.end method

.method private static synthetic m(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;I)V
    .locals 0

    .line 104
    invoke-static {p0, p1}, Ldef/aya;->f(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;)V

    return-void
.end method
