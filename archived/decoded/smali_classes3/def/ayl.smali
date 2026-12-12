.class public Ldef/ayl;
.super Ldef/ayk;
.source "LeftDrawerManager.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "LeftDrawerManager"

.field private static final cop:Z


# instance fields
.field private final coq:Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/ILeftDrawerService;

.field private cor:Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/d;

.field private cos:Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;

.field private mLastX:I

.field private mLastY:I

.field private mTouchSlop:I


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 30
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x15

    if-lt v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    sput-boolean v0, Ldef/ayl;->cop:Z

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;)V
    .locals 3
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 41
    invoke-direct {p0}, Ldef/ayk;-><init>()V

    .line 42
    sget-boolean v0, Ldef/ayl;->cop:Z

    if-eqz v0, :cond_0

    const-class v0, Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/ILeftDrawerService;

    invoke-static {v0}, Ldef/bhj;->ac(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/ILeftDrawerService;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    iput-object v0, p0, Ldef/ayl;->coq:Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/ILeftDrawerService;

    .line 43
    sget-boolean v0, Ldef/bgp;->cST:Z

    if-eqz v0, :cond_1

    const-string v0, "LeftDrawerManager"

    .line 44
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "LeftDrawerManager...="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Ldef/ayl;->coq:Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/ILeftDrawerService;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bjm;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 46
    :cond_1
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object p1

    .line 47
    invoke-virtual {p1}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result p1

    iput p1, p0, Ldef/ayl;->mTouchSlop:I

    return-void
.end method

.method public static ei(Landroid/content/Context;)Ldef/ayl;
    .locals 1
    .param p0    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 51
    new-instance v0, Ldef/ayl;

    invoke-direct {v0, p0}, Ldef/ayl;-><init>(Landroid/content/Context;)V

    return-object v0
.end method


# virtual methods
.method public aZ(F)V
    .locals 1

    .line 125
    iget-object v0, p0, Ldef/ayl;->cor:Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/d;

    if-eqz v0, :cond_0

    .line 126
    iget-object v0, p0, Ldef/ayl;->cor:Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/d;

    invoke-interface {v0, p1}, Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/d;->aZ(F)V

    :cond_0
    return-void
.end method

.method public agG()V
    .locals 1

    .line 132
    invoke-virtual {p0}, Ldef/ayl;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Ldef/ayl;->cor:Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/d;

    if-eqz v0, :cond_0

    .line 133
    iget-object v0, p0, Ldef/ayl;->cor:Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/d;

    invoke-interface {v0}, Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/d;->agG()V

    :cond_0
    return-void
.end method

.method public akp()Landroid/view/View;
    .locals 1

    .line 70
    iget-object v0, p0, Ldef/ayl;->cor:Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/d;

    if-eqz v0, :cond_0

    iget-object v0, p0, Ldef/ayl;->cor:Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/d;

    invoke-interface {v0}, Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/d;->getView()Landroid/view/View;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return-object v0
.end method

.method public akq()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public i(Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 3
    .param p1    # Landroid/view/ViewGroup;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 56
    iget-object v0, p0, Ldef/ayl;->coq:Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/ILeftDrawerService;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 59
    :cond_0
    check-cast p1, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;

    iput-object p1, p0, Ldef/ayl;->cos:Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;

    .line 60
    iget-object p1, p0, Ldef/ayl;->cor:Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/d;

    if-eqz p1, :cond_1

    .line 61
    iget-object p1, p0, Ldef/ayl;->cos:Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;

    iget-object v0, p0, Ldef/ayl;->cor:Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/d;

    invoke-interface {v0}, Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/d;->getView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->removeView(Landroid/view/View;)V

    .line 63
    :cond_1
    iget-object p1, p0, Ldef/ayl;->coq:Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/ILeftDrawerService;

    if-eqz p1, :cond_2

    iget-object p1, p0, Ldef/ayl;->coq:Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/ILeftDrawerService;

    iget-object v0, p0, Ldef/ayl;->cos:Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;

    .line 64
    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-object v2, p0, Ldef/ayl;->cos:Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;

    invoke-interface {p1, v0, v2}, Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/ILeftDrawerService;->a(Landroid/content/Context;Landroid/view/ViewGroup;)Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/d;

    move-result-object p1

    goto :goto_0

    :cond_2
    move-object p1, v1

    :goto_0
    iput-object p1, p0, Ldef/ayl;->cor:Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/d;

    .line 65
    iget-object p1, p0, Ldef/ayl;->cor:Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/d;

    if-eqz p1, :cond_3

    iget-object p1, p0, Ldef/ayl;->cor:Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/d;

    invoke-interface {p1}, Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/d;->getView()Landroid/view/View;

    move-result-object v1

    :cond_3
    return-object v1
.end method

.method public i(Landroid/graphics/Rect;)V
    .locals 2

    .line 172
    iget-object v0, p0, Ldef/ayl;->cor:Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/d;

    if-eqz v0, :cond_0

    iget-object v0, p0, Ldef/ayl;->cor:Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/d;

    invoke-interface {v0}, Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/d;->getView()Landroid/view/View;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-nez v0, :cond_1

    return-void

    .line 176
    :cond_1
    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup$MarginLayoutParams;

    .line 177
    iget v1, p1, Landroid/graphics/Rect;->top:I

    iput v1, v0, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    .line 178
    iget p1, p1, Landroid/graphics/Rect;->bottom:I

    iput p1, v0, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    return-void
.end method

.method public isShowing()Z
    .locals 3

    .line 104
    iget-object v0, p0, Ldef/ayl;->cog:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x0

    if-gtz v0, :cond_0

    return v1

    .line 108
    :cond_0
    iget-object v0, p0, Ldef/ayl;->cos:Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;

    iget-object v2, p0, Ldef/ayl;->cog:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-static {v1}, Ldef/ayj;->ls(I)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->isDrawerOpen(I)Z

    move-result v0

    return v0
.end method

.method public kR()Z
    .locals 1

    .line 163
    iget-object v0, p0, Ldef/ayl;->cor:Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/d;

    if-eqz v0, :cond_0

    .line 164
    iget-object v0, p0, Ldef/ayl;->cor:Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/d;

    invoke-interface {v0}, Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/d;->kR()Z

    move-result v0

    return v0

    .line 166
    :cond_0
    invoke-super {p0}, Ldef/ayk;->kR()Z

    move-result v0

    return v0
.end method

.method public ly(I)V
    .locals 2

    .line 139
    iget-object p1, p0, Ldef/ayl;->cog:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    if-gtz p1, :cond_0

    return-void

    .line 143
    :cond_0
    iget-object p1, p0, Ldef/ayl;->cos:Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;

    iget-object v0, p0, Ldef/ayl;->cog:Ljava/util/ArrayList;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-static {v0}, Ldef/ayj;->ls(I)I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->closeDrawer(I)V

    return-void
.end method

.method public n(IZ)V
    .locals 2

    .line 148
    iget-object p1, p0, Ldef/ayl;->cog:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    if-gtz p1, :cond_0

    return-void

    .line 151
    :cond_0
    iget-object p1, p0, Ldef/ayl;->cos:Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;

    iget-object v0, p0, Ldef/ayl;->cog:Ljava/util/ArrayList;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-static {v0}, Ldef/ayj;->ls(I)I

    move-result v0

    invoke-virtual {p1, v0, p2}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->closeDrawer(IZ)V

    return-void
.end method

.method public onHidden()V
    .locals 1

    .line 156
    iget-object v0, p0, Ldef/ayl;->cor:Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/d;

    if-eqz v0, :cond_0

    .line 157
    iget-object v0, p0, Ldef/ayl;->cor:Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/d;

    invoke-interface {v0}, Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/d;->onHide()V

    :cond_0
    return-void
.end method

.method public onResume()V
    .locals 1

    .line 113
    iget-object v0, p0, Ldef/ayl;->cor:Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/d;

    if-eqz v0, :cond_0

    .line 114
    iget-object v0, p0, Ldef/ayl;->cor:Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/d;

    invoke-interface {v0}, Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/d;->onResume()V

    :cond_0
    return-void
.end method

.method public show(I)V
    .locals 0

    .line 120
    invoke-super {p0, p1}, Ldef/ayk;->show(I)V

    return-void
.end method

.method public z(Landroid/view/MotionEvent;)Z
    .locals 2

    .line 80
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    if-eqz v0, :cond_1

    const/4 v1, 0x2

    if-eq v0, v1, :cond_0

    goto :goto_0

    .line 87
    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    float-to-int v0, v0

    int-to-float v0, v0

    .line 88
    iget v1, p0, Ldef/ayl;->mLastX:I

    int-to-float v1, v1

    sub-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    .line 89
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    .line 90
    iget v1, p0, Ldef/ayl;->mLastY:I

    int-to-float v1, v1

    sub-float/2addr p1, v1

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    .line 91
    iget v1, p0, Ldef/ayl;->mTouchSlop:I

    int-to-float v1, v1

    cmpl-float v1, p1, v1

    if-lez v1, :cond_2

    cmpl-float p1, p1, v0

    if-lez p1, :cond_2

    const/4 p1, 0x1

    return p1

    .line 82
    :cond_1
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    float-to-int v0, v0

    iput v0, p0, Ldef/ayl;->mLastX:I

    .line 83
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    float-to-int p1, p1

    iput p1, p0, Ldef/ayl;->mLastY:I

    :cond_2
    :goto_0
    const/4 p1, 0x0

    return p1
.end method
