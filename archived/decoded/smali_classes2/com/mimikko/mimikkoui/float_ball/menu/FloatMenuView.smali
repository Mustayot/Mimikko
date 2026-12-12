.class public Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView;
.super Landroid/widget/FrameLayout;
.source "FloatMenuView.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView$a;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "FloatWindowView"

.field public static final chy:Z


# instance fields
.field private bVP:Landroid/view/WindowManager$LayoutParams;

.field private cgk:Landroid/graphics/Point;

.field private chA:Landroid/widget/FrameLayout;

.field private chB:Lcom/mimikko/mimikkoui/float_ball/menu/a;

.field private chC:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/float_ball/menu/b;",
            ">;"
        }
    .end annotation
.end field

.field private chD:Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView$a;

.field private chE:Z

.field private chF:I

.field private chG:I

.field private chz:Landroid/widget/FrameLayout;

.field private mEnabled:Z

.field private mRecyclerView:Landroid/support/v7/widget/RecyclerView;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 44
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x15

    if-lt v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    sput-boolean v0, Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView;->chy:Z

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Landroid/util/AttributeSet;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 72
    invoke-direct {p0, p1, p2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 52
    new-instance p2, Ljava/util/ArrayList;

    const/4 v0, 0x4

    invoke-direct {p2, v0}, Ljava/util/ArrayList;-><init>(I)V

    iput-object p2, p0, Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView;->chC:Ljava/util/List;

    .line 56
    new-instance p2, Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView$a;

    invoke-direct {p2, p0}, Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView$a;-><init>(Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView;)V

    iput-object p2, p0, Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView;->chD:Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView$a;

    .line 73
    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView;->cB(Landroid/content/Context;)V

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

    .line 77
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 52
    new-instance p2, Ljava/util/ArrayList;

    const/4 p3, 0x4

    invoke-direct {p2, p3}, Ljava/util/ArrayList;-><init>(I)V

    iput-object p2, p0, Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView;->chC:Ljava/util/List;

    .line 56
    new-instance p2, Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView$a;

    invoke-direct {p2, p0}, Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView$a;-><init>(Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView;)V

    iput-object p2, p0, Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView;->chD:Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView$a;

    .line 78
    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView;->cB(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Z)V
    .locals 2
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 66
    invoke-direct {p0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 52
    new-instance v0, Ljava/util/ArrayList;

    const/4 v1, 0x4

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView;->chC:Ljava/util/List;

    .line 56
    new-instance v0, Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView$a;

    invoke-direct {v0, p0}, Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView$a;-><init>(Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView;)V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView;->chD:Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView$a;

    .line 67
    iput-boolean p2, p0, Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView;->mEnabled:Z

    .line 68
    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView;->cB(Landroid/content/Context;)V

    return-void
.end method

.method private synthetic a(Lcom/mimikko/mimikkoui/float_ball/menu/b;I)V
    .locals 2

    .line 107
    iget-boolean p2, p0, Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView;->chE:Z

    if-eqz p2, :cond_0

    return-void

    .line 110
    :cond_0
    invoke-static {}, Lcom/mimikko/mimikkoui/float_ball/d;->agP()Lcom/mimikko/mimikkoui/float_ball/d;

    move-result-object p2

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/float_ball/menu/b;->getType()I

    move-result v1

    invoke-virtual {p2, v0, v1}, Lcom/mimikko/mimikkoui/float_ball/d;->w(Landroid/content/Context;I)V

    .line 111
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "click on name="

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/float_ball/menu/b;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView;->gd(Ljava/lang/String;)V

    return-void
.end method

.method private cB(Landroid/content/Context;)V
    .locals 7

    .line 82
    new-instance v0, Landroid/widget/FrameLayout;

    invoke-direct {v0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView;->chA:Landroid/widget/FrameLayout;

    .line 83
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    sget v1, Lcom/mimikko/mimikkoui/float_ball/f$l;->layout_float_window:I

    const/4 v2, 0x0

    invoke-virtual {v0, v1, p0, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView;->chz:Landroid/widget/FrameLayout;

    .line 84
    iget-object v0, p0, Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView;->chz:Landroid/widget/FrameLayout;

    sget v1, Lcom/mimikko/mimikkoui/float_ball/f$i;->rlv_float_window_item:I

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/support/v7/widget/RecyclerView;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView;->mRecyclerView:Landroid/support/v7/widget/RecyclerView;

    .line 86
    iget-object v0, p0, Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView;->chA:Landroid/widget/FrameLayout;

    sget v1, Lcom/mimikko/mimikkoui/float_ball/f$h;->bg_float_menu_out:I

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setBackgroundResource(I)V

    .line 87
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v1, -0x1

    invoke-direct {v0, v1, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    const/16 v1, 0x11

    .line 88
    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 89
    iget-object v1, p0, Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView;->chA:Landroid/widget/FrameLayout;

    invoke-virtual {p0, v1, v0}, Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 90
    iget-object v0, p0, Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView;->chz:Landroid/widget/FrameLayout;

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView;->addView(Landroid/view/View;)V

    .line 92
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 93
    iget-object v1, p0, Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView;->chC:Ljava/util/List;

    new-instance v3, Lcom/mimikko/mimikkoui/float_ball/menu/b;

    sget v4, Lcom/mimikko/mimikkoui/float_ball/f$h;->ic_float_menu_servant_60dp:I

    sget v5, Lcom/mimikko/mimikkoui/float_ball/f$m;->float_ball_item_servant:I

    invoke-virtual {v0, v5}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v3, v4, v5, v2}, Lcom/mimikko/mimikkoui/float_ball/menu/b;-><init>(ILjava/lang/String;I)V

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 94
    sget-boolean v1, Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView;->chy:Z

    if-eqz v1, :cond_0

    .line 95
    iget-object v1, p0, Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView;->chC:Ljava/util/List;

    new-instance v2, Lcom/mimikko/mimikkoui/float_ball/menu/b;

    sget v3, Lcom/mimikko/mimikkoui/float_ball/f$h;->ic_float_menu_screenshot_60dp:I

    sget v4, Lcom/mimikko/mimikkoui/float_ball/f$m;->float_ball_item_screenshot:I

    invoke-virtual {v0, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x3

    invoke-direct {v2, v3, v4, v5}, Lcom/mimikko/mimikkoui/float_ball/menu/b;-><init>(ILjava/lang/String;I)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 97
    :cond_0
    iget-object v1, p0, Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView;->chC:Ljava/util/List;

    new-instance v2, Lcom/mimikko/mimikkoui/float_ball/menu/b;

    sget v3, Lcom/mimikko/mimikkoui/float_ball/f$h;->ic_float_menu_voice_60dp:I

    sget v4, Lcom/mimikko/mimikkoui/float_ball/f$m;->float_ball_item_voice:I

    invoke-virtual {v0, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x2

    invoke-direct {v2, v3, v4, v5}, Lcom/mimikko/mimikkoui/float_ball/menu/b;-><init>(ILjava/lang/String;I)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 98
    iget-object v1, p0, Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView;->chC:Ljava/util/List;

    new-instance v2, Lcom/mimikko/mimikkoui/float_ball/menu/b;

    sget v3, Lcom/mimikko/mimikkoui/float_ball/f$h;->ic_float_menu_memory_60dp:I

    sget v4, Lcom/mimikko/mimikkoui/float_ball/f$m;->float_ball_item_memory:I

    invoke-virtual {v0, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v4

    const/4 v6, 0x1

    invoke-direct {v2, v3, v4, v6}, Lcom/mimikko/mimikkoui/float_ball/menu/b;-><init>(ILjava/lang/String;I)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 100
    iget-object v1, p0, Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView;->mRecyclerView:Landroid/support/v7/widget/RecyclerView;

    invoke-virtual {v1, v6}, Landroid/support/v7/widget/RecyclerView;->setHasFixedSize(Z)V

    .line 101
    iget-object v1, p0, Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView;->mRecyclerView:Landroid/support/v7/widget/RecyclerView;

    new-instance v2, Landroid/support/v7/widget/DefaultItemAnimator;

    invoke-direct {v2}, Landroid/support/v7/widget/DefaultItemAnimator;-><init>()V

    invoke-virtual {v1, v2}, Landroid/support/v7/widget/RecyclerView;->setItemAnimator(Landroid/support/v7/widget/RecyclerView$ItemAnimator;)V

    .line 102
    new-instance v1, Lcom/mimikko/mimikkoui/float_ball/menu/a;

    iget-object v2, p0, Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView;->chC:Ljava/util/List;

    iget-boolean v3, p0, Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView;->mEnabled:Z

    invoke-direct {v1, p1, v2, v3}, Lcom/mimikko/mimikkoui/float_ball/menu/a;-><init>(Landroid/content/Context;Ljava/util/List;Z)V

    iput-object v1, p0, Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView;->chB:Lcom/mimikko/mimikkoui/float_ball/menu/a;

    .line 103
    iget-object v1, p0, Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView;->mRecyclerView:Landroid/support/v7/widget/RecyclerView;

    iget-object v2, p0, Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView;->chB:Lcom/mimikko/mimikkoui/float_ball/menu/a;

    invoke-virtual {v1, v2}, Landroid/support/v7/widget/RecyclerView;->setAdapter(Landroid/support/v7/widget/RecyclerView$Adapter;)V

    .line 106
    iget-object v1, p0, Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView;->chB:Lcom/mimikko/mimikkoui/float_ball/menu/a;

    new-instance v2, Lcom/mimikko/mimikkoui/float_ball/menu/-$$Lambda$FloatMenuView$rKptJXyCJbblg0mXJqVD54EWBOI;

    invoke-direct {v2, p0}, Lcom/mimikko/mimikkoui/float_ball/menu/-$$Lambda$FloatMenuView$rKptJXyCJbblg0mXJqVD54EWBOI;-><init>(Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView;)V

    invoke-virtual {v1, v2}, Lcom/mimikko/mimikkoui/float_ball/menu/a;->a(Lcom/mimikko/mimikkoui/float_ball/menu/a$b;)V

    .line 114
    invoke-static {p1}, Ldef/bhk;->gj(Landroid/content/Context;)Landroid/graphics/Point;

    move-result-object p1

    iput-object p1, p0, Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView;->cgk:Landroid/graphics/Point;

    .line 115
    iget-object p1, p0, Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView;->cgk:Landroid/graphics/Point;

    iget p1, p1, Landroid/graphics/Point;->x:I

    iget-object v1, p0, Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView;->cgk:Landroid/graphics/Point;

    iget v1, v1, Landroid/graphics/Point;->y:I

    invoke-static {p1, v1}, Ljava/lang/Math;->min(II)I

    move-result p1

    int-to-float p1, p1

    const v1, 0x3f333333    # 0.7f

    mul-float p1, p1, v1

    float-to-int p1, p1

    iput p1, p0, Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView;->chG:I

    .line 116
    iget p1, p0, Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView;->chG:I

    sget v1, Lcom/mimikko/mimikkoui/float_ball/f$g;->float_ball_menu_content_bg_offset:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v0

    mul-int/lit8 v0, v0, 0x2

    sub-int/2addr p1, v0

    iput p1, p0, Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView;->chF:I

    return-void
.end method

.method public static synthetic lambda$rKptJXyCJbblg0mXJqVD54EWBOI(Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView;Lcom/mimikko/mimikkoui/float_ball/menu/b;I)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView;->a(Lcom/mimikko/mimikkoui/float_ball/menu/b;I)V

    return-void
.end method


# virtual methods
.method public ahh()V
    .locals 5

    .line 128
    iget-object v0, p0, Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView;->cgk:Landroid/graphics/Point;

    iget v0, v0, Landroid/graphics/Point;->x:I

    iget v1, p0, Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView;->chF:I

    sub-int/2addr v0, v1

    div-int/lit8 v0, v0, 0x2

    .line 129
    iget-object v1, p0, Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView;->cgk:Landroid/graphics/Point;

    iget v1, v1, Landroid/graphics/Point;->y:I

    iget v2, p0, Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView;->chF:I

    sub-int/2addr v1, v2

    div-int/lit8 v1, v1, 0x2

    .line 130
    iget-object v2, p0, Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView;->chz:Landroid/widget/FrameLayout;

    invoke-virtual {v2}, Landroid/widget/FrameLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    check-cast v2, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v3, 0x33

    .line 131
    iput v3, v2, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 132
    iput v1, v2, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 133
    iput v0, v2, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 134
    iget-object v4, p0, Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView;->chz:Landroid/widget/FrameLayout;

    invoke-virtual {v4, v2}, Landroid/widget/FrameLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 136
    iget v2, p0, Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView;->chG:I

    iget v4, p0, Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView;->chF:I

    sub-int/2addr v2, v4

    div-int/lit8 v2, v2, 0x2

    .line 137
    iget-object v4, p0, Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView;->chA:Landroid/widget/FrameLayout;

    invoke-virtual {v4}, Landroid/widget/FrameLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v4

    check-cast v4, Landroid/widget/FrameLayout$LayoutParams;

    .line 138
    iput v3, v4, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    sub-int/2addr v1, v2

    .line 139
    iput v1, v4, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    sub-int/2addr v0, v2

    .line 140
    iput v0, v4, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 141
    iget-object v0, p0, Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView;->chA:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v4}, Landroid/widget/FrameLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method public dispatchKeyEvent(Landroid/view/KeyEvent;)Z
    .locals 2

    .line 254
    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView;->mEnabled:Z

    if-eqz v0, :cond_4

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v0

    const/4 v1, 0x4

    if-ne v0, v1, :cond_4

    .line 255
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView;->getKeyDispatcherState()Landroid/view/KeyEvent$DispatcherState;

    move-result-object v0

    if-nez v0, :cond_0

    .line 256
    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z

    move-result p1

    return p1

    .line 259
    :cond_0
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_2

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result v0

    if-nez v0, :cond_2

    .line 260
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView;->getKeyDispatcherState()Landroid/view/KeyEvent$DispatcherState;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 262
    invoke-virtual {v0, p1, p0}, Landroid/view/KeyEvent$DispatcherState;->startTracking(Landroid/view/KeyEvent;Ljava/lang/Object;)V

    :cond_1
    return v1

    .line 265
    :cond_2
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result v0

    if-ne v0, v1, :cond_3

    .line 266
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView;->getKeyDispatcherState()Landroid/view/KeyEvent$DispatcherState;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 267
    invoke-virtual {v0, p1}, Landroid/view/KeyEvent$DispatcherState;->isTracking(Landroid/view/KeyEvent;)Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-virtual {p1}, Landroid/view/KeyEvent;->isCanceled()Z

    move-result v0

    if-nez v0, :cond_3

    const-string p1, "dispatchKeyEvent ACTION_UP"

    .line 268
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView;->gd(Ljava/lang/String;)V

    return v1

    .line 272
    :cond_3
    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z

    move-result p1

    return p1

    .line 274
    :cond_4
    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z

    move-result p1

    return p1
.end method

.method public gd(Ljava/lang/String;)V
    .locals 3

    const-string v0, "FloatWindowView"

    .line 200
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "float dismiss action "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 201
    iget-boolean p1, p0, Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView;->chE:Z

    if-eqz p1, :cond_0

    return-void

    .line 204
    :cond_0
    invoke-static {}, Lcom/mimikko/mimikkoui/float_ball/d;->agP()Lcom/mimikko/mimikkoui/float_ball/d;

    move-result-object p1

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView;->getContext()Landroid/content/Context;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {p1, v0, v1}, Lcom/mimikko/mimikkoui/float_ball/d;->i(Landroid/content/Context;Z)V

    return-void
.end method

.method public getBackgroundView()Landroid/view/View;
    .locals 1

    .line 174
    iget-object v0, p0, Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView;->chA:Landroid/widget/FrameLayout;

    return-object v0
.end method

.method public getContent()Landroid/view/ViewGroup;
    .locals 1

    .line 183
    iget-object v0, p0, Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView;->chz:Landroid/widget/FrameLayout;

    return-object v0
.end method

.method public getContentLocation()Landroid/graphics/Point;
    .locals 3
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .line 146
    iget-object v0, p0, Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView;->chz:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout$LayoutParams;

    .line 147
    new-instance v1, Landroid/graphics/Point;

    iget v2, v0, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    iget v0, v0, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    invoke-direct {v1, v2, v0}, Landroid/graphics/Point;-><init>(II)V

    return-object v1
.end method

.method public getContentSize()I
    .locals 1

    .line 192
    iget v0, p0, Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView;->chF:I

    return v0
.end method

.method protected onAttachedToWindow()V
    .locals 4

    .line 280
    invoke-super {p0}, Landroid/widget/FrameLayout;->onAttachedToWindow()V

    .line 281
    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView;->mEnabled:Z

    if-eqz v0, :cond_0

    .line 282
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView;->chD:Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView$a;

    new-instance v2, Landroid/content/IntentFilter;

    const-string v3, "android.intent.action.CLOSE_SYSTEM_DIALOGS"

    invoke-direct {v2, v3}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    :cond_0
    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 2

    .line 289
    invoke-super {p0}, Landroid/widget/FrameLayout;->onDetachedFromWindow()V

    .line 290
    iget-object v0, p0, Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView;->chD:Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView$a;

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView;->mEnabled:Z

    if-eqz v0, :cond_0

    .line 292
    :try_start_0
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView;->chD:Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView$a;

    invoke-virtual {v0, v1}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    const/4 v0, 0x0

    .line 293
    iput-object v0, p0, Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView;->chD:Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView$a;
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 295
    invoke-virtual {v0}, Ljava/lang/IllegalArgumentException;->printStackTrace()V

    :cond_0
    :goto_0
    return-void
.end method

.method protected onMeasure(II)V
    .locals 6

    .line 209
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result v0

    .line 210
    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result v1

    .line 211
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p1

    .line 212
    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p2

    .line 214
    iget v2, p0, Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView;->chG:I

    invoke-static {p1, p2}, Ljava/lang/Math;->min(II)I

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    iput v2, p0, Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView;->chG:I

    .line 215
    iget v2, p0, Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView;->chG:I

    const/high16 v3, 0x40000000    # 2.0f

    invoke-static {v2, v3}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v2

    .line 216
    iget-object v4, p0, Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView;->chA:Landroid/widget/FrameLayout;

    invoke-virtual {v4, v2, v2}, Landroid/widget/FrameLayout;->measure(II)V

    .line 217
    iget v2, p0, Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView;->chG:I

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    sget v5, Lcom/mimikko/mimikkoui/float_ball/f$g;->float_ball_menu_content_bg_offset:I

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v4

    mul-int/lit8 v4, v4, 0x2

    sub-int/2addr v2, v4

    iput v2, p0, Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView;->chF:I

    .line 218
    iget v2, p0, Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView;->chF:I

    invoke-static {v2, v3}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v2

    .line 219
    iget-object v3, p0, Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView;->chz:Landroid/widget/FrameLayout;

    invoke-virtual {v3, v2, v2}, Landroid/widget/FrameLayout;->measure(II)V

    const/high16 v2, -0x80000000

    if-ne v0, v2, :cond_0

    .line 221
    iget p1, p0, Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView;->chG:I

    :cond_0
    if-ne v1, v2, :cond_1

    .line 224
    iget p2, p0, Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView;->chG:I

    :cond_1
    const-string v2, "FloatWindowView"

    .line 226
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "onMeasure widthSize="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ", heightSize="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ", widthSpecMode="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", heightSpecMode="

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 228
    invoke-virtual {p0, p1, p2}, Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView;->setMeasuredDimension(II)V

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 5

    .line 233
    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView;->mEnabled:Z

    if-nez v0, :cond_0

    .line 234
    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1

    .line 236
    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    float-to-int v0, v0

    .line 237
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v1

    float-to-int v1, v1

    .line 239
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v2

    const/4 v3, 0x1

    if-nez v2, :cond_2

    iget-object v2, p0, Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView;->chz:Landroid/widget/FrameLayout;

    .line 240
    invoke-virtual {v2}, Landroid/widget/FrameLayout;->getLeft()I

    move-result v2

    if-lt v0, v2, :cond_1

    iget-object v2, p0, Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView;->chz:Landroid/widget/FrameLayout;

    invoke-virtual {v2}, Landroid/widget/FrameLayout;->getLeft()I

    move-result v2

    iget-object v4, p0, Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView;->chz:Landroid/widget/FrameLayout;

    invoke-virtual {v4}, Landroid/widget/FrameLayout;->getWidth()I

    move-result v4

    add-int/2addr v2, v4

    if-ge v0, v2, :cond_1

    iget-object v0, p0, Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView;->chz:Landroid/widget/FrameLayout;

    .line 241
    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getTop()I

    move-result v0

    if-lt v1, v0, :cond_1

    iget-object v0, p0, Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView;->chz:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getTop()I

    move-result v0

    iget-object v2, p0, Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView;->chz:Landroid/widget/FrameLayout;

    invoke-virtual {v2}, Landroid/widget/FrameLayout;->getHeight()I

    move-result v2

    add-int/2addr v0, v2

    if-lt v1, v0, :cond_2

    :cond_1
    const-string p1, "onTouchEvent ACTION_DOWN"

    .line 242
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView;->gd(Ljava/lang/String;)V

    return v3

    .line 244
    :cond_2
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/4 v1, 0x4

    if-ne v0, v1, :cond_3

    const-string p1, "onTouchEvent ACTION_OUTSIDE"

    .line 245
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView;->gd(Ljava/lang/String;)V

    return v3

    .line 248
    :cond_3
    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method public setIsAnim(Z)V
    .locals 0

    .line 196
    iput-boolean p1, p0, Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView;->chE:Z

    return-void
.end method

.method public setTintColor(I)V
    .locals 2

    .line 155
    iget-object v0, p0, Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView;->chA:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 157
    iget-object v1, p0, Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView;->chA:Landroid/widget/FrameLayout;

    invoke-static {v0, p1}, Ldef/bhs;->c(Landroid/graphics/drawable/Drawable;I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 160
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView;->chz:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_1

    .line 161
    iget-object v0, p0, Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView;->chz:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 163
    iget-object v1, p0, Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView;->chz:Landroid/widget/FrameLayout;

    invoke-static {v0, p1}, Ldef/bhs;->c(Landroid/graphics/drawable/Drawable;I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {v1, p1}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    :cond_1
    return-void
.end method

.method public setWindowParams(Landroid/view/WindowManager$LayoutParams;)V
    .locals 0

    .line 120
    iput-object p1, p0, Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView;->bVP:Landroid/view/WindowManager$LayoutParams;

    return-void
.end method
