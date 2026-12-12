.class public Lcom/mimikko/schedule/utils/audiopicker/AudioPickActivity;
.super Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;
.source "AudioPickActivity.java"


# annotations
.annotation build Ldef/ff;
    path = "/schedule/audiopicker"
.end annotation


# instance fields
.field private ddO:Lcom/mimikko/schedule/utils/audiopicker/b;

.field private ddP:Landroid/support/v4/widget/SwipeRefreshLayout;

.field private ddQ:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/mimikko/schedule/utils/audiopicker/AudioFile;",
            ">;"
        }
    .end annotation
.end field

.field private ddR:I

.field private ddS:Landroid/view/View;

.field private ddT:Ljava/lang/String;

.field private mRecyclerView:Landroid/support/v7/widget/RecyclerView;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 30
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;-><init>()V

    .line 34
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mimikko/schedule/utils/audiopicker/AudioPickActivity;->ddQ:Ljava/util/ArrayList;

    const/4 v0, -0x1

    .line 36
    iput v0, p0, Lcom/mimikko/schedule/utils/audiopicker/AudioPickActivity;->ddR:I

    const/4 v0, 0x0

    .line 38
    iput-object v0, p0, Lcom/mimikko/schedule/utils/audiopicker/AudioPickActivity;->ddT:Ljava/lang/String;

    return-void
.end method

.method private synthetic aL(Landroid/view/View;)V
    .locals 2

    .line 81
    iget-object p1, p0, Lcom/mimikko/schedule/utils/audiopicker/AudioPickActivity;->ddQ:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    if-nez p1, :cond_0

    .line 82
    new-instance p1, Ldef/bfz$a;

    invoke-direct {p1, p0}, Ldef/bfz$a;-><init>(Landroid/content/Context;)V

    sget v0, Lcom/mimikko/schedule/c$m;->schedule_tip:I

    .line 83
    invoke-virtual {p1, v0}, Ldef/bfz$a;->nM(I)Ldef/bfz$a;

    move-result-object p1

    sget v0, Lcom/mimikko/schedule/c$m;->schedule_audio_picker_at_least_one:I

    .line 84
    invoke-virtual {p0, v0}, Lcom/mimikko/schedule/utils/audiopicker/AudioPickActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ldef/bfz$a;->n(Ljava/lang/CharSequence;)Ldef/bfz$a;

    move-result-object p1

    sget v0, Lcom/mimikko/schedule/c$m;->ok:I

    .line 85
    invoke-virtual {p0, v0}, Lcom/mimikko/schedule/utils/audiopicker/AudioPickActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    sget-object v1, Lcom/mimikko/schedule/utils/audiopicker/-$$Lambda$AudioPickActivity$8PBPAU4TA8TF1P4FKw99Lo2FcIQ;->INSTANCE:Lcom/mimikko/schedule/utils/audiopicker/-$$Lambda$AudioPickActivity$8PBPAU4TA8TF1P4FKw99Lo2FcIQ;

    invoke-virtual {p1, v0, v1}, Ldef/bfz$a;->a(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Ldef/bfz$a;

    move-result-object p1

    .line 88
    invoke-virtual {p1}, Ldef/bfz$a;->atN()Ldef/bfz;

    return-void

    .line 91
    :cond_0
    new-instance p1, Landroid/content/Intent;

    invoke-direct {p1}, Landroid/content/Intent;-><init>()V

    const-string v0, "ResultPickAudio"

    .line 92
    iget-object v1, p0, Lcom/mimikko/schedule/utils/audiopicker/AudioPickActivity;->ddQ:Ljava/util/ArrayList;

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->putParcelableArrayListExtra(Ljava/lang/String;Ljava/util/ArrayList;)Landroid/content/Intent;

    const/4 v0, -0x1

    .line 93
    invoke-virtual {p0, v0, p1}, Lcom/mimikko/schedule/utils/audiopicker/AudioPickActivity;->setResult(ILandroid/content/Intent;)V

    .line 94
    invoke-virtual {p0}, Lcom/mimikko/schedule/utils/audiopicker/AudioPickActivity;->finish()V

    return-void
.end method

.method private aR(Ljava/util/List;)V
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/mimikko/schedule/utils/audiopicker/e<",
            "Lcom/mimikko/schedule/utils/audiopicker/AudioFile;",
            ">;>;)V"
        }
    .end annotation

    .line 142
    iget-object v0, p0, Lcom/mimikko/schedule/utils/audiopicker/AudioPickActivity;->ddT:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    .line 143
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 145
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const/4 v2, 0x0

    const/4 v3, 0x0

    :cond_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_3

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/mimikko/schedule/utils/audiopicker/e;

    .line 146
    invoke-virtual {v4}, Lcom/mimikko/schedule/utils/audiopicker/e;->getFiles()Ljava/util/List;

    move-result-object v4

    .line 147
    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_1
    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_0

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/mimikko/schedule/utils/audiopicker/AudioFile;

    .line 148
    invoke-virtual {v5}, Lcom/mimikko/schedule/utils/audiopicker/AudioFile;->getDuration()J

    move-result-wide v6

    const-wide/16 v8, 0x0

    cmp-long v10, v6, v8

    if-lez v10, :cond_1

    .line 149
    invoke-interface {v1, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    if-nez v0, :cond_2

    .line 150
    invoke-virtual {v5}, Lcom/mimikko/schedule/utils/audiopicker/AudioFile;->getPath()Ljava/lang/String;

    move-result-object v6

    iget-object v7, p0, Lcom/mimikko/schedule/utils/audiopicker/AudioPickActivity;->ddT:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_2

    .line 151
    iput v3, p0, Lcom/mimikko/schedule/utils/audiopicker/AudioPickActivity;->ddR:I

    const/4 v6, 0x1

    .line 152
    invoke-virtual {v5, v6}, Lcom/mimikko/schedule/utils/audiopicker/AudioFile;->setSelected(Z)V

    .line 153
    iget-object v6, p0, Lcom/mimikko/schedule/utils/audiopicker/AudioPickActivity;->ddQ:Ljava/util/ArrayList;

    invoke-virtual {v6}, Ljava/util/ArrayList;->clear()V

    .line 154
    iget-object v6, p0, Lcom/mimikko/schedule/utils/audiopicker/AudioPickActivity;->ddQ:Ljava/util/ArrayList;

    invoke-virtual {v6, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 161
    :cond_3
    iget-object p1, p0, Lcom/mimikko/schedule/utils/audiopicker/AudioPickActivity;->ddO:Lcom/mimikko/schedule/utils/audiopicker/b;

    invoke-virtual {p1, v1}, Lcom/mimikko/schedule/utils/audiopicker/b;->replaceData(Ljava/util/Collection;)V

    .line 162
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result p1

    if-nez p1, :cond_4

    .line 163
    iget-object p1, p0, Lcom/mimikko/schedule/utils/audiopicker/AudioPickActivity;->ddO:Lcom/mimikko/schedule/utils/audiopicker/b;

    invoke-virtual {p1}, Lcom/mimikko/schedule/utils/audiopicker/b;->auv()V

    .line 165
    :cond_4
    iget-object p1, p0, Lcom/mimikko/schedule/utils/audiopicker/AudioPickActivity;->ddP:Landroid/support/v4/widget/SwipeRefreshLayout;

    invoke-virtual {p1}, Landroid/support/v4/widget/SwipeRefreshLayout;->isRefreshing()Z

    move-result p1

    if-eqz p1, :cond_5

    .line 166
    iget-object p1, p0, Lcom/mimikko/schedule/utils/audiopicker/AudioPickActivity;->ddP:Landroid/support/v4/widget/SwipeRefreshLayout;

    invoke-virtual {p1, v2}, Landroid/support/v4/widget/SwipeRefreshLayout;->setRefreshing(Z)V

    :cond_5
    return-void
.end method

.method private synthetic axk()V
    .locals 2

    .line 97
    iget-object v0, p0, Lcom/mimikko/schedule/utils/audiopicker/AudioPickActivity;->ddP:Landroid/support/v4/widget/SwipeRefreshLayout;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/support/v4/widget/SwipeRefreshLayout;->setRefreshing(Z)V

    .line 98
    new-instance v0, Lcom/mimikko/schedule/utils/audiopicker/-$$Lambda$AudioPickActivity$yrKERIGGf8H1qKy6BczVvja1gjE;

    invoke-direct {v0, p0}, Lcom/mimikko/schedule/utils/audiopicker/-$$Lambda$AudioPickActivity$yrKERIGGf8H1qKy6BczVvja1gjE;-><init>(Lcom/mimikko/schedule/utils/audiopicker/AudioPickActivity;)V

    invoke-static {p0, v0}, Lcom/mimikko/schedule/utils/audiopicker/f;->a(Landroid/support/v4/app/FragmentActivity;Lcom/mimikko/schedule/utils/audiopicker/h;)V

    return-void
.end method

.method private k(Lcom/chad/library/adapter/base/BaseQuickAdapter;Landroid/view/View;I)V
    .locals 5

    .line 106
    iget v0, p0, Lcom/mimikko/schedule/utils/audiopicker/AudioPickActivity;->ddR:I

    if-ne v0, p3, :cond_0

    return-void

    .line 110
    :cond_0
    iget-object v0, p0, Lcom/mimikko/schedule/utils/audiopicker/AudioPickActivity;->ddQ:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 111
    iget-object v0, p0, Lcom/mimikko/schedule/utils/audiopicker/AudioPickActivity;->mRecyclerView:Landroid/support/v7/widget/RecyclerView;

    invoke-virtual {v0}, Landroid/support/v7/widget/RecyclerView;->getChildCount()I

    move-result v0

    .line 113
    iget v1, p0, Lcom/mimikko/schedule/utils/audiopicker/AudioPickActivity;->ddR:I

    const/4 v2, -0x1

    const/4 v3, 0x0

    if-le v1, v2, :cond_1

    iget v1, p0, Lcom/mimikko/schedule/utils/audiopicker/AudioPickActivity;->ddR:I

    if-ge v1, v0, :cond_1

    .line 114
    iget-object v0, p0, Lcom/mimikko/schedule/utils/audiopicker/AudioPickActivity;->mRecyclerView:Landroid/support/v7/widget/RecyclerView;

    iget v1, p0, Lcom/mimikko/schedule/utils/audiopicker/AudioPickActivity;->ddR:I

    invoke-virtual {v0, v1}, Landroid/support/v7/widget/RecyclerView;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    sget v1, Lcom/mimikko/schedule/c$i;->cbx:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/support/v7/widget/AppCompatRadioButton;

    invoke-virtual {v0, v3}, Landroid/support/v7/widget/AppCompatRadioButton;->setChecked(Z)V

    .line 115
    invoke-virtual {p1}, Lcom/chad/library/adapter/base/BaseQuickAdapter;->getData()Ljava/util/List;

    move-result-object v0

    iget v1, p0, Lcom/mimikko/schedule/utils/audiopicker/AudioPickActivity;->ddR:I

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mimikko/schedule/utils/audiopicker/AudioFile;

    invoke-virtual {v0, v3}, Lcom/mimikko/schedule/utils/audiopicker/AudioFile;->setSelected(Z)V

    .line 117
    :cond_1
    iget-object v0, p0, Lcom/mimikko/schedule/utils/audiopicker/AudioPickActivity;->ddS:Landroid/view/View;

    if-eqz v0, :cond_3

    .line 118
    iget-object v0, p0, Lcom/mimikko/schedule/utils/audiopicker/AudioPickActivity;->ddS:Landroid/view/View;

    instance-of v0, v0, Landroid/widget/FrameLayout;

    if-eqz v0, :cond_2

    .line 119
    iget-object v0, p0, Lcom/mimikko/schedule/utils/audiopicker/AudioPickActivity;->ddS:Landroid/view/View;

    sget v1, Lcom/mimikko/schedule/c$i;->cbx:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/support/v7/widget/AppCompatRadioButton;

    invoke-virtual {v0, v3}, Landroid/support/v7/widget/AppCompatRadioButton;->setChecked(Z)V

    goto :goto_0

    .line 121
    :cond_2
    iget-object v0, p0, Lcom/mimikko/schedule/utils/audiopicker/AudioPickActivity;->ddS:Landroid/view/View;

    check-cast v0, Landroid/support/v7/widget/AppCompatRadioButton;

    invoke-virtual {v0, v3}, Landroid/support/v7/widget/AppCompatRadioButton;->setChecked(Z)V

    .line 125
    :cond_3
    :goto_0
    instance-of v0, p2, Landroid/widget/FrameLayout;

    const/4 v1, 0x1

    if-eqz v0, :cond_4

    .line 126
    sget v4, Lcom/mimikko/schedule/c$i;->cbx:I

    invoke-virtual {p2, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/support/v7/widget/AppCompatRadioButton;

    invoke-virtual {v4, v1}, Landroid/support/v7/widget/AppCompatRadioButton;->setChecked(Z)V

    :cond_4
    if-nez v0, :cond_5

    .line 128
    instance-of v0, p2, Landroid/support/v7/widget/AppCompatRadioButton;

    if-eqz v0, :cond_6

    .line 129
    :cond_5
    iput-object p2, p0, Lcom/mimikko/schedule/utils/audiopicker/AudioPickActivity;->ddS:Landroid/view/View;

    .line 132
    :cond_6
    invoke-virtual {p1}, Lcom/chad/library/adapter/base/BaseQuickAdapter;->getData()Ljava/util/List;

    move-result-object p2

    invoke-interface {p2, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/mimikko/schedule/utils/audiopicker/AudioFile;

    invoke-virtual {p2, v1}, Lcom/mimikko/schedule/utils/audiopicker/AudioFile;->setSelected(Z)V

    .line 133
    iget p2, p0, Lcom/mimikko/schedule/utils/audiopicker/AudioPickActivity;->ddR:I

    if-eq p2, v2, :cond_7

    .line 134
    invoke-virtual {p1}, Lcom/chad/library/adapter/base/BaseQuickAdapter;->getData()Ljava/util/List;

    move-result-object p2

    iget v0, p0, Lcom/mimikko/schedule/utils/audiopicker/AudioPickActivity;->ddR:I

    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/mimikko/schedule/utils/audiopicker/AudioFile;

    invoke-virtual {p2, v3}, Lcom/mimikko/schedule/utils/audiopicker/AudioFile;->setSelected(Z)V

    .line 136
    :cond_7
    iget-object p2, p0, Lcom/mimikko/schedule/utils/audiopicker/AudioPickActivity;->ddQ:Ljava/util/ArrayList;

    invoke-virtual {p1}, Lcom/chad/library/adapter/base/BaseQuickAdapter;->getData()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/mimikko/schedule/utils/audiopicker/AudioFile;

    invoke-virtual {p2, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 137
    iput p3, p0, Lcom/mimikko/schedule/utils/audiopicker/AudioPickActivity;->ddR:I

    return-void
.end method

.method public static synthetic lambda$8PBPAU4TA8TF1P4FKw99Lo2FcIQ(Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-static {p0, p1}, Lcom/mimikko/schedule/utils/audiopicker/AudioPickActivity;->m(Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic lambda$NDwwuA-MfYfFPi3GcXR_QZd050s(Lcom/mimikko/schedule/utils/audiopicker/AudioPickActivity;Lcom/chad/library/adapter/base/BaseQuickAdapter;Landroid/view/View;I)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/mimikko/schedule/utils/audiopicker/AudioPickActivity;->k(Lcom/chad/library/adapter/base/BaseQuickAdapter;Landroid/view/View;I)V

    return-void
.end method

.method public static synthetic lambda$WaToNctDAkVRlik_nIXXhGHAxRA(Lcom/mimikko/schedule/utils/audiopicker/AudioPickActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/mimikko/schedule/utils/audiopicker/AudioPickActivity;->axk()V

    return-void
.end method

.method public static synthetic lambda$qF4EisfQP37RhypyOj9YGM1mZTQ(Lcom/mimikko/schedule/utils/audiopicker/AudioPickActivity;Lcom/chad/library/adapter/base/BaseQuickAdapter;Landroid/view/View;I)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/mimikko/schedule/utils/audiopicker/AudioPickActivity;->k(Lcom/chad/library/adapter/base/BaseQuickAdapter;Landroid/view/View;I)V

    return-void
.end method

.method public static synthetic lambda$r2ITzNhtCKXXFfL00AamDtraISQ(Lcom/mimikko/schedule/utils/audiopicker/AudioPickActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/schedule/utils/audiopicker/AudioPickActivity;->aL(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic lambda$yrKERIGGf8H1qKy6BczVvja1gjE(Lcom/mimikko/schedule/utils/audiopicker/AudioPickActivity;Ljava/util/List;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/schedule/utils/audiopicker/AudioPickActivity;->aR(Ljava/util/List;)V

    return-void
.end method

.method private static synthetic m(Landroid/content/DialogInterface;I)V
    .locals 0

    return-void
.end method


# virtual methods
.method public abY()V
    .locals 5

    const/4 v0, 0x1

    .line 55
    invoke-virtual {p0, v0}, Lcom/mimikko/schedule/utils/audiopicker/AudioPickActivity;->eP(Z)V

    .line 56
    sget v1, Lcom/mimikko/schedule/c$i;->audio_pick_swipe_refresh:I

    invoke-virtual {p0, v1}, Lcom/mimikko/schedule/utils/audiopicker/AudioPickActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/support/v4/widget/SwipeRefreshLayout;

    iput-object v1, p0, Lcom/mimikko/schedule/utils/audiopicker/AudioPickActivity;->ddP:Landroid/support/v4/widget/SwipeRefreshLayout;

    .line 57
    iget-object v1, p0, Lcom/mimikko/schedule/utils/audiopicker/AudioPickActivity;->ddP:Landroid/support/v4/widget/SwipeRefreshLayout;

    new-array v2, v0, [I

    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object v3

    invoke-virtual {v3}, Ldef/bja;->getSkinThemeColor()I

    move-result v3

    const/4 v4, 0x0

    aput v3, v2, v4

    invoke-virtual {v1, v2}, Landroid/support/v4/widget/SwipeRefreshLayout;->setColorSchemeColors([I)V

    .line 59
    iget-object v1, p0, Lcom/mimikko/schedule/utils/audiopicker/AudioPickActivity;->ddP:Landroid/support/v4/widget/SwipeRefreshLayout;

    invoke-virtual {v1, v0}, Landroid/support/v4/widget/SwipeRefreshLayout;->setRefreshing(Z)V

    .line 60
    sget v0, Lcom/mimikko/schedule/c$i;->rv_audio_pick:I

    invoke-virtual {p0, v0}, Lcom/mimikko/schedule/utils/audiopicker/AudioPickActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/support/v7/widget/RecyclerView;

    iput-object v0, p0, Lcom/mimikko/schedule/utils/audiopicker/AudioPickActivity;->mRecyclerView:Landroid/support/v7/widget/RecyclerView;

    .line 61
    new-instance v0, Landroid/support/v7/widget/LinearLayoutManager;

    invoke-direct {v0, p0}, Landroid/support/v7/widget/LinearLayoutManager;-><init>(Landroid/content/Context;)V

    .line 62
    iget-object v1, p0, Lcom/mimikko/schedule/utils/audiopicker/AudioPickActivity;->mRecyclerView:Landroid/support/v7/widget/RecyclerView;

    invoke-virtual {v1, v0}, Landroid/support/v7/widget/RecyclerView;->setLayoutManager(Landroid/support/v7/widget/RecyclerView$LayoutManager;)V

    .line 63
    iget-object v0, p0, Lcom/mimikko/schedule/utils/audiopicker/AudioPickActivity;->mRecyclerView:Landroid/support/v7/widget/RecyclerView;

    new-instance v1, Lcom/mimikko/schedule/utils/audiopicker/c;

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-static {p0, v2}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v2

    invoke-direct {v1, v2}, Lcom/mimikko/schedule/utils/audiopicker/c;-><init>(I)V

    invoke-virtual {v0, v1}, Landroid/support/v7/widget/RecyclerView;->addItemDecoration(Landroid/support/v7/widget/RecyclerView$ItemDecoration;)V

    .line 64
    new-instance v0, Lcom/mimikko/schedule/utils/audiopicker/b;

    invoke-direct {v0, p0}, Lcom/mimikko/schedule/utils/audiopicker/b;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/mimikko/schedule/utils/audiopicker/AudioPickActivity;->ddO:Lcom/mimikko/schedule/utils/audiopicker/b;

    .line 65
    iget-object v0, p0, Lcom/mimikko/schedule/utils/audiopicker/AudioPickActivity;->mRecyclerView:Landroid/support/v7/widget/RecyclerView;

    iget-object v1, p0, Lcom/mimikko/schedule/utils/audiopicker/AudioPickActivity;->ddO:Lcom/mimikko/schedule/utils/audiopicker/b;

    invoke-virtual {v0, v1}, Landroid/support/v7/widget/RecyclerView;->setAdapter(Landroid/support/v7/widget/RecyclerView$Adapter;)V

    .line 66
    iget-object v0, p0, Lcom/mimikko/schedule/utils/audiopicker/AudioPickActivity;->ddO:Lcom/mimikko/schedule/utils/audiopicker/b;

    new-instance v1, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/d;

    invoke-direct {v1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/d;-><init>()V

    invoke-virtual {v0, v1}, Lcom/mimikko/schedule/utils/audiopicker/b;->b(Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/a;)V

    .line 68
    invoke-virtual {p0}, Lcom/mimikko/schedule/utils/audiopicker/AudioPickActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "defaute_selected_audio_file"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/schedule/utils/audiopicker/AudioPickActivity;->ddT:Ljava/lang/String;

    return-void
.end method

.method public aca()V
    .locals 1

    .line 74
    new-instance v0, Lcom/mimikko/schedule/utils/audiopicker/-$$Lambda$AudioPickActivity$yrKERIGGf8H1qKy6BczVvja1gjE;

    invoke-direct {v0, p0}, Lcom/mimikko/schedule/utils/audiopicker/-$$Lambda$AudioPickActivity$yrKERIGGf8H1qKy6BczVvja1gjE;-><init>(Lcom/mimikko/schedule/utils/audiopicker/AudioPickActivity;)V

    invoke-static {p0, v0}, Lcom/mimikko/schedule/utils/audiopicker/f;->a(Landroid/support/v4/app/FragmentActivity;Lcom/mimikko/schedule/utils/audiopicker/h;)V

    return-void
.end method

.method public acf()V
    .locals 2

    .line 79
    invoke-super {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;->acf()V

    .line 80
    sget v0, Lcom/mimikko/schedule/c$m;->ok:I

    new-instance v1, Lcom/mimikko/schedule/utils/audiopicker/-$$Lambda$AudioPickActivity$r2ITzNhtCKXXFfL00AamDtraISQ;

    invoke-direct {v1, p0}, Lcom/mimikko/schedule/utils/audiopicker/-$$Lambda$AudioPickActivity$r2ITzNhtCKXXFfL00AamDtraISQ;-><init>(Lcom/mimikko/schedule/utils/audiopicker/AudioPickActivity;)V

    invoke-virtual {p0, v0, v1}, Lcom/mimikko/schedule/utils/audiopicker/AudioPickActivity;->b(ILandroid/view/View$OnClickListener;)V

    .line 96
    iget-object v0, p0, Lcom/mimikko/schedule/utils/audiopicker/AudioPickActivity;->ddP:Landroid/support/v4/widget/SwipeRefreshLayout;

    new-instance v1, Lcom/mimikko/schedule/utils/audiopicker/-$$Lambda$AudioPickActivity$WaToNctDAkVRlik_nIXXhGHAxRA;

    invoke-direct {v1, p0}, Lcom/mimikko/schedule/utils/audiopicker/-$$Lambda$AudioPickActivity$WaToNctDAkVRlik_nIXXhGHAxRA;-><init>(Lcom/mimikko/schedule/utils/audiopicker/AudioPickActivity;)V

    invoke-virtual {v0, v1}, Landroid/support/v4/widget/SwipeRefreshLayout;->setOnRefreshListener(Landroid/support/v4/widget/SwipeRefreshLayout$OnRefreshListener;)V

    .line 100
    iget-object v0, p0, Lcom/mimikko/schedule/utils/audiopicker/AudioPickActivity;->ddO:Lcom/mimikko/schedule/utils/audiopicker/b;

    new-instance v1, Lcom/mimikko/schedule/utils/audiopicker/-$$Lambda$AudioPickActivity$NDwwuA-MfYfFPi3GcXR_QZd050s;

    invoke-direct {v1, p0}, Lcom/mimikko/schedule/utils/audiopicker/-$$Lambda$AudioPickActivity$NDwwuA-MfYfFPi3GcXR_QZd050s;-><init>(Lcom/mimikko/schedule/utils/audiopicker/AudioPickActivity;)V

    invoke-virtual {v0, v1}, Lcom/mimikko/schedule/utils/audiopicker/b;->setOnItemClickListener(Lcom/chad/library/adapter/base/BaseQuickAdapter$OnItemClickListener;)V

    .line 102
    iget-object v0, p0, Lcom/mimikko/schedule/utils/audiopicker/AudioPickActivity;->ddO:Lcom/mimikko/schedule/utils/audiopicker/b;

    new-instance v1, Lcom/mimikko/schedule/utils/audiopicker/-$$Lambda$AudioPickActivity$qF4EisfQP37RhypyOj9YGM1mZTQ;

    invoke-direct {v1, p0}, Lcom/mimikko/schedule/utils/audiopicker/-$$Lambda$AudioPickActivity$qF4EisfQP37RhypyOj9YGM1mZTQ;-><init>(Lcom/mimikko/schedule/utils/audiopicker/AudioPickActivity;)V

    invoke-virtual {v0, v1}, Lcom/mimikko/schedule/utils/audiopicker/b;->setOnItemChildClickListener(Lcom/chad/library/adapter/base/BaseQuickAdapter$OnItemChildClickListener;)V

    return-void
.end method

.method protected getLayoutId()I
    .locals 1

    .line 42
    sget v0, Lcom/mimikko/schedule/c$l;->activity_audio_pick:I

    return v0
.end method

.method public onBackPressed()V
    .locals 1

    const/4 v0, 0x0

    .line 49
    invoke-virtual {p0, v0}, Lcom/mimikko/schedule/utils/audiopicker/AudioPickActivity;->setResult(I)V

    .line 50
    invoke-super {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;->onBackPressed()V

    return-void
.end method
