.class public Lcom/mimikko/user/function/feedback/replenish/FeedbackRelenishActivity;
.super Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/MvpActivity;
.source "FeedbackRelenishActivity.java"

# interfaces
.implements Lcom/mimikko/user/function/feedback/replenish/a$b;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimikko/user/function/feedback/replenish/FeedbackRelenishActivity$a;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/MvpActivity<",
        "Lcom/mimikko/user/function/feedback/replenish/a$a;",
        ">;",
        "Lcom/mimikko/user/function/feedback/replenish/a$b;"
    }
.end annotation

.annotation build Ldef/ff;
    eV = 0x1
    path = "/user/feedback_relenish"
.end annotation


# static fields
.field private static final aKa:I = 0x1f4


# instance fields
.field private bXI:Landroid/app/Dialog;

.field private dmU:Landroid/widget/EditText;

.field dnE:I
    .annotation build Ldef/fc;
        name = "feebback_issue_id"
    .end annotation
.end field

.field private dnU:Landroid/widget/TextView;

.field private dnV:Landroid/widget/TextView;

.field private dof:Landroid/support/v7/widget/RecyclerView;

.field private doh:Landroid/widget/Button;

.field private doj:Lcom/mimikko/user/function/feedback/edit/FeedbackAnnexAdapter;

.field private dok:Landroid/widget/TextView;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 33
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/MvpActivity;-><init>()V

    return-void
.end method

.method private a(Landroid/widget/EditText;)Z
    .locals 4

    .line 223
    invoke-virtual {p1}, Landroid/widget/EditText;->getScrollY()I

    move-result v0

    .line 225
    invoke-virtual {p1}, Landroid/widget/EditText;->getLayout()Landroid/text/Layout;

    move-result-object v1

    invoke-virtual {v1}, Landroid/text/Layout;->getHeight()I

    move-result v1

    .line 227
    invoke-virtual {p1}, Landroid/widget/EditText;->getHeight()I

    move-result v2

    invoke-virtual {p1}, Landroid/widget/EditText;->getCompoundPaddingTop()I

    move-result v3

    sub-int/2addr v2, v3

    invoke-virtual {p1}, Landroid/widget/EditText;->getCompoundPaddingBottom()I

    move-result p1

    sub-int/2addr v2, p1

    sub-int/2addr v1, v2

    const/4 p1, 0x0

    if-nez v1, :cond_0

    return p1

    :cond_0
    const/4 v2, 0x1

    if-gtz v0, :cond_1

    sub-int/2addr v1, v2

    if-ge v0, v1, :cond_2

    :cond_1
    const/4 p1, 0x1

    :cond_2
    return p1
.end method

.method private synthetic aU(Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 109
    invoke-direct {p0}, Lcom/mimikko/user/function/feedback/replenish/FeedbackRelenishActivity;->asy()V

    return-void
.end method

.method private asy()V
    .locals 3

    .line 217
    iget-object v0, p0, Lcom/mimikko/user/function/feedback/replenish/FeedbackRelenishActivity;->dmU:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 218
    iget-object v1, p0, Lcom/mimikko/user/function/feedback/replenish/FeedbackRelenishActivity;->cYO:Ldef/bih;

    check-cast v1, Lcom/mimikko/user/function/feedback/replenish/a$a;

    iget v2, p0, Lcom/mimikko/user/function/feedback/replenish/FeedbackRelenishActivity;->dnE:I

    invoke-interface {v1, v0, v2}, Lcom/mimikko/user/function/feedback/replenish/a$a;->H(Ljava/lang/String;I)V

    return-void
.end method

.method private synthetic c(ZLandroid/content/DialogInterface;I)V
    .locals 0

    if-eqz p1, :cond_0

    const/4 p1, -0x1

    .line 179
    invoke-virtual {p0, p1}, Lcom/mimikko/user/function/feedback/replenish/FeedbackRelenishActivity;->setResult(I)V

    .line 180
    invoke-virtual {p0}, Lcom/mimikko/user/function/feedback/replenish/FeedbackRelenishActivity;->finish()V

    goto :goto_0

    .line 182
    :cond_0
    invoke-interface {p2}, Landroid/content/DialogInterface;->dismiss()V

    :goto_0
    return-void
.end method

.method private synthetic c(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 3

    .line 89
    iget-object v0, p0, Lcom/mimikko/user/function/feedback/replenish/FeedbackRelenishActivity;->dmU:Landroid/widget/EditText;

    const/4 v1, 0x0

    if-ne p1, v0, :cond_0

    iget-object v0, p0, Lcom/mimikko/user/function/feedback/replenish/FeedbackRelenishActivity;->dmU:Landroid/widget/EditText;

    invoke-direct {p0, v0}, Lcom/mimikko/user/function/feedback/replenish/FeedbackRelenishActivity;->a(Landroid/widget/EditText;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 90
    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    const/4 v2, 0x1

    invoke-interface {v0, v2}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    .line 91
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result p2

    if-ne p2, v2, :cond_0

    .line 92
    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    invoke-interface {p1, v1}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    :cond_0
    return v1
.end method

.method private synthetic j(Lcom/chad/library/adapter/base/BaseQuickAdapter;Landroid/view/View;I)V
    .locals 0

    .line 99
    iget-object p2, p0, Lcom/mimikko/user/function/feedback/replenish/FeedbackRelenishActivity;->cYO:Ldef/bih;

    check-cast p2, Lcom/mimikko/user/function/feedback/replenish/a$a;

    invoke-virtual {p1}, Lcom/chad/library/adapter/base/BaseQuickAdapter;->getData()Ljava/util/List;

    move-result-object p1

    invoke-interface {p2, p1, p3}, Lcom/mimikko/user/function/feedback/replenish/a$a;->p(Ljava/util/List;I)V

    return-void
.end method

.method public static synthetic lambda$-mLv4ufARr-9eL6t40U0dtPQXzc(Lcom/mimikko/user/function/feedback/replenish/FeedbackRelenishActivity;Lcom/chad/library/adapter/base/BaseQuickAdapter;Landroid/view/View;I)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/mimikko/user/function/feedback/replenish/FeedbackRelenishActivity;->p(Lcom/chad/library/adapter/base/BaseQuickAdapter;Landroid/view/View;I)V

    return-void
.end method

.method public static synthetic lambda$GWGSeiHb8mdI4CE_Ak32Q-2MRGE(Lcom/mimikko/user/function/feedback/replenish/FeedbackRelenishActivity;Ljava/lang/Object;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/user/function/feedback/replenish/FeedbackRelenishActivity;->aU(Ljava/lang/Object;)V

    return-void
.end method

.method public static synthetic lambda$V6iKclGiA43HQy0-bktTKCP7QHI(Lcom/mimikko/user/function/feedback/replenish/FeedbackRelenishActivity;Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/mimikko/user/function/feedback/replenish/FeedbackRelenishActivity;->c(Landroid/view/View;Landroid/view/MotionEvent;)Z

    move-result p0

    return p0
.end method

.method public static synthetic lambda$XttYEs34uIbRG0BF5SbAxt_di1g(Lcom/mimikko/user/function/feedback/replenish/FeedbackRelenishActivity;ZLandroid/content/DialogInterface;I)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/mimikko/user/function/feedback/replenish/FeedbackRelenishActivity;->c(ZLandroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic lambda$gSouWh_22vg6_UGPuBE4YuhK5l4(Lcom/mimikko/user/function/feedback/replenish/FeedbackRelenishActivity;Lcom/chad/library/adapter/base/BaseQuickAdapter;Landroid/view/View;I)Z
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/mimikko/user/function/feedback/replenish/FeedbackRelenishActivity;->q(Lcom/chad/library/adapter/base/BaseQuickAdapter;Landroid/view/View;I)Z

    move-result p0

    return p0
.end method

.method public static synthetic lambda$nssKlE9mImrWsyBeT98928pdauM(Lcom/mimikko/user/function/feedback/replenish/FeedbackRelenishActivity;Lcom/chad/library/adapter/base/BaseQuickAdapter;Landroid/view/View;I)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/mimikko/user/function/feedback/replenish/FeedbackRelenishActivity;->j(Lcom/chad/library/adapter/base/BaseQuickAdapter;Landroid/view/View;I)V

    return-void
.end method

.method private synthetic p(Lcom/chad/library/adapter/base/BaseQuickAdapter;Landroid/view/View;I)V
    .locals 0

    .line 105
    iget-object p2, p0, Lcom/mimikko/user/function/feedback/replenish/FeedbackRelenishActivity;->cYO:Ldef/bih;

    check-cast p2, Lcom/mimikko/user/function/feedback/replenish/a$a;

    invoke-virtual {p1}, Lcom/chad/library/adapter/base/BaseQuickAdapter;->getData()Ljava/util/List;

    move-result-object p1

    invoke-interface {p2, p1, p3}, Lcom/mimikko/user/function/feedback/replenish/a$a;->r(Ljava/util/List;I)V

    return-void
.end method

.method private synthetic q(Lcom/chad/library/adapter/base/BaseQuickAdapter;Landroid/view/View;I)Z
    .locals 0

    .line 102
    iget-object p2, p0, Lcom/mimikko/user/function/feedback/replenish/FeedbackRelenishActivity;->cYO:Ldef/bih;

    check-cast p2, Lcom/mimikko/user/function/feedback/replenish/a$a;

    invoke-virtual {p1}, Lcom/chad/library/adapter/base/BaseQuickAdapter;->getData()Ljava/util/List;

    move-result-object p1

    invoke-interface {p2, p1, p3}, Lcom/mimikko/user/function/feedback/replenish/a$a;->q(Ljava/util/List;I)Z

    move-result p1

    return p1
.end method


# virtual methods
.method protected aAu()Lcom/mimikko/user/function/feedback/replenish/a$a;
    .locals 1

    .line 114
    new-instance v0, Lcom/mimikko/user/function/feedback/replenish/b;

    invoke-direct {v0}, Lcom/mimikko/user/function/feedback/replenish/b;-><init>()V

    return-object v0
.end method

.method public abY()V
    .locals 2

    .line 64
    sget v0, Lcom/mimikko/user/b$i;->tv_feedback_relenish_title_content:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/feedback/replenish/FeedbackRelenishActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/mimikko/user/function/feedback/replenish/FeedbackRelenishActivity;->dnU:Landroid/widget/TextView;

    .line 65
    sget v0, Lcom/mimikko/user/b$i;->tv_feedback_relenish_title_annex:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/feedback/replenish/FeedbackRelenishActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/mimikko/user/function/feedback/replenish/FeedbackRelenishActivity;->dnV:Landroid/widget/TextView;

    .line 66
    sget v0, Lcom/mimikko/user/b$i;->tv_feedback_relenish_tip_length:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/feedback/replenish/FeedbackRelenishActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/mimikko/user/function/feedback/replenish/FeedbackRelenishActivity;->dok:Landroid/widget/TextView;

    .line 67
    sget v0, Lcom/mimikko/user/b$i;->et_feedback_relenish_content:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/feedback/replenish/FeedbackRelenishActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lcom/mimikko/user/function/feedback/replenish/FeedbackRelenishActivity;->dmU:Landroid/widget/EditText;

    .line 68
    sget v0, Lcom/mimikko/user/b$i;->rlv_feedback_relenish_annexs:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/feedback/replenish/FeedbackRelenishActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/support/v7/widget/RecyclerView;

    iput-object v0, p0, Lcom/mimikko/user/function/feedback/replenish/FeedbackRelenishActivity;->dof:Landroid/support/v7/widget/RecyclerView;

    .line 69
    sget v0, Lcom/mimikko/user/b$i;->btn_feedback_relenish_request:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/feedback/replenish/FeedbackRelenishActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lcom/mimikko/user/function/feedback/replenish/FeedbackRelenishActivity;->doh:Landroid/widget/Button;

    const/4 v0, 0x1

    .line 71
    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/feedback/replenish/FeedbackRelenishActivity;->eP(Z)V

    .line 73
    iget-object v1, p0, Lcom/mimikko/user/function/feedback/replenish/FeedbackRelenishActivity;->dof:Landroid/support/v7/widget/RecyclerView;

    invoke-virtual {v1, v0}, Landroid/support/v7/widget/RecyclerView;->setHasFixedSize(Z)V

    .line 74
    iget-object v0, p0, Lcom/mimikko/user/function/feedback/replenish/FeedbackRelenishActivity;->dof:Landroid/support/v7/widget/RecyclerView;

    new-instance v1, Landroid/support/v7/widget/DefaultItemAnimator;

    invoke-direct {v1}, Landroid/support/v7/widget/DefaultItemAnimator;-><init>()V

    invoke-virtual {v0, v1}, Landroid/support/v7/widget/RecyclerView;->setItemAnimator(Landroid/support/v7/widget/RecyclerView$ItemAnimator;)V

    return-void
.end method

.method public aca()V
    .locals 3

    .line 79
    invoke-static {}, Ldef/ga;->ff()Ldef/ga;

    move-result-object v0

    invoke-virtual {v0, p0}, Ldef/ga;->inject(Ljava/lang/Object;)V

    .line 80
    iget-object v0, p0, Lcom/mimikko/user/function/feedback/replenish/FeedbackRelenishActivity;->dmU:Landroid/widget/EditText;

    new-instance v1, Lcom/mimikko/user/function/feedback/replenish/FeedbackRelenishActivity$a;

    iget-object v2, p0, Lcom/mimikko/user/function/feedback/replenish/FeedbackRelenishActivity;->dok:Landroid/widget/TextView;

    invoke-direct {v1, p0, v2}, Lcom/mimikko/user/function/feedback/replenish/FeedbackRelenishActivity$a;-><init>(Lcom/mimikko/user/function/feedback/replenish/FeedbackRelenishActivity;Landroid/widget/TextView;)V

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 82
    iget-object v0, p0, Lcom/mimikko/user/function/feedback/replenish/FeedbackRelenishActivity;->cYO:Ldef/bih;

    check-cast v0, Lcom/mimikko/user/function/feedback/replenish/a$a;

    invoke-interface {v0}, Lcom/mimikko/user/function/feedback/replenish/a$a;->ZQ()V

    return-void
.end method

.method public acf()V
    .locals 2

    .line 87
    iget-object v0, p0, Lcom/mimikko/user/function/feedback/replenish/FeedbackRelenishActivity;->dmU:Landroid/widget/EditText;

    new-instance v1, Lcom/mimikko/user/function/feedback/replenish/-$$Lambda$FeedbackRelenishActivity$V6iKclGiA43HQy0-bktTKCP7QHI;

    invoke-direct {v1, p0}, Lcom/mimikko/user/function/feedback/replenish/-$$Lambda$FeedbackRelenishActivity$V6iKclGiA43HQy0-bktTKCP7QHI;-><init>(Lcom/mimikko/user/function/feedback/replenish/FeedbackRelenishActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 98
    iget-object v0, p0, Lcom/mimikko/user/function/feedback/replenish/FeedbackRelenishActivity;->doj:Lcom/mimikko/user/function/feedback/edit/FeedbackAnnexAdapter;

    new-instance v1, Lcom/mimikko/user/function/feedback/replenish/-$$Lambda$FeedbackRelenishActivity$nssKlE9mImrWsyBeT98928pdauM;

    invoke-direct {v1, p0}, Lcom/mimikko/user/function/feedback/replenish/-$$Lambda$FeedbackRelenishActivity$nssKlE9mImrWsyBeT98928pdauM;-><init>(Lcom/mimikko/user/function/feedback/replenish/FeedbackRelenishActivity;)V

    invoke-virtual {v0, v1}, Lcom/mimikko/user/function/feedback/edit/FeedbackAnnexAdapter;->setOnItemClickListener(Lcom/chad/library/adapter/base/BaseQuickAdapter$OnItemClickListener;)V

    .line 101
    iget-object v0, p0, Lcom/mimikko/user/function/feedback/replenish/FeedbackRelenishActivity;->doj:Lcom/mimikko/user/function/feedback/edit/FeedbackAnnexAdapter;

    new-instance v1, Lcom/mimikko/user/function/feedback/replenish/-$$Lambda$FeedbackRelenishActivity$gSouWh_22vg6_UGPuBE4YuhK5l4;

    invoke-direct {v1, p0}, Lcom/mimikko/user/function/feedback/replenish/-$$Lambda$FeedbackRelenishActivity$gSouWh_22vg6_UGPuBE4YuhK5l4;-><init>(Lcom/mimikko/user/function/feedback/replenish/FeedbackRelenishActivity;)V

    invoke-virtual {v0, v1}, Lcom/mimikko/user/function/feedback/edit/FeedbackAnnexAdapter;->setOnItemLongClickListener(Lcom/chad/library/adapter/base/BaseQuickAdapter$OnItemLongClickListener;)V

    .line 104
    iget-object v0, p0, Lcom/mimikko/user/function/feedback/replenish/FeedbackRelenishActivity;->doj:Lcom/mimikko/user/function/feedback/edit/FeedbackAnnexAdapter;

    new-instance v1, Lcom/mimikko/user/function/feedback/replenish/-$$Lambda$FeedbackRelenishActivity$-mLv4ufARr-9eL6t40U0dtPQXzc;

    invoke-direct {v1, p0}, Lcom/mimikko/user/function/feedback/replenish/-$$Lambda$FeedbackRelenishActivity$-mLv4ufARr-9eL6t40U0dtPQXzc;-><init>(Lcom/mimikko/user/function/feedback/replenish/FeedbackRelenishActivity;)V

    invoke-virtual {v0, v1}, Lcom/mimikko/user/function/feedback/edit/FeedbackAnnexAdapter;->a(Lcom/mimikko/user/function/feedback/edit/FeedbackAnnexAdapter$a;)V

    .line 108
    sget v0, Lcom/mimikko/user/b$i;->btn_feedback_relenish_request:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/feedback/replenish/FeedbackRelenishActivity;->kg(I)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Lcom/mimikko/user/function/feedback/replenish/-$$Lambda$FeedbackRelenishActivity$GWGSeiHb8mdI4CE_Ak32Q-2MRGE;

    invoke-direct {v1, p0}, Lcom/mimikko/user/function/feedback/replenish/-$$Lambda$FeedbackRelenishActivity$GWGSeiHb8mdI4CE_Ak32Q-2MRGE;-><init>(Lcom/mimikko/user/function/feedback/replenish/FeedbackRelenishActivity;)V

    .line 109
    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/functions/Consumer;)Lio/reactivex/disposables/Disposable;

    return-void
.end method

.method public ach()V
    .locals 1

    .line 190
    invoke-virtual {p0}, Lcom/mimikko/user/function/feedback/replenish/FeedbackRelenishActivity;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/mimikko/user/function/feedback/replenish/FeedbackRelenishActivity;->bXI:Landroid/app/Dialog;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/mimikko/user/function/feedback/replenish/FeedbackRelenishActivity;->bXI:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 193
    :cond_0
    iget-object v0, p0, Lcom/mimikko/user/function/feedback/replenish/FeedbackRelenishActivity;->bXI:Landroid/app/Dialog;

    if-nez v0, :cond_1

    .line 194
    invoke-static {p0}, Ldef/bfy;->fU(Landroid/content/Context;)Landroid/app/Dialog;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/user/function/feedback/replenish/FeedbackRelenishActivity;->bXI:Landroid/app/Dialog;

    .line 196
    :cond_1
    iget-object v0, p0, Lcom/mimikko/user/function/feedback/replenish/FeedbackRelenishActivity;->bXI:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    return-void

    :cond_2
    :goto_0
    return-void
.end method

.method protected synthetic acj()Ldef/bih;
    .locals 1

    .line 32
    invoke-virtual {p0}, Lcom/mimikko/user/function/feedback/replenish/FeedbackRelenishActivity;->aAu()Lcom/mimikko/user/function/feedback/replenish/a$a;

    move-result-object v0

    return-object v0
.end method

.method public axt()V
    .locals 1

    .line 201
    iget-object v0, p0, Lcom/mimikko/user/function/feedback/replenish/FeedbackRelenishActivity;->bXI:Landroid/app/Dialog;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/mimikko/user/function/feedback/replenish/FeedbackRelenishActivity;->bXI:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 204
    :cond_0
    iget-object v0, p0, Lcom/mimikko/user/function/feedback/replenish/FeedbackRelenishActivity;->bXI:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    return-void

    :cond_1
    :goto_0
    return-void
.end method

.method public bD(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/mimikko/user/function/feedback/edit/c;",
            ">;)V"
        }
    .end annotation

    .line 154
    iget-object v0, p0, Lcom/mimikko/user/function/feedback/replenish/FeedbackRelenishActivity;->doj:Lcom/mimikko/user/function/feedback/edit/FeedbackAnnexAdapter;

    if-nez v0, :cond_0

    .line 155
    new-instance v0, Lcom/mimikko/user/function/feedback/edit/FeedbackAnnexAdapter;

    invoke-direct {v0, p1}, Lcom/mimikko/user/function/feedback/edit/FeedbackAnnexAdapter;-><init>(Ljava/util/List;)V

    iput-object v0, p0, Lcom/mimikko/user/function/feedback/replenish/FeedbackRelenishActivity;->doj:Lcom/mimikko/user/function/feedback/edit/FeedbackAnnexAdapter;

    .line 156
    iget-object p1, p0, Lcom/mimikko/user/function/feedback/replenish/FeedbackRelenishActivity;->dof:Landroid/support/v7/widget/RecyclerView;

    iget-object v0, p0, Lcom/mimikko/user/function/feedback/replenish/FeedbackRelenishActivity;->doj:Lcom/mimikko/user/function/feedback/edit/FeedbackAnnexAdapter;

    invoke-virtual {p1, v0}, Landroid/support/v7/widget/RecyclerView;->setAdapter(Landroid/support/v7/widget/RecyclerView$Adapter;)V

    .line 158
    :cond_0
    iget-object p1, p0, Lcom/mimikko/user/function/feedback/replenish/FeedbackRelenishActivity;->doj:Lcom/mimikko/user/function/feedback/edit/FeedbackAnnexAdapter;

    invoke-virtual {p1}, Lcom/mimikko/user/function/feedback/edit/FeedbackAnnexAdapter;->notifyDataSetChanged()V

    return-void
.end method

.method public fn(Z)V
    .locals 3

    .line 170
    invoke-virtual {p0}, Lcom/mimikko/user/function/feedback/replenish/FeedbackRelenishActivity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 173
    :cond_0
    new-instance v0, Ldef/bfz$a;

    invoke-direct {v0, p0}, Ldef/bfz$a;-><init>(Landroid/content/Context;)V

    if-eqz p1, :cond_1

    sget v1, Lcom/mimikko/user/b$h;->ic_prompt_success_100dp:I

    goto :goto_0

    :cond_1
    sget v1, Lcom/mimikko/user/b$h;->ic_prompt_failed_100dp:I

    .line 174
    :goto_0
    invoke-virtual {v0, v1}, Ldef/bfz$a;->nR(I)Ldef/bfz$a;

    move-result-object v0

    if-eqz p1, :cond_2

    sget v1, Lcom/mimikko/user/b$q;->msg_feedback_request_success:I

    goto :goto_1

    :cond_2
    sget v1, Lcom/mimikko/user/b$q;->msg_feedback_request_fail:I

    .line 175
    :goto_1
    invoke-virtual {v0, v1}, Ldef/bfz$a;->nO(I)Ldef/bfz$a;

    move-result-object v0

    xor-int/lit8 v1, p1, 0x1

    .line 176
    invoke-virtual {v0, v1}, Ldef/bfz$a;->eJ(Z)Ldef/bfz$a;

    move-result-object v0

    sget v1, Lcom/mimikko/user/b$q;->ok:I

    new-instance v2, Lcom/mimikko/user/function/feedback/replenish/-$$Lambda$FeedbackRelenishActivity$XttYEs34uIbRG0BF5SbAxt_di1g;

    invoke-direct {v2, p0, p1}, Lcom/mimikko/user/function/feedback/replenish/-$$Lambda$FeedbackRelenishActivity$XttYEs34uIbRG0BF5SbAxt_di1g;-><init>(Lcom/mimikko/user/function/feedback/replenish/FeedbackRelenishActivity;Z)V

    .line 177
    invoke-virtual {v0, v1, v2}, Ldef/bfz$a;->a(ILandroid/content/DialogInterface$OnClickListener;)Ldef/bfz$a;

    move-result-object p1

    .line 185
    invoke-virtual {p1}, Ldef/bfz$a;->atN()Ldef/bfz;

    return-void
.end method

.method protected getLayoutId()I
    .locals 1

    .line 52
    sget v0, Lcom/mimikko/user/b$l;->activity_feedback_relenish:I

    return v0
.end method

.method public ks(Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public kt(Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public ku(Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public kv(Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public kw(Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method protected o(IIII)V
    .locals 0

    .line 57
    iget-object p2, p0, Lcom/mimikko/user/function/feedback/replenish/FeedbackRelenishActivity;->dnV:Landroid/widget/TextView;

    invoke-static {p2, p1}, Ldef/bhs;->a(Landroid/widget/TextView;I)V

    .line 58
    iget-object p2, p0, Lcom/mimikko/user/function/feedback/replenish/FeedbackRelenishActivity;->dnU:Landroid/widget/TextView;

    invoke-static {p2, p1}, Ldef/bhs;->a(Landroid/widget/TextView;I)V

    .line 59
    iget-object p2, p0, Lcom/mimikko/user/function/feedback/replenish/FeedbackRelenishActivity;->doh:Landroid/widget/Button;

    invoke-virtual {p2, p1}, Landroid/widget/Button;->setBackgroundColor(I)V

    return-void
.end method

.method public o(Ljava/util/List;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;I)V"
        }
    .end annotation

    return-void
.end method

.method public oU(I)V
    .locals 0

    return-void
.end method

.method public oV(I)V
    .locals 1

    .line 163
    iget-object v0, p0, Lcom/mimikko/user/function/feedback/replenish/FeedbackRelenishActivity;->doj:Lcom/mimikko/user/function/feedback/edit/FeedbackAnnexAdapter;

    if-eqz v0, :cond_0

    .line 164
    iget-object v0, p0, Lcom/mimikko/user/function/feedback/replenish/FeedbackRelenishActivity;->doj:Lcom/mimikko/user/function/feedback/edit/FeedbackAnnexAdapter;

    invoke-virtual {v0, p1}, Lcom/mimikko/user/function/feedback/edit/FeedbackAnnexAdapter;->notifyItemChanged(I)V

    :cond_0
    return-void
.end method

.method protected onDestroy()V
    .locals 1

    .line 209
    iget-object v0, p0, Lcom/mimikko/user/function/feedback/replenish/FeedbackRelenishActivity;->bXI:Landroid/app/Dialog;

    if-eqz v0, :cond_0

    .line 210
    iget-object v0, p0, Lcom/mimikko/user/function/feedback/replenish/FeedbackRelenishActivity;->bXI:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    const/4 v0, 0x0

    .line 211
    iput-object v0, p0, Lcom/mimikko/user/function/feedback/replenish/FeedbackRelenishActivity;->bXI:Landroid/app/Dialog;

    .line 213
    :cond_0
    invoke-super {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/MvpActivity;->onDestroy()V

    return-void
.end method
