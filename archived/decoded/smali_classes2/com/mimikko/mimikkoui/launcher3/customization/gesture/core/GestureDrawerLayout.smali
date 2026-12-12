.class public Lcom/mimikko/mimikkoui/launcher3/customization/gesture/core/GestureDrawerLayout;
.super Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;
.source "GestureDrawerLayout.java"


# instance fields
.field private coh:Ldef/aym;

.field private coi:Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$c;

.field private coj:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/core/a;

.field private cok:I

.field private col:Ldef/ayp;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 35
    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;-><init>(Landroid/content/Context;)V

    .line 193
    new-instance p1, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/core/GestureDrawerLayout$1;

    invoke-direct {p1, p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/core/GestureDrawerLayout$1;-><init>(Lcom/mimikko/mimikkoui/launcher3/customization/gesture/core/GestureDrawerLayout;)V

    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/core/GestureDrawerLayout;->col:Ldef/ayp;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Landroid/util/AttributeSet;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 39
    invoke-direct {p0, p1, p2}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 193
    new-instance p1, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/core/GestureDrawerLayout$1;

    invoke-direct {p1, p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/core/GestureDrawerLayout$1;-><init>(Lcom/mimikko/mimikkoui/launcher3/customization/gesture/core/GestureDrawerLayout;)V

    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/core/GestureDrawerLayout;->col:Ldef/ayp;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Landroid/util/AttributeSet;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 43
    invoke-direct {p0, p1, p2, p3}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 193
    new-instance p1, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/core/GestureDrawerLayout$1;

    invoke-direct {p1, p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/core/GestureDrawerLayout$1;-><init>(Lcom/mimikko/mimikkoui/launcher3/customization/gesture/core/GestureDrawerLayout;)V

    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/core/GestureDrawerLayout;->col:Ldef/ayp;

    return-void
.end method

.method static synthetic a(Lcom/mimikko/mimikkoui/launcher3/customization/gesture/core/GestureDrawerLayout;)V
    .locals 0

    .line 27
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/core/GestureDrawerLayout;->akm()V

    return-void
.end method

.method private akl()V
    .locals 0

    .line 65
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/core/GestureDrawerLayout;->requestLayout()V

    .line 66
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/core/GestureDrawerLayout;->invalidate()V

    return-void
.end method

.method private akm()V
    .locals 5

    .line 141
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/core/GestureDrawerLayout;->coh:Ldef/aym;

    invoke-interface {v0}, Ldef/aym;->akh()Z

    move-result v0

    const/4 v1, 0x2

    if-eqz v0, :cond_1

    .line 143
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/core/GestureDrawerLayout;->coh:Ldef/aym;

    invoke-interface {v0}, Ldef/aym;->aki()Ldef/ayn;

    move-result-object v0

    .line 144
    invoke-interface {v0}, Ldef/ayn;->akk()Ljava/util/ArrayList;

    move-result-object v2

    const/4 v3, 0x3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 146
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/core/GestureDrawerLayout;->coh:Ldef/aym;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/core/GestureDrawerLayout;->coh:Ldef/aym;

    invoke-interface {v1, v3}, Ldef/aym;->lr(I)Ldef/ayn;

    move-result-object v1

    invoke-interface {v1}, Ldef/ayn;->akp()Landroid/view/View;

    move-result-object v1

    invoke-interface {v0, v1, v3}, Ldef/aym;->r(Landroid/view/View;I)V

    goto :goto_0

    .line 147
    :cond_0
    invoke-interface {v0}, Ldef/ayn;->akk()Ljava/util/ArrayList;

    move-result-object v0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 149
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/core/GestureDrawerLayout;->coh:Ldef/aym;

    iget-object v2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/core/GestureDrawerLayout;->coh:Ldef/aym;

    invoke-interface {v2, v1}, Ldef/aym;->lr(I)Ldef/ayn;

    move-result-object v2

    invoke-interface {v2}, Ldef/ayn;->akp()Landroid/view/View;

    move-result-object v2

    invoke-interface {v0, v2, v1}, Ldef/aym;->r(Landroid/view/View;I)V

    goto :goto_0

    .line 151
    :cond_1
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/core/GestureDrawerLayout;->coh:Ldef/aym;

    invoke-interface {v0, v1}, Ldef/aym;->lr(I)Ldef/ayn;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 153
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/core/GestureDrawerLayout;->coh:Ldef/aym;

    iget-object v2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/core/GestureDrawerLayout;->coh:Ldef/aym;

    invoke-interface {v2, v1}, Ldef/aym;->lr(I)Ldef/ayn;

    move-result-object v2

    invoke-interface {v2}, Ldef/ayn;->akp()Landroid/view/View;

    move-result-object v2

    invoke-interface {v0, v2, v1}, Ldef/aym;->q(Landroid/view/View;I)V

    :cond_2
    :goto_0
    return-void
.end method

.method private akn()V
    .locals 5

    .line 161
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/core/GestureDrawerLayout;->coh:Ldef/aym;

    invoke-interface {v0}, Ldef/aym;->akh()Z

    move-result v0

    const/4 v1, 0x3

    if-eqz v0, :cond_1

    .line 163
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/core/GestureDrawerLayout;->coh:Ldef/aym;

    invoke-interface {v0}, Ldef/aym;->aki()Ldef/ayn;

    move-result-object v0

    .line 164
    invoke-interface {v0}, Ldef/ayn;->akk()Ljava/util/ArrayList;

    move-result-object v2

    const/4 v3, 0x2

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 166
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/core/GestureDrawerLayout;->coh:Ldef/aym;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/core/GestureDrawerLayout;->coh:Ldef/aym;

    invoke-interface {v1, v3}, Ldef/aym;->lr(I)Ldef/ayn;

    move-result-object v1

    invoke-interface {v1}, Ldef/ayn;->akp()Landroid/view/View;

    move-result-object v1

    invoke-interface {v0, v1, v3}, Ldef/aym;->r(Landroid/view/View;I)V

    goto :goto_0

    .line 167
    :cond_0
    invoke-interface {v0}, Ldef/ayn;->akk()Ljava/util/ArrayList;

    move-result-object v0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 169
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/core/GestureDrawerLayout;->coh:Ldef/aym;

    iget-object v2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/core/GestureDrawerLayout;->coh:Ldef/aym;

    invoke-interface {v2, v1}, Ldef/aym;->lr(I)Ldef/ayn;

    move-result-object v2

    invoke-interface {v2}, Ldef/ayn;->akp()Landroid/view/View;

    move-result-object v2

    invoke-interface {v0, v2, v1}, Ldef/aym;->r(Landroid/view/View;I)V

    goto :goto_0

    .line 171
    :cond_1
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/core/GestureDrawerLayout;->coh:Ldef/aym;

    invoke-interface {v0, v1}, Ldef/aym;->lr(I)Ldef/ayn;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 173
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/core/GestureDrawerLayout;->coh:Ldef/aym;

    iget-object v2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/core/GestureDrawerLayout;->coh:Ldef/aym;

    invoke-interface {v2, v1}, Ldef/aym;->lr(I)Ldef/ayn;

    move-result-object v2

    invoke-interface {v2}, Ldef/ayn;->akp()Landroid/view/View;

    move-result-object v2

    invoke-interface {v0, v2, v1}, Ldef/aym;->q(Landroid/view/View;I)V

    :cond_2
    :goto_0
    return-void
.end method

.method private ako()Z
    .locals 4

    .line 182
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/core/GestureDrawerLayout;->coh:Ldef/aym;

    invoke-interface {v0}, Ldef/aym;->aki()Ldef/ayn;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 186
    :cond_0
    invoke-interface {v0}, Ldef/ayn;->akk()Ljava/util/ArrayList;

    move-result-object v2

    const/4 v3, 0x2

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2

    .line 187
    invoke-interface {v0}, Ldef/ayn;->akk()Ljava/util/ArrayList;

    move-result-object v0

    const/4 v2, 0x3

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    return v1

    :cond_2
    :goto_0
    const/4 v0, 0x1

    return v0
.end method

.method static synthetic b(Lcom/mimikko/mimikkoui/launcher3/customization/gesture/core/GestureDrawerLayout;)V
    .locals 0

    .line 27
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/core/GestureDrawerLayout;->akn()V

    return-void
.end method

.method static synthetic c(Lcom/mimikko/mimikkoui/launcher3/customization/gesture/core/GestureDrawerLayout;)Ldef/aym;
    .locals 0

    .line 27
    iget-object p0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/core/GestureDrawerLayout;->coh:Ldef/aym;

    return-object p0
.end method


# virtual methods
.method public a(Ldef/aym;Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$c;Lcom/mimikko/mimikkoui/launcher3/customization/a;)V
    .locals 1

    .line 47
    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/core/GestureDrawerLayout;->coh:Ldef/aym;

    .line 48
    iput-object p2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/core/GestureDrawerLayout;->coi:Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$c;

    const p1, 0x3fa66666    # 1.3f

    .line 49
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/core/GestureDrawerLayout;->setTension(F)V

    .line 50
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/core/GestureDrawerLayout;->getContext()Landroid/content/Context;

    move-result-object p1

    const/high16 v0, 0x41c80000    # 25.0f

    invoke-static {p1, v0}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/core/GestureDrawerLayout;->setOverScrollDistance(I)V

    .line 51
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/core/GestureDrawerLayout;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget v0, Lcom/android/launcher3/ba$g;->drawer_margin:I

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p1

    iput p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/core/GestureDrawerLayout;->cok:I

    .line 53
    invoke-virtual {p0, p2}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/core/GestureDrawerLayout;->a(Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$c;)V

    const/16 p1, 0x700

    .line 55
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/core/GestureDrawerLayout;->setSystemUiVisibility(I)V

    .line 59
    new-instance p1, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/core/a;

    invoke-direct {p1, p3}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/core/a;-><init>(Lcom/mimikko/mimikkoui/launcher3/customization/a;)V

    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/core/GestureDrawerLayout;->coj:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/core/a;

    .line 60
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/core/GestureDrawerLayout;->coj:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/core/a;

    iget-object p2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/core/GestureDrawerLayout;->col:Ldef/ayp;

    invoke-virtual {p1, p2}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/core/a;->a(Ldef/ayp;)V

    .line 61
    invoke-interface {p3}, Lcom/mimikko/mimikkoui/launcher3/customization/a;->jq()Lcom/android/launcher3/dragndrop/DragLayer;

    move-result-object p1

    iget-object p2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/core/GestureDrawerLayout;->coj:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/core/a;

    invoke-virtual {p1, p2}, Lcom/android/launcher3/dragndrop/DragLayer;->setQuickMenuTransitionController(Lcom/mimikko/mimikkoui/launcher3/customization/gesture/core/a;)V

    return-void
.end method

.method public onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 2

    .line 91
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/core/GestureDrawerLayout;->coh:Ldef/aym;

    invoke-interface {v0}, Ldef/aym;->akj()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    .line 95
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/core/GestureDrawerLayout;->coh:Ldef/aym;

    invoke-interface {v0}, Ldef/aym;->aki()Ldef/ayn;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 96
    invoke-interface {v0, p1}, Ldef/ayn;->z(Landroid/view/MotionEvent;)Z

    move-result v0

    if-eqz v0, :cond_1

    return v1

    .line 100
    :cond_1
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/core/GestureDrawerLayout;->ako()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 101
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/core/GestureDrawerLayout;->coj:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/core/a;

    invoke-virtual {v0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/core/a;->e(Landroid/view/MotionEvent;)Z

    const/4 p1, 0x1

    return p1

    .line 107
    :cond_2
    :try_start_0
    invoke-super {p0, p1}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->onInterceptTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return p1

    :catch_0
    move-exception p1

    .line 109
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    return v1
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 3

    .line 118
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/core/GestureDrawerLayout;->ako()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 119
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/core/GestureDrawerLayout;->coh:Ldef/aym;

    invoke-interface {v0}, Ldef/aym;->aki()Ldef/ayn;

    move-result-object v0

    .line 120
    invoke-interface {v0}, Ldef/ayn;->akq()Z

    move-result v1

    if-nez v1, :cond_0

    .line 122
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/core/GestureDrawerLayout;->coj:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/core/a;

    invoke-virtual {v1, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/core/a;->d(Landroid/view/MotionEvent;)Z

    .line 125
    :cond_0
    invoke-interface {v0}, Ldef/ayn;->akp()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/view/View;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    const/4 p1, 0x1

    return p1

    .line 129
    :cond_1
    :try_start_0
    invoke-super {p0, p1}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return p1

    :catch_0
    move-exception p1

    const-string v0, "GestureDrawerLayout"

    .line 131
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onTouchEvent e="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Ldef/bjm;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x0

    return p1
.end method

.method public s(Landroid/view/View;I)V
    .locals 2

    .line 76
    new-instance v0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$LayoutParams;

    const/4 v1, -0x1

    invoke-direct {v0, v1, v1}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$LayoutParams;-><init>(II)V

    .line 78
    invoke-static {p2}, Ldef/ayj;->ls(I)I

    move-result p2

    iput p2, v0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$LayoutParams;->gravity:I

    .line 79
    iget p2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/core/GestureDrawerLayout;->cok:I

    invoke-virtual {v0, p2}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$LayoutParams;->setMarginEnd(I)V

    .line 81
    invoke-virtual {p0, p1, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/core/GestureDrawerLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 82
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/core/GestureDrawerLayout;->akl()V

    return-void
.end method
