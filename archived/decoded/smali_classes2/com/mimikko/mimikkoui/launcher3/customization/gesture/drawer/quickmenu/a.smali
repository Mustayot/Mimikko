.class public Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a;
.super Ldef/wu;
.source "QuickMenuAdapter.java"

# interfaces
.implements Lcom/daimajia/swipe/SwipeLayout$f;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a$d;,
        Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a$a;,
        Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a$c;,
        Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a$b;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ldef/wu<",
        "Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a$d;",
        ">;",
        "Lcom/daimajia/swipe/SwipeLayout$f;"
    }
.end annotation


# static fields
.field public static final cou:I = 0x6


# instance fields
.field private ciH:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/c;",
            ">;"
        }
    .end annotation
.end field

.field private coA:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a$c;

.field private cov:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a$a;

.field private cow:Z

.field private cox:Z

.field private coy:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private coz:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a$b;

.field private mContext:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 44
    invoke-direct {p0}, Ldef/wu;-><init>()V

    .line 31
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a;->ciH:Ljava/util/ArrayList;

    const/4 v0, 0x0

    .line 34
    iput-boolean v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a;->cow:Z

    .line 37
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a;->coy:Ljava/util/List;

    .line 45
    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a;->mContext:Landroid/content/Context;

    const/4 p1, 0x1

    .line 46
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a;->setHasStableIds(Z)V

    return-void
.end method

.method private synthetic A(Landroid/view/MotionEvent;)Z
    .locals 0

    .line 105
    iget-boolean p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a;->cox:Z

    return p1
.end method

.method static synthetic a(Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a;)Z
    .locals 0

    .line 27
    iget-boolean p0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a;->cox:Z

    return p0
.end method

.method static synthetic b(Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a;)Z
    .locals 0

    .line 27
    iget-boolean p0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a;->cow:Z

    return p0
.end method

.method static synthetic c(Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a;)Landroid/content/Context;
    .locals 0

    .line 27
    iget-object p0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a;->mContext:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic d(Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a;)Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a$a;
    .locals 0

    .line 27
    iget-object p0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a;->cov:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a$a;

    return-object p0
.end method

.method public static synthetic lambda$H6djuHEGgRFc5Yc6y0Ih6Ln-UXI(Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a;Landroid/view/MotionEvent;)Z
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a;->A(Landroid/view/MotionEvent;)Z

    move-result p0

    return p0
.end method


# virtual methods
.method public a(Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/c;)I
    .locals 1

    .line 140
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a;->ciH:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->indexOf(Ljava/lang/Object;)I

    move-result p1

    return p1
.end method

.method public a(ILcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/c;)V
    .locals 1

    if-ltz p1, :cond_2

    .line 77
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a;->ciH:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lt p1, v0, :cond_0

    goto :goto_1

    .line 80
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a;->ciH:Ljava/util/ArrayList;

    invoke-virtual {v0, p1, p2}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 81
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a;->coy:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->clear()V

    .line 82
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a;->ciH:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/c;

    .line 83
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a;->coy:Ljava/util/List;

    iget-object p2, p2, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/c;->id:Ljava/lang/String;

    invoke-interface {v0, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 85
    :cond_1
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a;->notifyDataSetChanged()V

    .line 86
    invoke-static {}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/f;->akI()Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/f;

    move-result-object p1

    iget-object p2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a;->mContext:Landroid/content/Context;

    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a;->coy:Ljava/util/List;

    invoke-virtual {p1, p2, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/f;->c(Landroid/content/Context;Ljava/util/List;)V

    return-void

    :cond_2
    :goto_1
    return-void
.end method

.method public a(Lcom/daimajia/swipe/SwipeLayout;)V
    .locals 1

    .line 145
    sget v0, Lcom/android/launcher3/ba$j;->exchange:I

    invoke-virtual {p1, v0}, Lcom/daimajia/swipe/SwipeLayout;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method public a(Lcom/daimajia/swipe/SwipeLayout;FF)V
    .locals 0

    return-void
.end method

.method public a(Lcom/daimajia/swipe/SwipeLayout;II)V
    .locals 0

    return-void
.end method

.method public a(Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a$a;)V
    .locals 0

    .line 73
    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a;->cov:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a$a;

    return-void
.end method

.method public a(Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a$c;)V
    .locals 0

    .line 186
    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a;->coA:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a$c;

    return-void
.end method

.method public a(Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a$d;I)V
    .locals 3

    .line 112
    invoke-virtual {p0, p2}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a;->lz(I)Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/c;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 114
    iget-object v1, p1, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a$d;->Ua:Landroid/widget/ImageView;

    iget v2, v0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/c;->iconResId:I

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 115
    iget-object v1, p1, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a$d;->coD:Landroid/widget/TextView;

    iget-object v0, v0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/c;->label:Ljava/lang/String;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 117
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a;->aPB:Ldef/wy;

    iget-object p1, p1, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a$d;->coB:Lcom/daimajia/swipe/SwipeLayout;

    invoke-virtual {v0, p1, p2}, Ldef/wy;->h(Landroid/view/View;I)V

    return-void
.end method

.method public akr()Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a$a;
    .locals 1

    .line 69
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a;->cov:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a$a;

    return-object v0
.end method

.method public b(Lcom/daimajia/swipe/SwipeLayout;)V
    .locals 1

    .line 150
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a;->coz:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a$b;

    if-eqz v0, :cond_0

    .line 151
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a;->coz:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a$b;

    invoke-interface {v0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a$b;->k(Landroid/view/ViewGroup;)V

    .line 153
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a;->coA:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a$c;

    if-eqz v0, :cond_1

    .line 154
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a;->coA:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a$c;

    invoke-interface {v0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a$c;->k(Landroid/view/ViewGroup;)V

    :cond_1
    return-void
.end method

.method public c(Lcom/daimajia/swipe/SwipeLayout;)V
    .locals 0

    return-void
.end method

.method public d(Lcom/daimajia/swipe/SwipeLayout;)V
    .locals 2

    .line 165
    sget v0, Lcom/android/launcher3/ba$j;->exchange:I

    invoke-virtual {p1, v0}, Lcom/daimajia/swipe/SwipeLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 166
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a;->coA:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a$c;

    if-eqz v0, :cond_0

    .line 167
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a;->coA:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a$c;

    invoke-interface {v0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a$c;->l(Landroid/view/ViewGroup;)V

    :cond_0
    return-void
.end method

.method public dM(Z)V
    .locals 3

    .line 61
    iput-boolean p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a;->cow:Z

    .line 62
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a;->Ge()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/daimajia/swipe/SwipeLayout;

    xor-int/lit8 v2, p1, 0x1

    .line 63
    invoke-virtual {v1, v2}, Lcom/daimajia/swipe/SwipeLayout;->setSwipeEnabled(Z)V

    .line 64
    sget v2, Lcom/android/launcher3/ba$j;->label:I

    invoke-virtual {v1, v2}, Lcom/daimajia/swipe/SwipeLayout;->findViewById(I)Landroid/view/View;

    move-result-object v1

    if-eqz p1, :cond_0

    const/4 v2, 0x4

    goto :goto_1

    :cond_0
    const/4 v2, 0x0

    :goto_1
    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    goto :goto_0

    :cond_1
    return-void
.end method

.method public ew(I)I
    .locals 0

    .line 127
    sget p1, Lcom/android/launcher3/ba$j;->swipe:I

    return p1
.end method

.method public getData()Ljava/util/List;
    .locals 1
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/c;",
            ">;"
        }
    .end annotation

    .line 57
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a;->ciH:Ljava/util/ArrayList;

    return-object v0
.end method

.method public getItemCount()I
    .locals 1

    const/4 v0, 0x6

    return v0
.end method

.method public getItemId(I)J
    .locals 2

    int-to-long v0, p1

    return-wide v0
.end method

.method public j(Landroid/view/ViewGroup;I)Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a$d;
    .locals 3

    .line 91
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p2

    sget v0, Lcom/android/launcher3/ba$m;->item_quick_menu_icon:I

    const/4 v1, 0x0

    .line 92
    invoke-virtual {p2, v0, p1, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p2

    .line 94
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    .line 95
    new-instance v0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a$d;

    invoke-direct {v0, p0, p2}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a$d;-><init>(Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a;Landroid/view/View;)V

    .line 96
    iget-object p2, v0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a$d;->Ua:Landroid/widget/ImageView;

    invoke-virtual {p2}, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p2

    .line 97
    iget-boolean v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a;->cox:Z

    if-eqz v1, :cond_0

    sget v1, Lcom/android/launcher3/ba$g;->quick_menu_item_image_preview_size:I

    goto :goto_0

    :cond_0
    sget v1, Lcom/android/launcher3/ba$g;->quick_menu_item_image_size:I

    :goto_0
    invoke-virtual {p1, v1}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v1

    .line 99
    iput v1, p2, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 100
    iput v1, p2, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 101
    iget-boolean p2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a;->cox:Z

    if-eqz p2, :cond_1

    sget p2, Lcom/android/launcher3/ba$g;->quick_menu_item_preview_padding_size:I

    goto :goto_1

    :cond_1
    sget p2, Lcom/android/launcher3/ba$g;->quick_menu_item_padding_size:I

    :goto_1
    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result p1

    .line 103
    iget-object p2, v0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a$d;->coC:Landroid/view/ViewGroup;

    iget-object v1, v0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a$d;->coC:Landroid/view/ViewGroup;

    invoke-virtual {v1}, Landroid/view/ViewGroup;->getPaddingLeft()I

    move-result v1

    iget-object v2, v0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a$d;->coC:Landroid/view/ViewGroup;

    .line 104
    invoke-virtual {v2}, Landroid/view/ViewGroup;->getPaddingRight()I

    move-result v2

    .line 103
    invoke-virtual {p2, v1, p1, v2, p1}, Landroid/view/ViewGroup;->setPadding(IIII)V

    .line 105
    iget-object p1, v0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a$d;->coB:Lcom/daimajia/swipe/SwipeLayout;

    new-instance p2, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/-$$Lambda$a$H6djuHEGgRFc5Yc6y0Ih6Ln-UXI;

    invoke-direct {p2, p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/-$$Lambda$a$H6djuHEGgRFc5Yc6y0Ih6Ln-UXI;-><init>(Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a;)V

    invoke-virtual {p1, p2}, Lcom/daimajia/swipe/SwipeLayout;->a(Lcom/daimajia/swipe/SwipeLayout$d;)V

    const-string p1, "QuickMenuAdapter"

    .line 106
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onCreateViewHolder: mIsPreview="

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a;->cox:Z

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method

.method public lz(I)Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/c;
    .locals 1

    if-ltz p1, :cond_0

    .line 136
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a;->ciH:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge p1, v0, :cond_0

    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a;->ciH:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/c;

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return-object p1
.end method

.method public synthetic onBindViewHolder(Landroid/support/v7/widget/RecyclerView$ViewHolder;I)V
    .locals 0

    .line 27
    check-cast p1, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a$d;

    invoke-virtual {p0, p1, p2}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a;->a(Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a$d;I)V

    return-void
.end method

.method public synthetic onCreateViewHolder(Landroid/view/ViewGroup;I)Landroid/support/v7/widget/RecyclerView$ViewHolder;
    .locals 0

    .line 27
    invoke-virtual {p0, p1, p2}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a;->j(Landroid/view/ViewGroup;I)Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a$d;

    move-result-object p1

    return-object p1
.end method

.method public setData(Ljava/util/List;)V
    .locals 1
    .param p1    # Ljava/util/List;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/c;",
            ">;)V"
        }
    .end annotation

    .line 50
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a;->ciH:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 51
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a;->ciH:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 52
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a;->notifyDataSetChanged()V

    return-void
.end method

.method public setItemOperateCallback(Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a$b;)V
    .locals 0

    .line 182
    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a;->coz:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a$b;

    return-void
.end method

.method public setPreviewState(Z)V
    .locals 0

    .line 190
    iput-boolean p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a;->cox:Z

    return-void
.end method
