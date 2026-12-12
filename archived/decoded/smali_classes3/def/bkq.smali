.class public Ldef/bkq;
.super Ljava/lang/Object;
.source "ScheduleTaskUtils.java"


# static fields
.field private static final bXR:Lcom/mimikko/mimikkoui/task/TaskType;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 31
    sget-object v0, Lcom/mimikko/mimikkoui/task/TaskType;->SCHEDULE:Lcom/mimikko/mimikkoui/task/TaskType;

    sput-object v0, Ldef/bkq;->bXR:Lcom/mimikko/mimikkoui/task/TaskType;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static a(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/TaskEvent;)V
    .locals 5
    .param p0    # Landroid/app/Activity;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 138
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    .line 139
    sget v1, Lcom/mimikko/schedule/c$i;->schedule_content_panel:I

    invoke-virtual {p0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    .line 140
    invoke-virtual {v1, v0}, Landroid/view/View;->getGlobalVisibleRect(Landroid/graphics/Rect;)Z

    .line 141
    iget v1, v0, Landroid/graphics/Rect;->top:I

    iput v1, v0, Landroid/graphics/Rect;->bottom:I

    const/4 v1, 0x0

    .line 142
    iput v1, v0, Landroid/graphics/Rect;->left:I

    .line 143
    iput v1, v0, Landroid/graphics/Rect;->top:I

    .line 144
    invoke-static {p0, v0, v1}, Lcom/mimikko/mimikkoui/task/h;->a(Landroid/app/Activity;Landroid/graphics/Rect;I)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    if-nez v2, :cond_0

    return-void

    .line 148
    :cond_0
    new-instance v3, Lcom/mimikko/mimikkoui/task/ui/b;

    invoke-direct {v3, p0, p1}, Lcom/mimikko/mimikkoui/task/ui/b;-><init>(Landroid/content/Context;Lcom/mimikko/mimikkoui/task/TaskEvent;)V

    const/4 p1, 0x1

    .line 149
    invoke-virtual {v3, p1}, Lcom/mimikko/mimikkoui/task/ui/b;->nB(I)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p1

    .line 150
    invoke-virtual {p1, v1}, Lcom/mimikko/mimikkoui/task/ui/b;->eB(Z)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p1

    const/4 v3, 0x5

    iget v4, v0, Landroid/graphics/Rect;->left:I

    iget v0, v0, Landroid/graphics/Rect;->top:I

    .line 151
    invoke-virtual {p1, v2, v3, v4, v0}, Lcom/mimikko/mimikkoui/task/ui/b;->a(Landroid/graphics/drawable/Drawable;III)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p1

    sget v0, Lcom/mimikko/schedule/c$m;->guide_tip_guide_schedule_birthday:I

    const/16 v2, 0x90

    .line 152
    invoke-virtual {p1, v0, v2, v1, v1}, Lcom/mimikko/mimikkoui/task/ui/b;->s(IIII)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p1

    .line 154
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/task/ui/b;->asW()Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p1

    new-instance v0, Ldef/-$$Lambda$bkq$YqoIvNZDwlQ-JUl-HJHuoyqHUL0;

    invoke-direct {v0, p0}, Ldef/-$$Lambda$bkq$YqoIvNZDwlQ-JUl-HJHuoyqHUL0;-><init>(Landroid/app/Activity;)V

    .line 155
    invoke-virtual {p1, p0, v0}, Lcom/mimikko/mimikkoui/task/ui/b;->a(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/d;)V

    return-void
.end method

.method private static synthetic a(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/a;I)V
    .locals 0

    .line 67
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/task/ui/a;->close()V

    .line 68
    invoke-static {p0, p2}, Ldef/bkq;->g(Landroid/app/Activity;I)Z

    return-void
.end method

.method public static ak(Landroid/app/Activity;)Z
    .locals 6
    .param p0    # Landroid/app/Activity;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 34
    invoke-static {}, Lcom/mimikko/mimikkoui/task/b;->asG()Lcom/mimikko/mimikkoui/task/b;

    move-result-object v0

    sget-object v1, Ldef/bkq;->bXR:Lcom/mimikko/mimikkoui/task/TaskType;

    const/4 v2, 0x2

    invoke-virtual {v0, v1, v2}, Lcom/mimikko/mimikkoui/task/b;->a(Lcom/mimikko/mimikkoui/task/TaskType;I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 36
    invoke-static {}, Lcom/mimikko/mimikkoui/task/b;->asG()Lcom/mimikko/mimikkoui/task/b;

    move-result-object v1

    sget-object v3, Ldef/bkq;->bXR:Lcom/mimikko/mimikkoui/task/TaskType;

    invoke-virtual {v1, v3}, Lcom/mimikko/mimikkoui/task/b;->c(Lcom/mimikko/mimikkoui/task/TaskType;)Lcom/mimikko/mimikkoui/task/TaskEvent;

    move-result-object v1

    .line 37
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    sget v4, Lcom/mimikko/schedule/c$h;->guide_task_image_favorite:I

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v3

    .line 38
    invoke-static {p0}, Ldef/bhk;->go(Landroid/content/Context;)I

    move-result v4

    invoke-virtual {v3}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v5

    sub-int/2addr v4, v5

    .line 39
    new-instance v5, Lcom/mimikko/mimikkoui/task/ui/b;

    invoke-direct {v5, p0, v1}, Lcom/mimikko/mimikkoui/task/ui/b;-><init>(Landroid/content/Context;Lcom/mimikko/mimikkoui/task/TaskEvent;)V

    .line 40
    invoke-virtual {v5, v2}, Lcom/mimikko/mimikkoui/task/ui/b;->nB(I)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object v1

    const/16 v2, 0x14

    const/4 v5, 0x0

    .line 41
    invoke-virtual {v1, v3, v2, v5, v4}, Lcom/mimikko/mimikkoui/task/ui/b;->a(Landroid/graphics/drawable/Drawable;III)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object v1

    sget v2, Lcom/mimikko/schedule/c$m;->guide_tip_schedule_02:I

    const/16 v3, 0x90

    const/high16 v4, 0x41a00000    # 20.0f

    .line 44
    invoke-static {p0, v4}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v4

    .line 43
    invoke-virtual {v1, v2, v3, v5, v4}, Lcom/mimikko/mimikkoui/task/ui/b;->s(IIII)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object v1

    .line 45
    invoke-virtual {v1}, Lcom/mimikko/mimikkoui/task/ui/b;->asW()Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object v1

    new-instance v2, Ldef/-$$Lambda$bkq$NKlmiIu1uxdrOVrnhsyuY7ZWyMw;

    invoke-direct {v2, p0}, Ldef/-$$Lambda$bkq$NKlmiIu1uxdrOVrnhsyuY7ZWyMw;-><init>(Landroid/app/Activity;)V

    .line 46
    invoke-virtual {v1, p0, v2}, Lcom/mimikko/mimikkoui/task/ui/b;->a(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/d;)V

    :cond_0
    return v0
.end method

.method public static al(Landroid/app/Activity;)Z
    .locals 4
    .param p0    # Landroid/app/Activity;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 126
    invoke-static {}, Lcom/mimikko/mimikkoui/task/b;->asG()Lcom/mimikko/mimikkoui/task/b;

    move-result-object v0

    sget-object v1, Lcom/mimikko/mimikkoui/task/TaskType;->GUIDE_SCHEDULE_BIRTHDAY:Lcom/mimikko/mimikkoui/task/TaskType;

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Lcom/mimikko/mimikkoui/task/b;->a(Lcom/mimikko/mimikkoui/task/TaskType;I)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 128
    invoke-static {}, Lcom/mimikko/mimikkoui/task/b;->asG()Lcom/mimikko/mimikkoui/task/b;

    move-result-object v1

    sget-object v2, Lcom/mimikko/mimikkoui/task/TaskType;->GUIDE_SCHEDULE_BIRTHDAY:Lcom/mimikko/mimikkoui/task/TaskType;

    invoke-virtual {v1, v2}, Lcom/mimikko/mimikkoui/task/b;->c(Lcom/mimikko/mimikkoui/task/TaskType;)Lcom/mimikko/mimikkoui/task/TaskEvent;

    move-result-object v1

    if-nez v1, :cond_0

    const/4 p0, 0x0

    return p0

    .line 132
    :cond_0
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v2

    new-instance v3, Ldef/-$$Lambda$bkq$LAGA49WN-ERGek2XeNm8EteYB7s;

    invoke-direct {v3, p0, v1}, Ldef/-$$Lambda$bkq$LAGA49WN-ERGek2XeNm8EteYB7s;-><init>(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/TaskEvent;)V

    invoke-virtual {v2, v3}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    :cond_1
    return v0
.end method

.method private static synthetic b(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/TaskEvent;)V
    .locals 0

    .line 132
    invoke-static {p0, p1}, Ldef/bkq;->a(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/TaskEvent;)V

    return-void
.end method

.method public static b(Landroid/app/Activity;Landroid/view/View;)Z
    .locals 6
    .param p0    # Landroid/app/Activity;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p1    # Landroid/view/View;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 98
    invoke-static {}, Lcom/mimikko/mimikkoui/task/b;->asG()Lcom/mimikko/mimikkoui/task/b;

    move-result-object v0

    sget-object v1, Ldef/bkq;->bXR:Lcom/mimikko/mimikkoui/task/TaskType;

    const/4 v2, 0x7

    invoke-virtual {v0, v1, v2}, Lcom/mimikko/mimikkoui/task/b;->a(Lcom/mimikko/mimikkoui/task/TaskType;I)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 100
    invoke-static {}, Lcom/mimikko/mimikkoui/task/b;->asG()Lcom/mimikko/mimikkoui/task/b;

    move-result-object v1

    sget-object v3, Ldef/bkq;->bXR:Lcom/mimikko/mimikkoui/task/TaskType;

    invoke-virtual {v1, v3}, Lcom/mimikko/mimikkoui/task/b;->c(Lcom/mimikko/mimikkoui/task/TaskType;)Lcom/mimikko/mimikkoui/task/TaskEvent;

    move-result-object v1

    const/4 v3, 0x0

    if-nez v1, :cond_0

    return v3

    .line 104
    :cond_0
    new-instance v4, Landroid/graphics/Rect;

    invoke-direct {v4}, Landroid/graphics/Rect;-><init>()V

    .line 105
    invoke-virtual {p1, v4}, Landroid/view/View;->getGlobalVisibleRect(Landroid/graphics/Rect;)Z

    .line 106
    invoke-static {p0, v4}, Lcom/mimikko/mimikkoui/task/h;->a(Landroid/app/Activity;Landroid/graphics/Rect;)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    if-nez p1, :cond_1

    return v3

    .line 110
    :cond_1
    new-instance v5, Lcom/mimikko/mimikkoui/task/ui/b;

    invoke-direct {v5, p0, v1}, Lcom/mimikko/mimikkoui/task/ui/b;-><init>(Landroid/content/Context;Lcom/mimikko/mimikkoui/task/TaskEvent;)V

    .line 111
    invoke-virtual {v5, v2}, Lcom/mimikko/mimikkoui/task/ui/b;->nB(I)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object v1

    const/4 v2, 0x5

    iget v5, v4, Landroid/graphics/Rect;->left:I

    iget v4, v4, Landroid/graphics/Rect;->top:I

    .line 112
    invoke-virtual {v1, p1, v2, v5, v4}, Lcom/mimikko/mimikkoui/task/ui/b;->a(Landroid/graphics/drawable/Drawable;III)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p1

    sget v1, Lcom/mimikko/schedule/c$m;->guide_tip_schedule_07:I

    const/16 v2, 0x14

    .line 114
    invoke-static {p0}, Ldef/bhm;->fn(Landroid/content/Context;)I

    move-result v4

    .line 113
    invoke-virtual {p1, v1, v2, v3, v4}, Lcom/mimikko/mimikkoui/task/ui/b;->s(IIII)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p1

    .line 115
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/task/ui/b;->asW()Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p1

    new-instance v1, Ldef/-$$Lambda$bkq$qXu6HUD5LBgtkVLTm9wr3rFNIb8;

    invoke-direct {v1, p0}, Ldef/-$$Lambda$bkq$qXu6HUD5LBgtkVLTm9wr3rFNIb8;-><init>(Landroid/app/Activity;)V

    .line 116
    invoke-virtual {p1, p0, v1}, Lcom/mimikko/mimikkoui/task/ui/b;->a(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/d;)V

    :cond_2
    return v0
.end method

.method public static f(Landroid/app/Activity;I)Z
    .locals 3
    .param p0    # Landroid/app/Activity;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p1    # I
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 54
    invoke-static {}, Lcom/mimikko/mimikkoui/task/b;->asG()Lcom/mimikko/mimikkoui/task/b;

    move-result-object v0

    sget-object v1, Ldef/bkq;->bXR:Lcom/mimikko/mimikkoui/task/TaskType;

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/task/b;->c(Lcom/mimikko/mimikkoui/task/TaskType;)Lcom/mimikko/mimikkoui/task/TaskEvent;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 58
    :cond_0
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 59
    sget v2, Lcom/mimikko/schedule/c$h;->task_schedule_step_001:I

    invoke-static {p0, v2}, Landroid/support/v4/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 60
    sget v2, Lcom/mimikko/schedule/c$h;->task_schedule_step_002:I

    invoke-static {p0, v2}, Landroid/support/v4/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 61
    sget v2, Lcom/mimikko/schedule/c$h;->task_schedule_step_003:I

    invoke-static {p0, v2}, Landroid/support/v4/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 62
    new-instance v2, Lcom/mimikko/mimikkoui/task/ui/a$a;

    invoke-direct {v2, p0, v0}, Lcom/mimikko/mimikkoui/task/ui/a$a;-><init>(Landroid/content/Context;Lcom/mimikko/mimikkoui/task/TaskEvent;)V

    .line 63
    invoke-virtual {v2, v1}, Lcom/mimikko/mimikkoui/task/ui/a$a;->bh(Ljava/util/List;)Lcom/mimikko/mimikkoui/task/ui/a$a;

    move-result-object v0

    .line 64
    invoke-virtual {v0, p1}, Lcom/mimikko/mimikkoui/task/ui/a$a;->nA(I)Lcom/mimikko/mimikkoui/task/ui/a$a;

    move-result-object p1

    .line 65
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/task/ui/a$a;->asV()Lcom/mimikko/mimikkoui/task/ui/a;

    move-result-object p1

    new-instance v0, Ldef/-$$Lambda$bkq$UVBuU0gHrdTnjf1D2tnO4ww3ZuA;

    invoke-direct {v0, p0}, Ldef/-$$Lambda$bkq$UVBuU0gHrdTnjf1D2tnO4ww3ZuA;-><init>(Landroid/app/Activity;)V

    .line 66
    invoke-virtual {p1, p0, v0}, Lcom/mimikko/mimikkoui/task/ui/a;->a(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/a$b;)V

    const/4 p0, 0x1

    return p0
.end method

.method public static g(Landroid/app/Activity;I)Z
    .locals 7
    .param p0    # Landroid/app/Activity;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p1    # I
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 75
    invoke-static {}, Lcom/mimikko/mimikkoui/task/b;->asG()Lcom/mimikko/mimikkoui/task/b;

    move-result-object v0

    sget-object v1, Ldef/bkq;->bXR:Lcom/mimikko/mimikkoui/task/TaskType;

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/task/b;->c(Lcom/mimikko/mimikkoui/task/TaskType;)Lcom/mimikko/mimikkoui/task/TaskEvent;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    const/4 v2, 0x2

    .line 79
    new-array v2, v2, [I

    .line 80
    sget v3, Lcom/mimikko/schedule/c$i;->fab_new_schedule_task:I

    invoke-virtual {p0, v3}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v3

    .line 81
    invoke-virtual {v3, v2}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 82
    invoke-static {v3}, Ldef/bhv;->cb(Landroid/view/View;)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    if-nez v4, :cond_1

    return v1

    .line 86
    :cond_1
    invoke-static {p0}, Lcom/mimikko/mimikkoui/task/h;->Z(Landroid/app/Activity;)I

    move-result v5

    invoke-virtual {v3}, Landroid/view/View;->getHeight()I

    move-result v3

    sub-int/2addr v5, v3

    const/4 v3, 0x1

    aget v6, v2, v3

    sub-int/2addr v5, v6

    .line 87
    new-instance v6, Lcom/mimikko/mimikkoui/task/ui/b;

    invoke-direct {v6, p0, v0}, Lcom/mimikko/mimikkoui/task/ui/b;-><init>(Landroid/content/Context;Lcom/mimikko/mimikkoui/task/TaskEvent;)V

    .line 88
    invoke-virtual {v6, p1}, Lcom/mimikko/mimikkoui/task/ui/b;->nB(I)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p1

    const/16 v0, 0x9

    aget v2, v2, v1

    .line 89
    invoke-virtual {p1, v4, v0, v2, v5}, Lcom/mimikko/mimikkoui/task/ui/b;->a(Landroid/graphics/drawable/Drawable;III)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p1

    sget v0, Lcom/mimikko/schedule/c$m;->guide_tip_schedule_06:I

    const/16 v2, 0x42

    const/high16 v4, 0x41a00000    # 20.0f

    .line 91
    invoke-static {p0, v4}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v4

    .line 90
    invoke-virtual {p1, v0, v2, v1, v4}, Lcom/mimikko/mimikkoui/task/ui/b;->s(IIII)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p1

    .line 92
    invoke-virtual {p1, p0}, Lcom/mimikko/mimikkoui/task/ui/b;->aa(Landroid/app/Activity;)V

    return v3
.end method

.method public static synthetic lambda$LAGA49WN-ERGek2XeNm8EteYB7s(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/TaskEvent;)V
    .locals 0

    invoke-static {p0, p1}, Ldef/bkq;->b(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/TaskEvent;)V

    return-void
.end method

.method public static synthetic lambda$NKlmiIu1uxdrOVrnhsyuY7ZWyMw(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;I)V
    .locals 0

    invoke-static {p0, p1, p2}, Ldef/bkq;->r(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;I)V

    return-void
.end method

.method public static synthetic lambda$UVBuU0gHrdTnjf1D2tnO4ww3ZuA(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/a;I)V
    .locals 0

    invoke-static {p0, p1, p2}, Ldef/bkq;->a(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/a;I)V

    return-void
.end method

.method public static synthetic lambda$YqoIvNZDwlQ-JUl-HJHuoyqHUL0(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;I)V
    .locals 0

    invoke-static {p0, p1, p2}, Ldef/bkq;->p(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;I)V

    return-void
.end method

.method public static synthetic lambda$qXu6HUD5LBgtkVLTm9wr3rFNIb8(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;I)V
    .locals 0

    invoke-static {p0, p1, p2}, Ldef/bkq;->q(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;I)V

    return-void
.end method

.method private static synthetic p(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;I)V
    .locals 0

    .line 156
    invoke-static {}, Lcom/mimikko/mimikkoui/task/b;->asG()Lcom/mimikko/mimikkoui/task/b;

    move-result-object p1

    sget-object p2, Lcom/mimikko/mimikkoui/task/TaskType;->GUIDE_SCHEDULE_BIRTHDAY:Lcom/mimikko/mimikkoui/task/TaskType;

    invoke-virtual {p1, p2, p0}, Lcom/mimikko/mimikkoui/task/b;->a(Lcom/mimikko/mimikkoui/task/TaskType;Landroid/content/Context;)Z

    return-void
.end method

.method private static synthetic q(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;I)V
    .locals 0

    .line 117
    sget-object p1, Ldef/bkq;->bXR:Lcom/mimikko/mimikkoui/task/TaskType;

    invoke-static {p0, p1}, Lcom/mimikko/mimikkoui/task/h;->a(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/TaskType;)Z

    return-void
.end method

.method private static synthetic r(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;I)V
    .locals 0

    .line 47
    invoke-static {p0, p2}, Ldef/bkq;->f(Landroid/app/Activity;I)Z

    return-void
.end method
