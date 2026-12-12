.class public Ldef/awk;
.super Ldef/awi;
.source "CareerFragment.java"


# instance fields
.field private bYA:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Lcom/mimikko/common/config/enums/Career;",
            ">;"
        }
    .end annotation
.end field

.field bYt:Ldef/awr;

.field private final bYw:I

.field bYz:Landroid/widget/RadioGroup;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 19
    invoke-direct {p0}, Ldef/awi;-><init>()V

    const/4 v0, 0x2

    .line 21
    iput v0, p0, Ldef/awk;->bYw:I

    .line 27
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Ldef/awk;->bYA:Landroid/util/SparseArray;

    return-void
.end method

.method private ZR()V
    .locals 2

    .line 53
    iget-object v0, p0, Ldef/awk;->bYz:Landroid/widget/RadioGroup;

    new-instance v1, Ldef/-$$Lambda$awk$pIqu9AXSeNs6xUwaAVzcN7KbIVM;

    invoke-direct {v1, p0}, Ldef/-$$Lambda$awk$pIqu9AXSeNs6xUwaAVzcN7KbIVM;-><init>(Ldef/awk;)V

    invoke-virtual {v0, v1}, Landroid/widget/RadioGroup;->setOnCheckedChangeListener(Landroid/widget/RadioGroup$OnCheckedChangeListener;)V

    .line 55
    sget v0, Ldef/awf$i;->btn_career_back:I

    invoke-virtual {p0, v0}, Ldef/awk;->kg(I)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Ldef/-$$Lambda$awk$dZqvXxRPE0y9IJnGwLydi-p1NPc;

    invoke-direct {v1, p0}, Ldef/-$$Lambda$awk$dZqvXxRPE0y9IJnGwLydi-p1NPc;-><init>(Ldef/awk;)V

    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/functions/Consumer;)Lio/reactivex/disposables/Disposable;

    .line 58
    sget v0, Ldef/awf$i;->btn_career_next:I

    invoke-virtual {p0, v0}, Ldef/awk;->kg(I)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Ldef/-$$Lambda$awk$F06RypwXu0WH83obdzF5V_XaBFM;

    invoke-direct {v1, p0}, Ldef/-$$Lambda$awk$F06RypwXu0WH83obdzF5V_XaBFM;-><init>(Ldef/awk;)V

    .line 59
    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/functions/Consumer;)Lio/reactivex/disposables/Disposable;

    return-void
.end method

.method private synthetic a(Landroid/widget/RadioGroup;I)V
    .locals 0

    .line 53
    invoke-direct {p0, p2}, Ldef/awk;->kh(I)V

    return-void
.end method

.method private adj()V
    .locals 4

    const/4 v0, 0x0

    .line 72
    :goto_0
    iget-object v1, p0, Ldef/awk;->bYz:Landroid/widget/RadioGroup;

    invoke-virtual {v1}, Landroid/widget/RadioGroup;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_0

    .line 73
    iget-object v1, p0, Ldef/awk;->bYz:Landroid/widget/RadioGroup;

    invoke-virtual {v1, v0}, Landroid/widget/RadioGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/RadioButton;

    .line 74
    iget-object v2, p0, Ldef/awk;->bYA:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/widget/RadioButton;->getId()I

    move-result v1

    invoke-static {}, Lcom/mimikko/common/config/enums/Career;->values()[Lcom/mimikko/common/config/enums/Career;

    move-result-object v3

    aget-object v3, v3, v0

    invoke-virtual {v2, v1, v3}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method private synthetic as(Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 56
    iget-object p1, p0, Ldef/awk;->bYt:Ldef/awr;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Ldef/awr;->setCurrentItem(I)V

    return-void
.end method

.method private synthetic au(Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 59
    iget-object p1, p0, Ldef/awk;->bYt:Ldef/awr;

    const/4 v0, 0x3

    invoke-virtual {p1, v0}, Ldef/awr;->setCurrentItem(I)V

    return-void
.end method

.method private kh(I)V
    .locals 3
    .param p1    # I
        .annotation build Landroid/support/annotation/IdRes;
        .end annotation
    .end param

    const/4 v0, 0x0

    .line 79
    :goto_0
    iget-object v1, p0, Ldef/awk;->bYz:Landroid/widget/RadioGroup;

    invoke-virtual {v1}, Landroid/widget/RadioGroup;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_1

    .line 80
    iget-object v1, p0, Ldef/awk;->bYz:Landroid/widget/RadioGroup;

    invoke-virtual {v1, v0}, Landroid/widget/RadioGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/RadioButton;

    .line 81
    invoke-virtual {v1}, Landroid/widget/RadioButton;->getId()I

    move-result v2

    if-ne v2, p1, :cond_0

    .line 82
    iget-object p1, p0, Ldef/awk;->bYA:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/widget/RadioButton;->getId()I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/mimikko/common/config/enums/Career;

    .line 83
    iget-object v0, p0, Ldef/awk;->bYt:Ldef/awr;

    invoke-virtual {v0, p1}, Ldef/awr;->a(Lcom/mimikko/common/config/enums/Career;)V

    return-void

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public static synthetic lambda$F06RypwXu0WH83obdzF5V_XaBFM(Ldef/awk;Ljava/lang/Object;)V
    .locals 0

    invoke-direct {p0, p1}, Ldef/awk;->au(Ljava/lang/Object;)V

    return-void
.end method

.method public static synthetic lambda$dZqvXxRPE0y9IJnGwLydi-p1NPc(Ldef/awk;Ljava/lang/Object;)V
    .locals 0

    invoke-direct {p0, p1}, Ldef/awk;->as(Ljava/lang/Object;)V

    return-void
.end method

.method public static synthetic lambda$pIqu9AXSeNs6xUwaAVzcN7KbIVM(Ldef/awk;Landroid/widget/RadioGroup;I)V
    .locals 0

    invoke-direct {p0, p1, p2}, Ldef/awk;->a(Landroid/widget/RadioGroup;I)V

    return-void
.end method


# virtual methods
.method protected aV(Landroid/view/View;)V
    .locals 1

    .line 36
    invoke-super {p0, p1}, Ldef/awi;->aV(Landroid/view/View;)V

    .line 37
    invoke-virtual {p0}, Ldef/awk;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    check-cast v0, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/GuideActivity;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/GuideActivity;->adc()Ldef/awr;

    move-result-object v0

    iput-object v0, p0, Ldef/awk;->bYt:Ldef/awr;

    .line 39
    sget v0, Ldef/awf$i;->rg_group_career:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/RadioGroup;

    iput-object p1, p0, Ldef/awk;->bYz:Landroid/widget/RadioGroup;

    return-void
.end method

.method protected aW(Landroid/view/View;)V
    .locals 0

    .line 44
    invoke-super {p0, p1}, Ldef/awi;->aW(Landroid/view/View;)V

    .line 46
    invoke-direct {p0}, Ldef/awk;->adj()V

    .line 48
    invoke-direct {p0}, Ldef/awk;->ZR()V

    return-void
.end method

.method protected adg()I
    .locals 1

    .line 31
    sget v0, Ldef/awf$l;->fragment_new_career:I

    return v0
.end method

.method public setUserVisibleHint(Z)V
    .locals 1

    .line 65
    invoke-super {p0, p1}, Ldef/awi;->setUserVisibleHint(Z)V

    if-eqz p1, :cond_0

    .line 67
    iget-object p1, p0, Ldef/awk;->bYt:Ldef/awr;

    const/4 v0, 0x2

    invoke-virtual {p1, v0}, Ldef/awr;->ki(I)V

    :cond_0
    return-void
.end method
