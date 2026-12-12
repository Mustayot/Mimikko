.class public Lcom/mimikko/schedule/activity/ScheduleActivity;
.super Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;
.source "ScheduleActivity.java"

# interfaces
.implements Lcom/mimikko/schedule/adapters/ScheduleListAdapter$a;
.implements Lcom/mimikko/schedule/adapters/ScheduleTabLayoutAdapter$a;
.implements Lcom/mimikko/schedule/d$b;


# annotations
.annotation build Ldef/ff;
    path = "/schedule/main"
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "ScheduleActivity"

.field public static final dcb:Ljava/lang/String; = "has_showed_hot_area"

.field public static final dcc:I = 0x7

.field private static final dcd:I = 0x4

.field public static dcf:Ljava/util/Calendar;


# instance fields
.field private bYc:Landroid/support/v4/view/ViewPager;

.field private dce:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;",
            ">;"
        }
    .end annotation
.end field

.field private dcg:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/util/Calendar;",
            ">;"
        }
    .end annotation
.end field

.field private dch:Landroid/support/v7/widget/RecyclerView;

.field private dci:Lcom/mimikko/schedule/adapters/ScheduleTabLayoutAdapter;

.field private dcj:Landroid/support/design/widget/FloatingActionButton;

.field private dck:Landroid/widget/TextView;

.field private dcl:Landroid/widget/TextView;

.field private dcm:Landroid/widget/TextView;

.field private dcn:Ldef/bra;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/bra<",
            "Lio/requery/v;",
            ">;"
        }
    .end annotation
.end field

.field private dco:I

.field private dcp:Ljava/util/Calendar;

.field private dcq:I

.field private dcr:Landroid/support/v4/app/FragmentPagerAdapter;

.field private dcs:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/util/SparseArray<",
            "Ljava/util/Calendar;",
            ">;>;"
        }
    .end annotation
.end field

.field private dct:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Ldef/bkn;",
            ">;"
        }
    .end annotation
.end field

.field private dcu:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Lcom/mimikko/schedule/d$a;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 52
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;-><init>()V

    .line 58
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mimikko/schedule/activity/ScheduleActivity;->dce:Ljava/util/List;

    .line 61
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mimikko/schedule/activity/ScheduleActivity;->dcg:Ljava/util/List;

    .line 72
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mimikko/schedule/activity/ScheduleActivity;->dcs:Ljava/util/List;

    .line 73
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Lcom/mimikko/schedule/activity/ScheduleActivity;->dct:Landroid/util/SparseArray;

    .line 74
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Lcom/mimikko/schedule/activity/ScheduleActivity;->dcu:Landroid/util/SparseArray;

    return-void
.end method

.method static synthetic a(Lcom/mimikko/schedule/activity/ScheduleActivity;I)I
    .locals 0

    .line 52
    iput p1, p0, Lcom/mimikko/schedule/activity/ScheduleActivity;->dco:I

    return p1
.end method

.method static synthetic a(Lcom/mimikko/schedule/activity/ScheduleActivity;)Landroid/util/SparseArray;
    .locals 0

    .line 52
    iget-object p0, p0, Lcom/mimikko/schedule/activity/ScheduleActivity;->dct:Landroid/util/SparseArray;

    return-object p0
.end method

.method private synthetic aL(Landroid/view/View;)V
    .locals 0

    .line 272
    invoke-direct {p0}, Lcom/mimikko/schedule/activity/ScheduleActivity;->awN()V

    return-void
.end method

.method private synthetic aU(Landroid/view/View;)V
    .locals 0

    .line 295
    invoke-direct {p0}, Lcom/mimikko/schedule/activity/ScheduleActivity;->awM()V

    return-void
.end method

.method private awH()V
    .locals 6

    .line 120
    sget v0, Lcom/mimikko/schedule/c$i;->schedule_toolbar:I

    invoke-virtual {p0, v0}, Lcom/mimikko/schedule/activity/ScheduleActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 121
    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup$MarginLayoutParams;

    .line 122
    iget v2, v1, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    invoke-static {p0}, Ldef/bhm;->fn(Landroid/content/Context;)I

    move-result v3

    iget v4, v1, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    iget v5, v1, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    invoke-virtual {v1, v2, v3, v4, v5}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    .line 123
    invoke-virtual {v0, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 124
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x15

    if-lt v0, v1, :cond_1

    .line 125
    invoke-virtual {p0}, Lcom/mimikko/schedule/activity/ScheduleActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/high16 v1, -0x80000000

    .line 126
    invoke-virtual {v0, v1}, Landroid/view/Window;->addFlags(I)V

    .line 127
    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object v1

    invoke-virtual {v1}, Ldef/bja;->avd()Z

    move-result v1

    if-eqz v1, :cond_0

    sget v1, Lcom/mimikko/schedule/c$f;->toolbarBackgroundCustom:I

    invoke-static {p0, v1}, Landroid/support/v4/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v1

    goto :goto_0

    :cond_0
    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object v1

    invoke-virtual {v1}, Ldef/bja;->getSkinThemeColor()I

    move-result v1

    :goto_0
    invoke-virtual {v0, v1}, Landroid/view/Window;->setStatusBarColor(I)V

    :cond_1
    return-void
.end method

.method private awI()V
    .locals 5

    .line 163
    iget-object v0, p0, Lcom/mimikko/schedule/activity/ScheduleActivity;->dcs:Ljava/util/List;

    iget-object v1, p0, Lcom/mimikko/schedule/activity/ScheduleActivity;->dcp:Ljava/util/Calendar;

    invoke-static {v1}, Ldef/bkr;->j(Ljava/util/Calendar;)Landroid/util/SparseArray;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 v0, 0x1

    const/4 v1, 0x1

    :goto_0
    const/4 v2, 0x4

    if-ge v1, v2, :cond_0

    .line 166
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v2

    .line 168
    iget-object v3, p0, Lcom/mimikko/schedule/activity/ScheduleActivity;->dcs:Ljava/util/List;

    add-int/lit8 v4, v1, -0x1

    invoke-interface {v3, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/util/SparseArray;

    const/4 v4, 0x6

    invoke-virtual {v3, v4}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Calendar;

    invoke-virtual {v3}, Ljava/util/Calendar;->getTime()Ljava/util/Date;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/Calendar;->setTime(Ljava/util/Date;)V

    .line 169
    invoke-virtual {v2, v4}, Ljava/util/Calendar;->get(I)I

    move-result v3

    add-int/2addr v3, v0

    invoke-virtual {v2, v4, v3}, Ljava/util/Calendar;->set(II)V

    .line 170
    iget-object v3, p0, Lcom/mimikko/schedule/activity/ScheduleActivity;->dcs:Ljava/util/List;

    invoke-static {v2}, Ldef/bkr;->j(Ljava/util/Calendar;)Landroid/util/SparseArray;

    move-result-object v2

    invoke-interface {v3, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 172
    :cond_0
    new-instance v0, Lcom/mimikko/schedule/adapters/ScheduleTabLayoutAdapter;

    iget-object v1, p0, Lcom/mimikko/schedule/activity/ScheduleActivity;->dcs:Ljava/util/List;

    iget-object v2, p0, Lcom/mimikko/schedule/activity/ScheduleActivity;->dce:Ljava/util/List;

    invoke-direct {v0, p0, v1, v2}, Lcom/mimikko/schedule/adapters/ScheduleTabLayoutAdapter;-><init>(Landroid/content/Context;Ljava/util/List;Ljava/util/List;)V

    iput-object v0, p0, Lcom/mimikko/schedule/activity/ScheduleActivity;->dci:Lcom/mimikko/schedule/adapters/ScheduleTabLayoutAdapter;

    .line 173
    iget-object v0, p0, Lcom/mimikko/schedule/activity/ScheduleActivity;->dci:Lcom/mimikko/schedule/adapters/ScheduleTabLayoutAdapter;

    invoke-virtual {v0, p0}, Lcom/mimikko/schedule/adapters/ScheduleTabLayoutAdapter;->a(Lcom/mimikko/schedule/adapters/ScheduleTabLayoutAdapter$a;)V

    .line 174
    iget-object v0, p0, Lcom/mimikko/schedule/activity/ScheduleActivity;->dch:Landroid/support/v7/widget/RecyclerView;

    iget-object v1, p0, Lcom/mimikko/schedule/activity/ScheduleActivity;->dci:Lcom/mimikko/schedule/adapters/ScheduleTabLayoutAdapter;

    invoke-virtual {v0, v1}, Landroid/support/v7/widget/RecyclerView;->setAdapter(Landroid/support/v7/widget/RecyclerView$Adapter;)V

    .line 175
    iget-object v0, p0, Lcom/mimikko/schedule/activity/ScheduleActivity;->dch:Landroid/support/v7/widget/RecyclerView;

    new-instance v1, Landroid/support/v7/widget/LinearLayoutManager;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2, v2}, Landroid/support/v7/widget/LinearLayoutManager;-><init>(Landroid/content/Context;IZ)V

    invoke-virtual {v0, v1}, Landroid/support/v7/widget/RecyclerView;->setLayoutManager(Landroid/support/v7/widget/RecyclerView$LayoutManager;)V

    return-void
.end method

.method private awJ()V
    .locals 3

    .line 180
    new-instance v0, Lcom/mimikko/schedule/activity/ScheduleActivity$1;

    invoke-virtual {p0}, Lcom/mimikko/schedule/activity/ScheduleActivity;->getSupportFragmentManager()Landroid/support/v4/app/FragmentManager;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lcom/mimikko/schedule/activity/ScheduleActivity$1;-><init>(Lcom/mimikko/schedule/activity/ScheduleActivity;Landroid/support/v4/app/FragmentManager;)V

    iput-object v0, p0, Lcom/mimikko/schedule/activity/ScheduleActivity;->dcr:Landroid/support/v4/app/FragmentPagerAdapter;

    .line 200
    iget-object v0, p0, Lcom/mimikko/schedule/activity/ScheduleActivity;->bYc:Landroid/support/v4/view/ViewPager;

    iget-object v1, p0, Lcom/mimikko/schedule/activity/ScheduleActivity;->dcr:Landroid/support/v4/app/FragmentPagerAdapter;

    invoke-virtual {v0, v1}, Landroid/support/v4/view/ViewPager;->setAdapter(Landroid/support/v4/view/PagerAdapter;)V

    .line 202
    iget-object v0, p0, Lcom/mimikko/schedule/activity/ScheduleActivity;->bYc:Landroid/support/v4/view/ViewPager;

    iget-object v1, p0, Lcom/mimikko/schedule/activity/ScheduleActivity;->dcp:Ljava/util/Calendar;

    const/4 v2, 0x7

    invoke-virtual {v1, v2}, Ljava/util/Calendar;->get(I)I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {v0, v1}, Landroid/support/v4/view/ViewPager;->setCurrentItem(I)V

    .line 203
    iget-object v0, p0, Lcom/mimikko/schedule/activity/ScheduleActivity;->dcp:Ljava/util/Calendar;

    invoke-virtual {v0, v2}, Ljava/util/Calendar;->get(I)I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lcom/mimikko/schedule/activity/ScheduleActivity;->dcq:I

    return-void
.end method

.method private awK()V
    .locals 3

    .line 208
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Calendar;->getInstance(Ljava/util/Locale;)Ljava/util/Calendar;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/schedule/activity/ScheduleActivity;->dcp:Ljava/util/Calendar;

    .line 209
    iget-object v0, p0, Lcom/mimikko/schedule/activity/ScheduleActivity;->dcp:Ljava/util/Calendar;

    const/4 v1, 0x0

    const/16 v2, 0xb

    invoke-virtual {v0, v2, v1}, Ljava/util/Calendar;->set(II)V

    .line 210
    iget-object v0, p0, Lcom/mimikko/schedule/activity/ScheduleActivity;->dcp:Ljava/util/Calendar;

    const/16 v2, 0xc

    invoke-virtual {v0, v2, v1}, Ljava/util/Calendar;->set(II)V

    .line 211
    iget-object v0, p0, Lcom/mimikko/schedule/activity/ScheduleActivity;->dcp:Ljava/util/Calendar;

    const/16 v2, 0xd

    invoke-virtual {v0, v2, v1}, Ljava/util/Calendar;->set(II)V

    .line 212
    iget-object v0, p0, Lcom/mimikko/schedule/activity/ScheduleActivity;->dcp:Ljava/util/Calendar;

    const/16 v2, 0xe

    invoke-virtual {v0, v2, v1}, Ljava/util/Calendar;->set(II)V

    return-void
.end method

.method private awL()V
    .locals 3

    .line 219
    iget-object v0, p0, Lcom/mimikko/schedule/activity/ScheduleActivity;->dcn:Ldef/bra;

    const-class v1, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;

    const/4 v2, 0x0

    new-array v2, v2, [Lio/requery/meta/n;

    invoke-virtual {v0, v1, v2}, Ldef/bra;->a(Ljava/lang/Class;[Lio/requery/meta/n;)Lio/requery/query/aq;

    move-result-object v0

    invoke-interface {v0}, Lio/requery/query/aq;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldef/brc;

    invoke-virtual {v0}, Ldef/brc;->aJl()Lio/reactivex/Observable;

    move-result-object v0

    .line 220
    invoke-static {}, Ldef/bkr;->axh()Ljava/util/Comparator;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->sorted(Ljava/util/Comparator;)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Lcom/mimikko/schedule/activity/ScheduleActivity$2;

    invoke-direct {v1, p0}, Lcom/mimikko/schedule/activity/ScheduleActivity$2;-><init>(Lcom/mimikko/schedule/activity/ScheduleActivity;)V

    .line 221
    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/Observer;)V

    return-void
.end method

.method private awM()V
    .locals 2

    .line 315
    sget-object v0, Lcom/mimikko/schedule/activity/ScheduleActivity;->dcf:Ljava/util/Calendar;

    iget-object v1, p0, Lcom/mimikko/schedule/activity/ScheduleActivity;->dcp:Ljava/util/Calendar;

    invoke-static {v0, v1}, Ldef/bkr;->f(Ljava/util/Calendar;Ljava/util/Calendar;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 318
    :cond_0
    sget-object v0, Lcom/mimikko/schedule/activity/ScheduleActivity;->dcf:Ljava/util/Calendar;

    iget-object v1, p0, Lcom/mimikko/schedule/activity/ScheduleActivity;->dcp:Ljava/util/Calendar;

    invoke-virtual {v1}, Ljava/util/Calendar;->getTime()Ljava/util/Date;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/Calendar;->setTime(Ljava/util/Date;)V

    .line 319
    sget-object v0, Lcom/mimikko/schedule/activity/ScheduleActivity;->dcf:Ljava/util/Calendar;

    invoke-direct {p0, v0}, Lcom/mimikko/schedule/activity/ScheduleActivity;->g(Ljava/util/Calendar;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/mimikko/schedule/activity/ScheduleActivity;->ot(I)V

    return-void
.end method

.method private awN()V
    .locals 2

    .line 323
    invoke-static {}, Ldef/atr;->XL()Ldef/atr;

    move-result-object v0

    const-string v1, "/schedule/newtask"

    invoke-virtual {v0, v1}, Ldef/atr;->eA(Ljava/lang/String;)Ldef/att;

    move-result-object v0

    .line 324
    invoke-virtual {v0, p0}, Ldef/att;->cn(Landroid/content/Context;)V

    return-void
.end method

.method static synthetic b(Lcom/mimikko/schedule/activity/ScheduleActivity;)Ljava/util/List;
    .locals 0

    .line 52
    iget-object p0, p0, Lcom/mimikko/schedule/activity/ScheduleActivity;->dce:Ljava/util/List;

    return-object p0
.end method

.method private synthetic bI(Landroid/view/View;)V
    .locals 1

    .line 266
    iget-object p1, p0, Lcom/mimikko/schedule/activity/ScheduleActivity;->dct:Landroid/util/SparseArray;

    iget-object v0, p0, Lcom/mimikko/schedule/activity/ScheduleActivity;->bYc:Landroid/support/v4/view/ViewPager;

    invoke-virtual {v0}, Landroid/support/v4/view/ViewPager;->getCurrentItem()I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ldef/bkn;

    .line 267
    invoke-virtual {p1}, Ldef/bkn;->Gc()V

    .line 268
    invoke-virtual {p0}, Lcom/mimikko/schedule/activity/ScheduleActivity;->finish()V

    return-void
.end method

.method static synthetic c(Lcom/mimikko/schedule/activity/ScheduleActivity;)I
    .locals 0

    .line 52
    iget p0, p0, Lcom/mimikko/schedule/activity/ScheduleActivity;->dcq:I

    return p0
.end method

.method static synthetic d(Lcom/mimikko/schedule/activity/ScheduleActivity;)Lcom/mimikko/schedule/adapters/ScheduleTabLayoutAdapter;
    .locals 0

    .line 52
    iget-object p0, p0, Lcom/mimikko/schedule/activity/ScheduleActivity;->dci:Lcom/mimikko/schedule/adapters/ScheduleTabLayoutAdapter;

    return-object p0
.end method

.method private g(Ljava/util/Calendar;)I
    .locals 7

    .line 251
    iget-object v0, p0, Lcom/mimikko/schedule/activity/ScheduleActivity;->dcp:Ljava/util/Calendar;

    const/4 v1, 0x7

    invoke-virtual {v0, v1}, Ljava/util/Calendar;->get(I)I

    move-result v0

    .line 252
    invoke-virtual {p1}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v2

    iget-object v4, p0, Lcom/mimikko/schedule/activity/ScheduleActivity;->dcp:Ljava/util/Calendar;

    invoke-virtual {v4}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v4

    cmp-long v6, v2, v4

    if-lez v6, :cond_0

    .line 253
    iget-object v1, p0, Lcom/mimikko/schedule/activity/ScheduleActivity;->dcp:Ljava/util/Calendar;

    invoke-static {p1, v1}, Ldef/bgs;->b(Ljava/util/Calendar;Ljava/util/Calendar;)I

    move-result p1

    add-int/2addr p1, v0

    add-int/lit8 p1, p1, -0x1

    goto :goto_0

    .line 256
    :cond_0
    invoke-virtual {p1, v1}, Ljava/util/Calendar;->get(I)I

    move-result p1

    add-int/lit8 p1, p1, -0x1

    :goto_0
    return p1
.end method

.method public static synthetic lambda$BLWRlbHFf1ZzHDOVQvJraBSxblU(Lcom/mimikko/schedule/activity/ScheduleActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/schedule/activity/ScheduleActivity;->aU(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic lambda$Dvr_X9fXkSqZj0Str4qcbsOfiJc(Lcom/mimikko/schedule/activity/ScheduleActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/schedule/activity/ScheduleActivity;->aL(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic lambda$GJaNisZ0AbpDkCzff8yPopY-Hio(Lcom/mimikko/schedule/activity/ScheduleActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/schedule/activity/ScheduleActivity;->bI(Landroid/view/View;)V

    return-void
.end method


# virtual methods
.method public a(Lcom/mimikko/schedule/d$a;I)V
    .locals 1

    .line 328
    iget-object v0, p0, Lcom/mimikko/schedule/activity/ScheduleActivity;->dcu:Landroid/util/SparseArray;

    invoke-virtual {v0, p2, p1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    return-void
.end method

.method protected abX()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public abY()V
    .locals 4

    .line 99
    invoke-super {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;->abY()V

    .line 101
    invoke-direct {p0}, Lcom/mimikko/schedule/activity/ScheduleActivity;->awH()V

    const-string v0, "has_showed_hot_area"

    .line 103
    sget v1, Lcom/mimikko/schedule/c$i;->activity_main:I

    sget v2, Lcom/mimikko/schedule/c$h;->schedule_hot_area_bg:I

    sget v3, Lcom/mimikko/schedule/c$f;->toolbarBackgroundCustom:I

    invoke-static {p0, v0, v1, v2, v3}, Ldef/bkr;->a(Landroid/app/Activity;Ljava/lang/String;III)V

    .line 105
    sget v0, Lcom/mimikko/schedule/c$i;->schedule_year_and_month:I

    invoke-virtual {p0, v0}, Lcom/mimikko/schedule/activity/ScheduleActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/mimikko/schedule/activity/ScheduleActivity;->dcl:Landroid/widget/TextView;

    .line 106
    sget v0, Lcom/mimikko/schedule/c$i;->schedule_day:I

    invoke-virtual {p0, v0}, Lcom/mimikko/schedule/activity/ScheduleActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/mimikko/schedule/activity/ScheduleActivity;->dck:Landroid/widget/TextView;

    .line 107
    sget v0, Lcom/mimikko/schedule/c$i;->schedule_week_day:I

    invoke-virtual {p0, v0}, Lcom/mimikko/schedule/activity/ScheduleActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/mimikko/schedule/activity/ScheduleActivity;->dcm:Landroid/widget/TextView;

    .line 108
    sget v0, Lcom/mimikko/schedule/c$i;->schedule_fab:I

    invoke-virtual {p0, v0}, Lcom/mimikko/schedule/activity/ScheduleActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/support/design/widget/FloatingActionButton;

    iput-object v0, p0, Lcom/mimikko/schedule/activity/ScheduleActivity;->dcj:Landroid/support/design/widget/FloatingActionButton;

    .line 109
    sget v0, Lcom/mimikko/schedule/c$i;->rcv_tab_layout:I

    invoke-virtual {p0, v0}, Lcom/mimikko/schedule/activity/ScheduleActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/support/v7/widget/RecyclerView;

    iput-object v0, p0, Lcom/mimikko/schedule/activity/ScheduleActivity;->dch:Landroid/support/v7/widget/RecyclerView;

    .line 110
    iget-object v0, p0, Lcom/mimikko/schedule/activity/ScheduleActivity;->dch:Landroid/support/v7/widget/RecyclerView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/support/v7/widget/RecyclerView;->setItemAnimator(Landroid/support/v7/widget/RecyclerView$ItemAnimator;)V

    .line 111
    iget-object v0, p0, Lcom/mimikko/schedule/activity/ScheduleActivity;->dch:Landroid/support/v7/widget/RecyclerView;

    new-instance v1, Landroid/support/v7/widget/LinearLayoutManager;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2, v2}, Landroid/support/v7/widget/LinearLayoutManager;-><init>(Landroid/content/Context;IZ)V

    invoke-virtual {v0, v1}, Landroid/support/v7/widget/RecyclerView;->setLayoutManager(Landroid/support/v7/widget/RecyclerView$LayoutManager;)V

    .line 112
    sget v0, Lcom/mimikko/schedule/c$i;->viewPager:I

    invoke-virtual {p0, v0}, Lcom/mimikko/schedule/activity/ScheduleActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/support/v4/view/ViewPager;

    iput-object v0, p0, Lcom/mimikko/schedule/activity/ScheduleActivity;->bYc:Landroid/support/v4/view/ViewPager;

    return-void
.end method

.method public aca()V
    .locals 2

    .line 142
    invoke-direct {p0}, Lcom/mimikko/schedule/activity/ScheduleActivity;->awK()V

    .line 143
    invoke-static {p0}, Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils;->getScheduleDataStore(Landroid/content/Context;)Ldef/bra;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/schedule/activity/ScheduleActivity;->dcn:Ldef/bra;

    .line 145
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    sput-object v0, Lcom/mimikko/schedule/activity/ScheduleActivity;->dcf:Ljava/util/Calendar;

    .line 146
    sget-object v0, Lcom/mimikko/schedule/activity/ScheduleActivity;->dcf:Ljava/util/Calendar;

    iget-object v1, p0, Lcom/mimikko/schedule/activity/ScheduleActivity;->dcp:Ljava/util/Calendar;

    invoke-virtual {v1}, Ljava/util/Calendar;->getTime()Ljava/util/Date;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/Calendar;->setTime(Ljava/util/Date;)V

    .line 147
    sget-object v0, Lcom/mimikko/schedule/activity/ScheduleActivity;->dcf:Ljava/util/Calendar;

    const/16 v1, 0x1c

    invoke-static {v0, v1}, Ldef/bkr;->a(Ljava/util/Calendar;I)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/schedule/activity/ScheduleActivity;->dcg:Ljava/util/List;

    .line 149
    invoke-direct {p0}, Lcom/mimikko/schedule/activity/ScheduleActivity;->awL()V

    .line 151
    invoke-direct {p0}, Lcom/mimikko/schedule/activity/ScheduleActivity;->awJ()V

    .line 153
    invoke-direct {p0}, Lcom/mimikko/schedule/activity/ScheduleActivity;->awI()V

    .line 155
    new-instance v0, Landroid/support/v7/widget/PagerSnapHelper;

    invoke-direct {v0}, Landroid/support/v7/widget/PagerSnapHelper;-><init>()V

    .line 156
    iget-object v1, p0, Lcom/mimikko/schedule/activity/ScheduleActivity;->dch:Landroid/support/v7/widget/RecyclerView;

    invoke-virtual {v0, v1}, Landroid/support/v7/widget/PagerSnapHelper;->attachToRecyclerView(Landroid/support/v7/widget/RecyclerView;)V

    .line 158
    sget-object v0, Lcom/mimikko/schedule/activity/ScheduleActivity;->dcf:Ljava/util/Calendar;

    invoke-direct {p0, v0}, Lcom/mimikko/schedule/activity/ScheduleActivity;->g(Ljava/util/Calendar;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/mimikko/schedule/activity/ScheduleActivity;->ot(I)V

    return-void
.end method

.method public acf()V
    .locals 2

    .line 264
    invoke-super {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;->acf()V

    .line 265
    sget v0, Lcom/mimikko/schedule/c$i;->schedule_go_back_to_list:I

    invoke-virtual {p0, v0}, Lcom/mimikko/schedule/activity/ScheduleActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcom/mimikko/schedule/activity/-$$Lambda$ScheduleActivity$GJaNisZ0AbpDkCzff8yPopY-Hio;

    invoke-direct {v1, p0}, Lcom/mimikko/schedule/activity/-$$Lambda$ScheduleActivity$GJaNisZ0AbpDkCzff8yPopY-Hio;-><init>(Lcom/mimikko/schedule/activity/ScheduleActivity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 272
    iget-object v0, p0, Lcom/mimikko/schedule/activity/ScheduleActivity;->dcj:Landroid/support/design/widget/FloatingActionButton;

    new-instance v1, Lcom/mimikko/schedule/activity/-$$Lambda$ScheduleActivity$Dvr_X9fXkSqZj0Str4qcbsOfiJc;

    invoke-direct {v1, p0}, Lcom/mimikko/schedule/activity/-$$Lambda$ScheduleActivity$Dvr_X9fXkSqZj0Str4qcbsOfiJc;-><init>(Lcom/mimikko/schedule/activity/ScheduleActivity;)V

    invoke-virtual {v0, v1}, Landroid/support/design/widget/FloatingActionButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 274
    iget-object v0, p0, Lcom/mimikko/schedule/activity/ScheduleActivity;->bYc:Landroid/support/v4/view/ViewPager;

    new-instance v1, Lcom/mimikko/schedule/activity/ScheduleActivity$3;

    invoke-direct {v1, p0}, Lcom/mimikko/schedule/activity/ScheduleActivity$3;-><init>(Lcom/mimikko/schedule/activity/ScheduleActivity;)V

    invoke-virtual {v0, v1}, Landroid/support/v4/view/ViewPager;->addOnPageChangeListener(Landroid/support/v4/view/ViewPager$OnPageChangeListener;)V

    .line 295
    sget v0, Lcom/mimikko/schedule/c$i;->schedule_hot_key:I

    invoke-virtual {p0, v0}, Lcom/mimikko/schedule/activity/ScheduleActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcom/mimikko/schedule/activity/-$$Lambda$ScheduleActivity$BLWRlbHFf1ZzHDOVQvJraBSxblU;

    invoke-direct {v1, p0}, Lcom/mimikko/schedule/activity/-$$Lambda$ScheduleActivity$BLWRlbHFf1ZzHDOVQvJraBSxblU;-><init>(Lcom/mimikko/schedule/activity/ScheduleActivity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 297
    iget-object v0, p0, Lcom/mimikko/schedule/activity/ScheduleActivity;->dch:Landroid/support/v7/widget/RecyclerView;

    new-instance v1, Lcom/mimikko/schedule/activity/ScheduleActivity$4;

    invoke-direct {v1, p0}, Lcom/mimikko/schedule/activity/ScheduleActivity$4;-><init>(Lcom/mimikko/schedule/activity/ScheduleActivity;)V

    invoke-virtual {v0, v1}, Landroid/support/v7/widget/RecyclerView;->addOnScrollListener(Landroid/support/v7/widget/RecyclerView$OnScrollListener;)V

    return-void
.end method

.method public aoW()V
    .locals 4

    const/4 v0, 0x0

    .line 340
    :goto_0
    iget-object v1, p0, Lcom/mimikko/schedule/activity/ScheduleActivity;->dcu:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v1

    if-ge v0, v1, :cond_0

    .line 341
    iget-object v1, p0, Lcom/mimikko/schedule/activity/ScheduleActivity;->dcu:Landroid/util/SparseArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v1

    .line 342
    iget-object v2, p0, Lcom/mimikko/schedule/activity/ScheduleActivity;->dcu:Landroid/util/SparseArray;

    invoke-virtual {v2, v1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/mimikko/schedule/d$a;

    iget-object v3, p0, Lcom/mimikko/schedule/activity/ScheduleActivity;->dcg:Ljava/util/List;

    invoke-interface {v3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Calendar;

    iget-object v3, p0, Lcom/mimikko/schedule/activity/ScheduleActivity;->dce:Ljava/util/List;

    invoke-static {v1, v3}, Ldef/bkr;->a(Ljava/util/Calendar;Ljava/util/List;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v2, v1}, Lcom/mimikko/schedule/d$a;->bl(Ljava/util/List;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public awG()V
    .locals 0

    .line 82
    invoke-direct {p0}, Lcom/mimikko/schedule/activity/ScheduleActivity;->awL()V

    .line 83
    invoke-virtual {p0}, Lcom/mimikko/schedule/activity/ScheduleActivity;->aoW()V

    return-void
.end method

.method public awO()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/util/SparseArray<",
            "Ljava/util/Calendar;",
            ">;>;"
        }
    .end annotation

    .line 370
    iget-object v0, p0, Lcom/mimikko/schedule/activity/ScheduleActivity;->dcs:Ljava/util/List;

    return-object v0
.end method

.method public b(Lcom/mimikko/schedule/d$a;I)V
    .locals 0

    .line 332
    iget-object p1, p0, Lcom/mimikko/schedule/activity/ScheduleActivity;->dcu:Landroid/util/SparseArray;

    invoke-virtual {p1, p2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 333
    iget-object p1, p0, Lcom/mimikko/schedule/activity/ScheduleActivity;->dcu:Landroid/util/SparseArray;

    invoke-virtual {p1, p2}, Landroid/util/SparseArray;->remove(I)V

    :cond_0
    return-void
.end method

.method protected getLayoutId()I
    .locals 1

    .line 89
    sget v0, Lcom/mimikko/schedule/c$l;->activity_schedule:I

    return v0
.end method

.method public h(Ljava/util/Calendar;)V
    .locals 2

    .line 348
    sget-object v0, Lcom/mimikko/schedule/activity/ScheduleActivity;->dcf:Ljava/util/Calendar;

    invoke-virtual {p1}, Ljava/util/Calendar;->getTime()Ljava/util/Date;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/Calendar;->setTime(Ljava/util/Date;)V

    .line 349
    invoke-direct {p0, p1}, Lcom/mimikko/schedule/activity/ScheduleActivity;->g(Ljava/util/Calendar;)I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/mimikko/schedule/activity/ScheduleActivity;->ot(I)V

    return-void
.end method

.method protected o(IIII)V
    .locals 0

    .line 133
    invoke-super {p0, p1, p2, p3, p4}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;->o(IIII)V

    .line 134
    iget-object p2, p0, Lcom/mimikko/schedule/activity/ScheduleActivity;->dcj:Landroid/support/design/widget/FloatingActionButton;

    invoke-static {p1}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/support/design/widget/FloatingActionButton;->setBackgroundTintList(Landroid/content/res/ColorStateList;)V

    .line 135
    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object p1

    invoke-virtual {p1}, Ldef/bja;->avd()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 136
    sget p1, Lcom/mimikko/schedule/c$i;->schedule_toolbar:I

    invoke-virtual {p0, p1}, Lcom/mimikko/schedule/activity/ScheduleActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    sget p2, Lcom/mimikko/schedule/c$f;->toolbarBackgroundCustom:I

    invoke-static {p0, p2}, Landroid/support/v4/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/view/View;->setBackgroundColor(I)V

    :cond_0
    return-void
.end method

.method public ot(I)V
    .locals 7

    .line 354
    sget-object v0, Ljava/util/Locale;->CHINA:Ljava/util/Locale;

    const-string v1, "%d,%s\u6708"

    const/4 v2, 0x2

    new-array v3, v2, [Ljava/lang/Object;

    sget-object v4, Lcom/mimikko/schedule/activity/ScheduleActivity;->dcf:Ljava/util/Calendar;

    const/4 v5, 0x1

    invoke-virtual {v4, v5}, Ljava/util/Calendar;->get(I)I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const/4 v6, 0x0

    aput-object v4, v3, v6

    sget-object v4, Lcom/mimikko/schedule/activity/ScheduleActivity;->dcf:Ljava/util/Calendar;

    invoke-virtual {v4, v2}, Ljava/util/Calendar;->get(I)I

    move-result v2

    add-int/2addr v2, v5

    invoke-static {v2}, Ldef/bkr;->oB(I)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v3, v5

    invoke-static {v0, v1, v3}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 355
    iget-object v1, p0, Lcom/mimikko/schedule/activity/ScheduleActivity;->dcl:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 356
    iget-object v0, p0, Lcom/mimikko/schedule/activity/ScheduleActivity;->dck:Landroid/widget/TextView;

    sget-object v1, Lcom/mimikko/schedule/activity/ScheduleActivity;->dcf:Ljava/util/Calendar;

    const/4 v2, 0x5

    invoke-virtual {v1, v2}, Ljava/util/Calendar;->get(I)I

    move-result v1

    invoke-static {v1}, Ldef/bkr;->oB(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 357
    iget-object v0, p0, Lcom/mimikko/schedule/activity/ScheduleActivity;->dcm:Landroid/widget/TextView;

    sget-object v1, Lcom/mimikko/schedule/activity/ScheduleActivity;->dcf:Ljava/util/Calendar;

    invoke-static {v1}, Ldef/bkr;->m(Ljava/util/Calendar;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 358
    div-int/lit8 v0, p1, 0x7

    .line 360
    iget v1, p0, Lcom/mimikko/schedule/activity/ScheduleActivity;->dco:I

    if-eq v0, v1, :cond_0

    .line 361
    iput v0, p0, Lcom/mimikko/schedule/activity/ScheduleActivity;->dco:I

    .line 362
    iget-object v1, p0, Lcom/mimikko/schedule/activity/ScheduleActivity;->dch:Landroid/support/v7/widget/RecyclerView;

    invoke-virtual {v1, v0}, Landroid/support/v7/widget/RecyclerView;->scrollToPosition(I)V

    .line 364
    :cond_0
    iput p1, p0, Lcom/mimikko/schedule/activity/ScheduleActivity;->dcq:I

    .line 365
    iget-object v0, p0, Lcom/mimikko/schedule/activity/ScheduleActivity;->dci:Lcom/mimikko/schedule/adapters/ScheduleTabLayoutAdapter;

    invoke-virtual {v0}, Lcom/mimikko/schedule/adapters/ScheduleTabLayoutAdapter;->notifyDataSetChanged()V

    .line 366
    iget-object v0, p0, Lcom/mimikko/schedule/activity/ScheduleActivity;->bYc:Landroid/support/v4/view/ViewPager;

    invoke-virtual {v0, p1}, Landroid/support/v4/view/ViewPager;->setCurrentItem(I)V

    return-void
.end method
