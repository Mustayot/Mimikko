.class public Lcom/mimikko/servant/function/debug/b;
.super Ljava/lang/Object;
.source "ServantDebugWindowManager.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimikko/servant/function/debug/b$a;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "ServantDebugWindowManager"

.field private static final bVt:I


# instance fields
.field private bVT:I

.field private bVu:Landroid/view/WindowManager;

.field private cgc:F

.field private cgd:F

.field private cge:F

.field private cgf:F

.field private cgg:F

.field private cgh:F

.field private dcT:Landroid/widget/ScrollView;

.field private dgJ:Landroid/view/View;

.field private dgK:Landroid/widget/TextView;

.field private dgL:Landroid/view/View;

.field private dgM:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/mimikko/servant/models/ServantAction;",
            ">;"
        }
    .end annotation
.end field

.field private dgN:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/mimikko/servant/models/ActionCategory;",
            ">;"
        }
    .end annotation
.end field

.field private mContext:Landroid/content/Context;

.field private mLayoutParams:Landroid/view/WindowManager$LayoutParams;

.field private mOffsetX:I

.field private mTextView:Landroid/widget/TextView;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 43
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-lt v0, v1, :cond_0

    const/16 v0, 0x7f6

    goto :goto_0

    :cond_0
    const/16 v0, 0x7d2

    :goto_0
    sput v0, Lcom/mimikko/servant/function/debug/b;->bVt:I

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 57
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mimikko/servant/function/debug/b;->dgM:Ljava/util/List;

    .line 58
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mimikko/servant/function/debug/b;->dgN:Ljava/util/List;

    return-void
.end method

.method private agV()V
    .locals 3

    .line 232
    iget-object v0, p0, Lcom/mimikko/servant/function/debug/b;->mLayoutParams:Landroid/view/WindowManager$LayoutParams;

    iget v1, p0, Lcom/mimikko/servant/function/debug/b;->mOffsetX:I

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 233
    iget-object v0, p0, Lcom/mimikko/servant/function/debug/b;->mLayoutParams:Landroid/view/WindowManager$LayoutParams;

    iget v1, p0, Lcom/mimikko/servant/function/debug/b;->cgd:F

    iget v2, p0, Lcom/mimikko/servant/function/debug/b;->cgh:F

    sub-float/2addr v1, v2

    float-to-int v1, v1

    iget v2, p0, Lcom/mimikko/servant/function/debug/b;->bVT:I

    sub-int/2addr v1, v2

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 234
    iget-object v0, p0, Lcom/mimikko/servant/function/debug/b;->bVu:Landroid/view/WindowManager;

    iget-object v1, p0, Lcom/mimikko/servant/function/debug/b;->dgJ:Landroid/view/View;

    iget-object v2, p0, Lcom/mimikko/servant/function/debug/b;->mLayoutParams:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {v0, v1, v2}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method public static axO()Lcom/mimikko/servant/function/debug/b;
    .locals 1

    .line 68
    sget-object v0, Lcom/mimikko/servant/function/debug/b$a;->dgO:Lcom/mimikko/servant/function/debug/b;

    return-object v0
.end method

.method private synthetic axR()V
    .locals 2

    .line 170
    iget-object v0, p0, Lcom/mimikko/servant/function/debug/b;->dcT:Landroid/widget/ScrollView;

    const/16 v1, 0x82

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->fullScroll(I)Z

    return-void
.end method

.method private cL(J)I
    .locals 4

    const/4 v0, 0x0

    .line 174
    :goto_0
    iget-object v1, p0, Lcom/mimikko/servant/function/debug/b;->dgM:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_1

    .line 175
    iget-object v1, p0, Lcom/mimikko/servant/function/debug/b;->dgM:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mimikko/servant/models/ServantAction;

    invoke-virtual {v1}, Lcom/mimikko/servant/models/ServantAction;->getId()Ljava/lang/Long;

    move-result-object v1

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/mimikko/servant/function/debug/b;->dgM:Ljava/util/List;

    .line 176
    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mimikko/servant/models/ServantAction;

    invoke-virtual {v1}, Lcom/mimikko/servant/models/ServantAction;->getId()Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    cmp-long v3, v1, p1

    if-nez v3, :cond_0

    return v0

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    const/4 p1, -0x1

    return p1
.end method

.method private cx(Landroid/view/View;)V
    .locals 2

    .line 140
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/mimikko/servant/utils/d;->hc(Landroid/content/Context;)Lcom/mimikko/servant/utils/d;

    move-result-object p1

    .line 141
    invoke-virtual {p1}, Lcom/mimikko/servant/utils/d;->isPlaying()Z

    move-result v0

    if-nez v0, :cond_1

    .line 142
    iget-object v0, p0, Lcom/mimikko/servant/function/debug/b;->dgK:Landroid/widget/TextView;

    const-string v1, "\u6682\u505c"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 143
    invoke-virtual {p1}, Lcom/mimikko/servant/utils/d;->ayP()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 144
    iget-object v0, p0, Lcom/mimikko/servant/function/debug/b;->dgM:Ljava/util/List;

    invoke-virtual {p1, v0}, Lcom/mimikko/servant/utils/d;->bx(Ljava/util/List;)V

    goto :goto_0

    .line 146
    :cond_0
    invoke-virtual {p1}, Lcom/mimikko/servant/utils/d;->ayO()V

    goto :goto_0

    .line 150
    :cond_1
    invoke-virtual {p1}, Lcom/mimikko/servant/utils/d;->ayQ()V

    .line 151
    iget-object p1, p0, Lcom/mimikko/servant/function/debug/b;->dgK:Landroid/widget/TextView;

    const-string v0, "\u5f00\u59cb"

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :goto_0
    return-void
.end method

.method private static synthetic cy(Landroid/view/View;)V
    .locals 1

    .line 105
    invoke-static {}, Ldef/atr;->XL()Ldef/atr;

    move-result-object p0

    const-string v0, "/servant/debug"

    invoke-virtual {p0, v0}, Ldef/atr;->eA(Ljava/lang/String;)Ldef/att;

    move-result-object p0

    invoke-virtual {p0}, Ldef/att;->XN()V

    return-void
.end method

.method public static synthetic lambda$e_Ru_QimOMXTKD8fiyZAZTH5o2M(Landroid/view/View;)V
    .locals 0

    invoke-static {p0}, Lcom/mimikko/servant/function/debug/b;->cy(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic lambda$o3T7uaDb_H5nwPjuG9wP1VDdL2Y(Lcom/mimikko/servant/function/debug/b;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/servant/function/debug/b;->cx(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic lambda$oSDlAw_7AVseZF8ULr78U4R4VUM(Lcom/mimikko/servant/function/debug/b;)V
    .locals 0

    invoke-direct {p0}, Lcom/mimikko/servant/function/debug/b;->axR()V

    return-void
.end method


# virtual methods
.method public axP()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/mimikko/servant/models/ServantAction;",
            ">;"
        }
    .end annotation

    .line 121
    iget-object v0, p0, Lcom/mimikko/servant/function/debug/b;->dgM:Ljava/util/List;

    return-object v0
.end method

.method public axQ()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/mimikko/servant/models/ActionCategory;",
            ">;"
        }
    .end annotation

    .line 125
    iget-object v0, p0, Lcom/mimikko/servant/function/debug/b;->dgN:Ljava/util/List;

    return-object v0
.end method

.method public b(Lcom/mimikko/mimikkoui/servant_service/ServantOrder;)V
    .locals 5
    .annotation runtime Lcom/mimikko/common/utils/eventbus/b;
        XV = 0x30022
        XW = .enum Lcom/mimikko/common/utils/eventbus/EventThread;->MAIN_THREAD:Lcom/mimikko/common/utils/eventbus/EventThread;
    .end annotation

    const-string v0, "ServantDebugWindowManager"

    .line 157
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onReceiveSound: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz p1, :cond_2

    .line 158
    iget-object v0, p0, Lcom/mimikko/servant/function/debug/b;->mTextView:Landroid/widget/TextView;

    if-nez v0, :cond_0

    goto :goto_1

    .line 161
    :cond_0
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/servant_service/ServantOrder;->getActionId()J

    move-result-wide v0

    invoke-direct {p0, v0, v1}, Lcom/mimikko/servant/function/debug/b;->cL(J)I

    move-result v0

    if-ltz v0, :cond_1

    .line 164
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "/"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/mimikko/servant/function/debug/b;->dgM:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_1
    const-string v0, "LOG"

    .line 168
    :goto_0
    iget-object v1, p0, Lcom/mimikko/servant/function/debug/b;->mTextView:Landroid/widget/TextView;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\n"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ":"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/servant_service/ServantOrder;->getActionId()J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, ":"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/servant_service/ServantOrder;->getActionName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ":"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 169
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/servant_service/ServantOrder;->getSoundStr()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 168
    invoke-virtual {v1, p1}, Landroid/widget/TextView;->append(Ljava/lang/CharSequence;)V

    .line 170
    iget-object p1, p0, Lcom/mimikko/servant/function/debug/b;->dcT:Landroid/widget/ScrollView;

    new-instance v0, Lcom/mimikko/servant/function/debug/-$$Lambda$b$oSDlAw_7AVseZF8ULr78U4R4VUM;

    invoke-direct {v0, p0}, Lcom/mimikko/servant/function/debug/-$$Lambda$b$oSDlAw_7AVseZF8ULr78U4R4VUM;-><init>(Lcom/mimikko/servant/function/debug/b;)V

    invoke-virtual {p1, v0}, Landroid/widget/ScrollView;->post(Ljava/lang/Runnable;)Z

    return-void

    :cond_2
    :goto_1
    return-void
.end method

.method public dA(Landroid/content/Context;)Landroid/view/WindowManager;
    .locals 1

    .line 72
    iget-object v0, p0, Lcom/mimikko/servant/function/debug/b;->bVu:Landroid/view/WindowManager;

    if-nez v0, :cond_0

    .line 73
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    const-string v0, "window"

    .line 74
    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/WindowManager;

    iput-object p1, p0, Lcom/mimikko/servant/function/debug/b;->bVu:Landroid/view/WindowManager;

    .line 76
    :cond_0
    iget-object p1, p0, Lcom/mimikko/servant/function/debug/b;->bVu:Landroid/view/WindowManager;

    return-object p1
.end method

.method public e(Ljava/util/List;Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/mimikko/servant/models/ServantAction;",
            ">;",
            "Ljava/util/List<",
            "Lcom/mimikko/servant/models/ActionCategory;",
            ">;)V"
        }
    .end annotation

    .line 114
    iget-object v0, p0, Lcom/mimikko/servant/function/debug/b;->dgM:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 115
    iget-object v0, p0, Lcom/mimikko/servant/function/debug/b;->dgM:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 116
    iget-object p1, p0, Lcom/mimikko/servant/function/debug/b;->dgN:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->clear()V

    .line 117
    iget-object p1, p0, Lcom/mimikko/servant/function/debug/b;->dgN:Ljava/util/List;

    invoke-interface {p1, p2}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    return-void
.end method

.method public gX(Landroid/content/Context;)V
    .locals 5
    .param p1    # Landroid/content/Context;
        .annotation build Lio/reactivex/annotations/NonNull;
        .end annotation
    .end param

    .line 80
    iget-object v0, p0, Lcom/mimikko/servant/function/debug/b;->dgJ:Landroid/view/View;

    if-eqz v0, :cond_0

    return-void

    .line 83
    :cond_0
    invoke-static {p1}, Ldef/bhm;->fn(Landroid/content/Context;)I

    move-result v0

    iput v0, p0, Lcom/mimikko/servant/function/debug/b;->bVT:I

    .line 84
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/servant/function/debug/b;->mContext:Landroid/content/Context;

    .line 85
    iget-object v0, p0, Lcom/mimikko/servant/function/debug/b;->mContext:Landroid/content/Context;

    invoke-virtual {p0, v0}, Lcom/mimikko/servant/function/debug/b;->dA(Landroid/content/Context;)Landroid/view/WindowManager;

    move-result-object v0

    .line 86
    iput-object v0, p0, Lcom/mimikko/servant/function/debug/b;->bVu:Landroid/view/WindowManager;

    .line 87
    new-instance v1, Landroid/view/WindowManager$LayoutParams;

    invoke-direct {v1}, Landroid/view/WindowManager$LayoutParams;-><init>()V

    .line 88
    sget v2, Lcom/mimikko/servant/function/debug/b;->bVt:I

    iput v2, v1, Landroid/view/WindowManager$LayoutParams;->type:I

    const/high16 v2, 0x42c80000    # 100.0f

    .line 89
    invoke-static {p1, v2}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v2

    const/high16 v3, 0x41200000    # 10.0f

    .line 90
    invoke-static {p1, v3}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v3

    iput v3, p0, Lcom/mimikko/servant/function/debug/b;->mOffsetX:I

    const v3, 0x800033

    .line 91
    iput v3, v1, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 92
    iget v3, p0, Lcom/mimikko/servant/function/debug/b;->mOffsetX:I

    iput v3, v1, Landroid/view/WindowManager$LayoutParams;->x:I

    const/4 v3, 0x0

    .line 93
    iput v3, v1, Landroid/view/WindowManager$LayoutParams;->y:I

    const/4 v3, 0x1

    .line 94
    iput v3, v1, Landroid/view/WindowManager$LayoutParams;->format:I

    .line 95
    invoke-static {p1}, Ldef/bhk;->gl(Landroid/content/Context;)I

    move-result v3

    iget v4, p0, Lcom/mimikko/servant/function/debug/b;->mOffsetX:I

    mul-int/lit8 v4, v4, 0x2

    sub-int/2addr v3, v4

    iput v3, v1, Landroid/view/WindowManager$LayoutParams;->width:I

    .line 96
    iput v2, v1, Landroid/view/WindowManager$LayoutParams;->height:I

    const/16 v2, 0x28

    .line 97
    iput v2, v1, Landroid/view/WindowManager$LayoutParams;->flags:I

    .line 100
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    sget v2, Lcom/mimikko/servant/b$l;->layout_servant_debug_window:I

    const/4 v3, 0x0

    invoke-virtual {p1, v2, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/mimikko/servant/function/debug/b;->dgJ:Landroid/view/View;

    .line 101
    iget-object p1, p0, Lcom/mimikko/servant/function/debug/b;->dgJ:Landroid/view/View;

    sget v2, Lcom/mimikko/servant/b$i;->text:I

    invoke-virtual {p1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/mimikko/servant/function/debug/b;->mTextView:Landroid/widget/TextView;

    .line 102
    iget-object p1, p0, Lcom/mimikko/servant/function/debug/b;->dgJ:Landroid/view/View;

    sget v2, Lcom/mimikko/servant/b$i;->btn_reorder:I

    invoke-virtual {p1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/mimikko/servant/function/debug/b;->dgL:Landroid/view/View;

    .line 103
    iget-object p1, p0, Lcom/mimikko/servant/function/debug/b;->dgL:Landroid/view/View;

    invoke-virtual {p1, p0}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 104
    iget-object p1, p0, Lcom/mimikko/servant/function/debug/b;->dgJ:Landroid/view/View;

    sget v2, Lcom/mimikko/servant/b$i;->scrollView:I

    invoke-virtual {p1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ScrollView;

    iput-object p1, p0, Lcom/mimikko/servant/function/debug/b;->dcT:Landroid/widget/ScrollView;

    .line 105
    iget-object p1, p0, Lcom/mimikko/servant/function/debug/b;->dgJ:Landroid/view/View;

    sget v2, Lcom/mimikko/servant/b$i;->btn_settings:I

    invoke-virtual {p1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    sget-object v2, Lcom/mimikko/servant/function/debug/-$$Lambda$b$e_Ru_QimOMXTKD8fiyZAZTH5o2M;->INSTANCE:Lcom/mimikko/servant/function/debug/-$$Lambda$b$e_Ru_QimOMXTKD8fiyZAZTH5o2M;

    invoke-virtual {p1, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 106
    iget-object p1, p0, Lcom/mimikko/servant/function/debug/b;->dgJ:Landroid/view/View;

    sget v2, Lcom/mimikko/servant/b$i;->btn_play:I

    invoke-virtual {p1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/mimikko/servant/function/debug/b;->dgK:Landroid/widget/TextView;

    .line 107
    iget-object p1, p0, Lcom/mimikko/servant/function/debug/b;->dgK:Landroid/widget/TextView;

    new-instance v2, Lcom/mimikko/servant/function/debug/-$$Lambda$b$o3T7uaDb_H5nwPjuG9wP1VDdL2Y;

    invoke-direct {v2, p0}, Lcom/mimikko/servant/function/debug/-$$Lambda$b$o3T7uaDb_H5nwPjuG9wP1VDdL2Y;-><init>(Lcom/mimikko/servant/function/debug/b;)V

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 108
    iget-object p1, p0, Lcom/mimikko/servant/function/debug/b;->dgJ:Landroid/view/View;

    invoke-interface {v0, p1, v1}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 109
    iput-object v1, p0, Lcom/mimikko/servant/function/debug/b;->mLayoutParams:Landroid/view/WindowManager$LayoutParams;

    .line 110
    invoke-static {}, Lcom/mimikko/common/utils/eventbus/a;->XT()Lcom/mimikko/common/utils/eventbus/a;

    move-result-object p1

    invoke-virtual {p1, p0}, Lcom/mimikko/common/utils/eventbus/a;->ap(Ljava/lang/Object;)V

    return-void
.end method

.method public gY(Landroid/content/Context;)V
    .locals 2
    .param p1    # Landroid/content/Context;
        .annotation build Lio/reactivex/annotations/NonNull;
        .end annotation
    .end param

    .line 129
    iget-object v0, p0, Lcom/mimikko/servant/function/debug/b;->dgJ:Landroid/view/View;

    if-eqz v0, :cond_0

    .line 130
    invoke-virtual {p0, p1}, Lcom/mimikko/servant/function/debug/b;->dA(Landroid/content/Context;)Landroid/view/WindowManager;

    move-result-object v0

    iget-object v1, p0, Lcom/mimikko/servant/function/debug/b;->dgJ:Landroid/view/View;

    invoke-interface {v0, v1}, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V

    .line 131
    invoke-static {}, Lcom/mimikko/common/utils/eventbus/a;->XT()Lcom/mimikko/common/utils/eventbus/a;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/mimikko/common/utils/eventbus/a;->aq(Ljava/lang/Object;)V

    const/4 v0, 0x0

    .line 132
    iput-object v0, p0, Lcom/mimikko/servant/function/debug/b;->dgJ:Landroid/view/View;

    .line 134
    :cond_0
    iget-object v0, p0, Lcom/mimikko/servant/function/debug/b;->dgM:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 135
    iget-object v0, p0, Lcom/mimikko/servant/function/debug/b;->dgN:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 136
    invoke-static {p1}, Lcom/mimikko/servant/utils/d;->hc(Landroid/content/Context;)Lcom/mimikko/servant/utils/d;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mimikko/servant/utils/d;->ayR()V

    return-void
.end method

.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 1

    .line 193
    iget-object v0, p0, Lcom/mimikko/servant/function/debug/b;->dgL:Landroid/view/View;

    if-eq p1, v0, :cond_0

    const/4 p1, 0x0

    return p1

    .line 197
    :cond_0
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result p1

    packed-switch p1, :pswitch_data_0

    goto :goto_0

    .line 208
    :pswitch_0
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result p1

    iput p1, p0, Lcom/mimikko/servant/function/debug/b;->cgc:F

    .line 209
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result p1

    iput p1, p0, Lcom/mimikko/servant/function/debug/b;->cgd:F

    .line 211
    invoke-direct {p0}, Lcom/mimikko/servant/function/debug/b;->agV()V

    goto :goto_0

    .line 215
    :pswitch_1
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result p1

    iput p1, p0, Lcom/mimikko/servant/function/debug/b;->cgc:F

    .line 216
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result p1

    iput p1, p0, Lcom/mimikko/servant/function/debug/b;->cgd:F

    :pswitch_2
    const/4 p1, 0x0

    .line 218
    iput p1, p0, Lcom/mimikko/servant/function/debug/b;->cgg:F

    .line 219
    iput p1, p0, Lcom/mimikko/servant/function/debug/b;->cgh:F

    .line 220
    iput p1, p0, Lcom/mimikko/servant/function/debug/b;->cge:F

    .line 221
    iput p1, p0, Lcom/mimikko/servant/function/debug/b;->cgf:F

    .line 222
    iput p1, p0, Lcom/mimikko/servant/function/debug/b;->cgc:F

    .line 223
    iput p1, p0, Lcom/mimikko/servant/function/debug/b;->cgd:F

    goto :goto_0

    .line 200
    :pswitch_3
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    iput p1, p0, Lcom/mimikko/servant/function/debug/b;->cgg:F

    .line 201
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    iput p1, p0, Lcom/mimikko/servant/function/debug/b;->cgh:F

    .line 202
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result p1

    iput p1, p0, Lcom/mimikko/servant/function/debug/b;->cge:F

    .line 203
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result p1

    iput p1, p0, Lcom/mimikko/servant/function/debug/b;->cgf:F

    .line 204
    iget p1, p0, Lcom/mimikko/servant/function/debug/b;->cge:F

    iput p1, p0, Lcom/mimikko/servant/function/debug/b;->cgc:F

    .line 205
    iget p1, p0, Lcom/mimikko/servant/function/debug/b;->cgf:F

    iput p1, p0, Lcom/mimikko/servant/function/debug/b;->cgd:F

    :goto_0
    const/4 p1, 0x1

    return p1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_1
        :pswitch_0
        :pswitch_2
    .end packed-switch
.end method
