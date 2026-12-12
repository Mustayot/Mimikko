.class public Lcom/mimikko/user/function/usertitle/UserTitleActivity;
.super Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;
.source "UserTitleActivity.java"

# interfaces
.implements Lcom/mimikko/user/adapter/title/c$a;


# annotations
.annotation build Ldef/ff;
    path = "/user/title"
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "UserTitleActivity"

.field private static final duI:I = 0x0

.field private static final duJ:I = 0xc8

.field public static final duK:I = 0x3


# instance fields
.field private ddP:Landroid/support/v4/widget/SwipeRefreshLayout;

.field private dlF:[I

.field private dlG:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/mimikko/user/adapter/title/TitleMultipleEntity;",
            ">;"
        }
    .end annotation
.end field

.field private dmn:Ldef/blo;

.field private duL:Lcom/mimikko/user/adapter/title/UserTitleMultipleAdapter;

.field private duM:Landroid/widget/TextView;

.field private duN:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lcom/mimikko/user/beans/UserTitle;",
            ">;"
        }
    .end annotation
.end field

.field private duO:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/mimikko/user/adapter/title/TitleMultipleEntity;",
            ">;"
        }
    .end annotation
.end field

.field private duP:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/mimikko/user/adapter/title/TitleMultipleEntity;",
            ">;"
        }
    .end annotation
.end field

.field private duQ:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/mimikko/user/adapter/title/TitleMultipleEntity;",
            ">;"
        }
    .end annotation
.end field

.field private duR:Lcom/mimikko/common/network/c;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/mimikko/common/network/c<",
            "Lcom/mimikko/common/bean/f<",
            "Lcom/mimikko/user/beans/UserTitle;",
            ">;>;"
        }
    .end annotation
.end field

.field private duS:Lcom/mimikko/common/network/c;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/mimikko/common/network/c<",
            "Lcom/mimikko/common/bean/c<",
            "Lcom/mimikko/user/beans/UpdateUserInfo;",
            ">;>;"
        }
    .end annotation
.end field

.field private mRecyclerView:Landroid/support/v7/widget/RecyclerView;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 42
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;-><init>()V

    const/4 v0, 0x3

    .line 52
    new-array v0, v0, [I

    fill-array-data v0, :array_0

    iput-object v0, p0, Lcom/mimikko/user/function/usertitle/UserTitleActivity;->dlF:[I

    .line 58
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/mimikko/user/function/usertitle/UserTitleActivity;->duN:Ljava/util/Set;

    .line 60
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mimikko/user/function/usertitle/UserTitleActivity;->duO:Ljava/util/List;

    .line 61
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mimikko/user/function/usertitle/UserTitleActivity;->duP:Ljava/util/List;

    .line 63
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mimikko/user/function/usertitle/UserTitleActivity;->dlG:Ljava/util/List;

    .line 64
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mimikko/user/function/usertitle/UserTitleActivity;->duQ:Ljava/util/List;

    .line 114
    new-instance v0, Lcom/mimikko/user/function/usertitle/UserTitleActivity$1;

    invoke-direct {v0, p0, p0}, Lcom/mimikko/user/function/usertitle/UserTitleActivity$1;-><init>(Lcom/mimikko/user/function/usertitle/UserTitleActivity;Landroid/content/Context;)V

    iput-object v0, p0, Lcom/mimikko/user/function/usertitle/UserTitleActivity;->duR:Lcom/mimikko/common/network/c;

    .line 223
    new-instance v0, Lcom/mimikko/user/function/usertitle/UserTitleActivity$2;

    invoke-direct {v0, p0, p0}, Lcom/mimikko/user/function/usertitle/UserTitleActivity$2;-><init>(Lcom/mimikko/user/function/usertitle/UserTitleActivity;Landroid/content/Context;)V

    iput-object v0, p0, Lcom/mimikko/user/function/usertitle/UserTitleActivity;->duS:Lcom/mimikko/common/network/c;

    return-void

    nop

    :array_0
    .array-data 4
        -0x1
        -0x1
        -0x1
    .end array-data
.end method

.method static synthetic a(Lcom/mimikko/user/function/usertitle/UserTitleActivity;)Landroid/support/v4/widget/SwipeRefreshLayout;
    .locals 0

    .line 42
    iget-object p0, p0, Lcom/mimikko/user/function/usertitle/UserTitleActivity;->ddP:Landroid/support/v4/widget/SwipeRefreshLayout;

    return-object p0
.end method

.method private synthetic a(Lcom/mimikko/user/beans/UserTitle;)V
    .locals 1

    .line 179
    iget-object v0, p0, Lcom/mimikko/user/function/usertitle/UserTitleActivity;->duN:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method private aCy()V
    .locals 9

    .line 171
    invoke-virtual {p0}, Lcom/mimikko/user/function/usertitle/UserTitleActivity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v0

    sget v1, Lcom/mimikko/user/b$l;->recycleview_setting_title:I

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    .line 172
    sget v1, Lcom/mimikko/user/b$i;->owned_title_recycleview:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/support/v7/widget/RecyclerView;

    .line 173
    sget v4, Lcom/mimikko/user/b$i;->user_title_text_hint:I

    invoke-virtual {v0, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/TextView;

    iput-object v4, p0, Lcom/mimikko/user/function/usertitle/UserTitleActivity;->duM:Landroid/widget/TextView;

    .line 174
    iget-object v4, p0, Lcom/mimikko/user/function/usertitle/UserTitleActivity;->duM:Landroid/widget/TextView;

    sget v5, Lcom/mimikko/user/b$q;->title_current_choose:I

    invoke-virtual {p0, v5}, Lcom/mimikko/user/function/usertitle/UserTitleActivity;->getString(I)Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x2

    new-array v6, v6, [Ljava/lang/Object;

    iget-object v7, p0, Lcom/mimikko/user/function/usertitle/UserTitleActivity;->duP:Ljava/util/List;

    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v7

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    aput-object v7, v6, v2

    const/4 v2, 0x3

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    const/4 v8, 0x1

    aput-object v7, v6, v8

    invoke-static {v5, v6}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 175
    new-instance v4, Ldef/bfz$a;

    invoke-direct {v4, p0}, Ldef/bfz$a;-><init>(Landroid/content/Context;)V

    .line 176
    iget-object v5, p0, Lcom/mimikko/user/function/usertitle/UserTitleActivity;->duN:Ljava/util/Set;

    invoke-interface {v5}, Ljava/util/Set;->clear()V

    .line 177
    iget-object v5, p0, Lcom/mimikko/user/function/usertitle/UserTitleActivity;->duP:Ljava/util/List;

    invoke-static {v5}, Ldef/ib;->c(Ljava/lang/Iterable;)Ldef/ib;

    move-result-object v5

    sget-object v6, Lcom/mimikko/user/function/usertitle/-$$Lambda$UserTitleActivity$aOGCU8T3zLPLaL0vPynMAIvZbAE;->INSTANCE:Lcom/mimikko/user/function/usertitle/-$$Lambda$UserTitleActivity$aOGCU8T3zLPLaL0vPynMAIvZbAE;

    .line 178
    invoke-virtual {v5, v6}, Ldef/ib;->j(Ldef/is;)Ldef/ib;

    move-result-object v5

    new-instance v6, Lcom/mimikko/user/function/usertitle/-$$Lambda$UserTitleActivity$MGH4izrtbSNvv53zJ3Wt75e49RQ;

    invoke-direct {v6, p0}, Lcom/mimikko/user/function/usertitle/-$$Lambda$UserTitleActivity$MGH4izrtbSNvv53zJ3Wt75e49RQ;-><init>(Lcom/mimikko/user/function/usertitle/UserTitleActivity;)V

    .line 179
    invoke-virtual {v5, v6}, Ldef/ib;->f(Ldef/ij;)V

    .line 180
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 181
    iget-object v6, p0, Lcom/mimikko/user/function/usertitle/UserTitleActivity;->duP:Ljava/util/List;

    invoke-interface {v5, v6}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 182
    iget-object v6, p0, Lcom/mimikko/user/function/usertitle/UserTitleActivity;->dlG:Ljava/util/List;

    invoke-interface {v5, v6}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 184
    new-instance v6, Lcom/mimikko/user/adapter/title/c;

    iget-object v7, p0, Lcom/mimikko/user/function/usertitle/UserTitleActivity;->duP:Ljava/util/List;

    invoke-direct {v6, p0, v5, v7, p0}, Lcom/mimikko/user/adapter/title/c;-><init>(Landroid/content/Context;Ljava/util/List;Ljava/util/List;Lcom/mimikko/user/adapter/title/c$a;)V

    .line 185
    new-instance v5, Landroid/support/v7/widget/GridLayoutManager;

    invoke-direct {v5, p0, v2}, Landroid/support/v7/widget/GridLayoutManager;-><init>(Landroid/content/Context;I)V

    invoke-virtual {v1, v5}, Landroid/support/v7/widget/RecyclerView;->setLayoutManager(Landroid/support/v7/widget/RecyclerView$LayoutManager;)V

    .line 186
    invoke-virtual {v1, v6}, Landroid/support/v7/widget/RecyclerView;->setAdapter(Landroid/support/v7/widget/RecyclerView$Adapter;)V

    .line 188
    sget v1, Lcom/mimikko/user/b$q;->title_choose:I

    invoke-virtual {v4, v1}, Ldef/bfz$a;->nM(I)Ldef/bfz$a;

    move-result-object v1

    .line 189
    invoke-virtual {v1, v0}, Ldef/bfz$a;->bW(Landroid/view/View;)Ldef/bfz$a;

    move-result-object v0

    sget v1, Lcom/mimikko/user/b$q;->ok:I

    new-instance v2, Lcom/mimikko/user/function/usertitle/-$$Lambda$UserTitleActivity$Yr7nYOy89cl97X8tncvfnZkMk5A;

    invoke-direct {v2, p0}, Lcom/mimikko/user/function/usertitle/-$$Lambda$UserTitleActivity$Yr7nYOy89cl97X8tncvfnZkMk5A;-><init>(Lcom/mimikko/user/function/usertitle/UserTitleActivity;)V

    .line 190
    invoke-virtual {v0, v1, v2}, Ldef/bfz$a;->a(ILandroid/content/DialogInterface$OnClickListener;)Ldef/bfz$a;

    move-result-object v0

    sget v1, Lcom/mimikko/user/b$q;->cancel:I

    .line 203
    invoke-virtual {v0, v1, v3}, Ldef/bfz$a;->b(ILandroid/content/DialogInterface$OnClickListener;)Ldef/bfz$a;

    move-result-object v0

    .line 204
    invoke-virtual {v0}, Ldef/bfz$a;->atM()Ldef/bfz;

    move-result-object v0

    .line 205
    invoke-virtual {v0}, Ldef/bfz;->show()V

    return-void
.end method

.method private aCz()Z
    .locals 4

    .line 212
    iget-object v0, p0, Lcom/mimikko/user/function/usertitle/UserTitleActivity;->duN:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->size()I

    move-result v0

    iget-object v1, p0, Lcom/mimikko/user/function/usertitle/UserTitleActivity;->duP:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x1

    if-eq v0, v1, :cond_0

    return v2

    .line 215
    :cond_0
    iget-object v0, p0, Lcom/mimikko/user/function/usertitle/UserTitleActivity;->duP:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mimikko/user/adapter/title/TitleMultipleEntity;

    .line 216
    iget-object v3, p0, Lcom/mimikko/user/function/usertitle/UserTitleActivity;->duN:Ljava/util/Set;

    iget-object v1, v1, Lcom/mimikko/user/adapter/title/TitleMultipleEntity;->content:Lcom/mimikko/user/beans/UserTitle;

    invoke-interface {v3, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    return v2

    :cond_2
    const/4 v0, 0x0

    return v0
.end method

.method private static synthetic b(Lcom/mimikko/user/adapter/title/TitleMultipleEntity;)Lcom/mimikko/user/beans/UserTitle;
    .locals 0

    .line 178
    iget-object p0, p0, Lcom/mimikko/user/adapter/title/TitleMultipleEntity;->content:Lcom/mimikko/user/beans/UserTitle;

    return-object p0
.end method

.method static synthetic b(Lcom/mimikko/user/function/usertitle/UserTitleActivity;)Ljava/util/List;
    .locals 0

    .line 42
    iget-object p0, p0, Lcom/mimikko/user/function/usertitle/UserTitleActivity;->duP:Ljava/util/List;

    return-object p0
.end method

.method private synthetic bI(Landroid/view/View;)V
    .locals 1

    .line 100
    iget-object p1, p0, Lcom/mimikko/user/function/usertitle/UserTitleActivity;->dlG:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/mimikko/user/function/usertitle/UserTitleActivity;->duP:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_0

    goto :goto_0

    .line 103
    :cond_0
    invoke-virtual {p0}, Lcom/mimikko/user/function/usertitle/UserTitleActivity;->getContext()Landroid/content/Context;

    move-result-object p1

    sget v0, Lcom/mimikko/user/b$q;->user_tilte_dont_have_anyone:I

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/mimikko/user/function/usertitle/UserTitleActivity;->fB(Ljava/lang/String;)V

    goto :goto_1

    .line 101
    :cond_1
    :goto_0
    invoke-direct {p0}, Lcom/mimikko/user/function/usertitle/UserTitleActivity;->aCy()V

    :goto_1
    return-void
.end method

.method static synthetic c(Lcom/mimikko/user/function/usertitle/UserTitleActivity;)Ljava/util/List;
    .locals 0

    .line 42
    iget-object p0, p0, Lcom/mimikko/user/function/usertitle/UserTitleActivity;->dlG:Ljava/util/List;

    return-object p0
.end method

.method static synthetic d(Lcom/mimikko/user/function/usertitle/UserTitleActivity;)Ljava/util/List;
    .locals 0

    .line 42
    iget-object p0, p0, Lcom/mimikko/user/function/usertitle/UserTitleActivity;->duQ:Ljava/util/List;

    return-object p0
.end method

.method static synthetic e(Lcom/mimikko/user/function/usertitle/UserTitleActivity;)Ljava/util/List;
    .locals 0

    .line 42
    iget-object p0, p0, Lcom/mimikko/user/function/usertitle/UserTitleActivity;->duO:Ljava/util/List;

    return-object p0
.end method

.method static synthetic f(Lcom/mimikko/user/function/usertitle/UserTitleActivity;)[I
    .locals 0

    .line 42
    iget-object p0, p0, Lcom/mimikko/user/function/usertitle/UserTitleActivity;->dlF:[I

    return-object p0
.end method

.method static synthetic g(Lcom/mimikko/user/function/usertitle/UserTitleActivity;)Lcom/mimikko/user/adapter/title/UserTitleMultipleAdapter;
    .locals 0

    .line 42
    iget-object p0, p0, Lcom/mimikko/user/function/usertitle/UserTitleActivity;->duL:Lcom/mimikko/user/adapter/title/UserTitleMultipleAdapter;

    return-object p0
.end method

.method static synthetic h(Lcom/mimikko/user/function/usertitle/UserTitleActivity;)Ljava/util/Set;
    .locals 0

    .line 42
    iget-object p0, p0, Lcom/mimikko/user/function/usertitle/UserTitleActivity;->duN:Ljava/util/Set;

    return-object p0
.end method

.method static synthetic i(Lcom/mimikko/user/function/usertitle/UserTitleActivity;)Ldef/blo;
    .locals 0

    .line 42
    iget-object p0, p0, Lcom/mimikko/user/function/usertitle/UserTitleActivity;->dmn:Ldef/blo;

    return-object p0
.end method

.method static synthetic j(Lcom/mimikko/user/function/usertitle/UserTitleActivity;)Lcom/mimikko/common/network/c;
    .locals 0

    .line 42
    iget-object p0, p0, Lcom/mimikko/user/function/usertitle/UserTitleActivity;->duR:Lcom/mimikko/common/network/c;

    return-object p0
.end method

.method public static synthetic lambda$0iSf1iZalqkDhtfKpKzooa7O-w0(Lcom/mimikko/user/function/usertitle/UserTitleActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/user/function/usertitle/UserTitleActivity;->bI(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic lambda$MGH4izrtbSNvv53zJ3Wt75e49RQ(Lcom/mimikko/user/function/usertitle/UserTitleActivity;Lcom/mimikko/user/beans/UserTitle;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/user/function/usertitle/UserTitleActivity;->a(Lcom/mimikko/user/beans/UserTitle;)V

    return-void
.end method

.method public static synthetic lambda$Yr7nYOy89cl97X8tncvfnZkMk5A(Lcom/mimikko/user/function/usertitle/UserTitleActivity;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/mimikko/user/function/usertitle/UserTitleActivity;->v(Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic lambda$aOGCU8T3zLPLaL0vPynMAIvZbAE(Lcom/mimikko/user/adapter/title/TitleMultipleEntity;)Lcom/mimikko/user/beans/UserTitle;
    .locals 0

    invoke-static {p0}, Lcom/mimikko/user/function/usertitle/UserTitleActivity;->b(Lcom/mimikko/user/adapter/title/TitleMultipleEntity;)Lcom/mimikko/user/beans/UserTitle;

    move-result-object p0

    return-object p0
.end method

.method private synthetic v(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 191
    invoke-direct {p0}, Lcom/mimikko/user/function/usertitle/UserTitleActivity;->aCz()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 192
    iget-object p1, p0, Lcom/mimikko/user/function/usertitle/UserTitleActivity;->duN:Ljava/util/Set;

    if-eqz p1, :cond_1

    .line 193
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 194
    iget-object p2, p0, Lcom/mimikko/user/function/usertitle/UserTitleActivity;->duN:Ljava/util/Set;

    invoke-interface {p2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mimikko/user/beans/UserTitle;

    .line 195
    invoke-virtual {v0}, Lcom/mimikko/user/beans/UserTitle;->getTitleId()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 197
    :cond_0
    new-instance p2, Lcom/mimikko/user/beans/UpdateUserInfo;

    invoke-direct {p2, p1}, Lcom/mimikko/user/beans/UpdateUserInfo;-><init>(Ljava/util/List;)V

    .line 198
    new-instance p1, Lcom/mimikko/common/network/a$b;

    invoke-direct {p1, p2}, Lcom/mimikko/common/network/a$b;-><init>(Lcom/mimikko/common/network/d;)V

    .line 199
    iget-object p2, p0, Lcom/mimikko/user/function/usertitle/UserTitleActivity;->dmn:Ldef/blo;

    invoke-virtual {p1}, Lcom/mimikko/common/network/a$b;->XH()Lokhttp3/ac;

    move-result-object p1

    invoke-interface {p2, p1}, Ldef/blo;->f(Lokhttp3/ac;)Lio/reactivex/Observable;

    move-result-object p1

    iget-object p2, p0, Lcom/mimikko/user/function/usertitle/UserTitleActivity;->duS:Lcom/mimikko/common/network/c;

    invoke-static {p1, p2}, Lcom/mimikko/common/network/a;->a(Lio/reactivex/Observable;Lio/reactivex/Observer;)V

    :cond_1
    return-void
.end method


# virtual methods
.method public aCx()V
    .locals 3

    .line 110
    iget-object v0, p0, Lcom/mimikko/user/function/usertitle/UserTitleActivity;->dmn:Ldef/blo;

    const/4 v1, 0x0

    const/16 v2, 0xc8

    invoke-interface {v0, v1, v2}, Ldef/blo;->ce(II)Lio/reactivex/Observable;

    move-result-object v0

    iget-object v1, p0, Lcom/mimikko/user/function/usertitle/UserTitleActivity;->duR:Lcom/mimikko/common/network/c;

    .line 111
    invoke-virtual {p0}, Lcom/mimikko/user/function/usertitle/UserTitleActivity;->agL()Ldef/bnu;

    move-result-object v2

    .line 110
    invoke-static {v0, v1, v2}, Lcom/mimikko/common/network/a;->a(Lio/reactivex/Observable;Lio/reactivex/Observer;Ldef/bnu;)V

    return-void
.end method

.method public abT()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public abY()V
    .locals 5

    .line 82
    sget v0, Lcom/mimikko/user/b$i;->rlv_user_titles:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/usertitle/UserTitleActivity;->kf(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/support/v7/widget/RecyclerView;

    iput-object v0, p0, Lcom/mimikko/user/function/usertitle/UserTitleActivity;->mRecyclerView:Landroid/support/v7/widget/RecyclerView;

    .line 83
    iget-object v0, p0, Lcom/mimikko/user/function/usertitle/UserTitleActivity;->mRecyclerView:Landroid/support/v7/widget/RecyclerView;

    new-instance v1, Landroid/support/v7/widget/LinearLayoutManager;

    invoke-direct {v1, p0}, Landroid/support/v7/widget/LinearLayoutManager;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, v1}, Landroid/support/v7/widget/RecyclerView;->setLayoutManager(Landroid/support/v7/widget/RecyclerView$LayoutManager;)V

    .line 84
    sget v0, Lcom/mimikko/user/b$i;->swipe_refresh_layout:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/usertitle/UserTitleActivity;->kf(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/support/v4/widget/SwipeRefreshLayout;

    iput-object v0, p0, Lcom/mimikko/user/function/usertitle/UserTitleActivity;->ddP:Landroid/support/v4/widget/SwipeRefreshLayout;

    .line 85
    iget-object v0, p0, Lcom/mimikko/user/function/usertitle/UserTitleActivity;->ddP:Landroid/support/v4/widget/SwipeRefreshLayout;

    const/4 v1, 0x1

    new-array v2, v1, [I

    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object v3

    invoke-virtual {v3}, Ldef/bja;->getSkinThemeColor()I

    move-result v3

    const/4 v4, 0x0

    aput v3, v2, v4

    invoke-virtual {v0, v2}, Landroid/support/v4/widget/SwipeRefreshLayout;->setColorSchemeColors([I)V

    .line 86
    new-instance v0, Lcom/mimikko/user/adapter/title/UserTitleMultipleAdapter;

    iget-object v2, p0, Lcom/mimikko/user/function/usertitle/UserTitleActivity;->duO:Ljava/util/List;

    iget-object v3, p0, Lcom/mimikko/user/function/usertitle/UserTitleActivity;->dlF:[I

    invoke-direct {v0, p0, v2, v3}, Lcom/mimikko/user/adapter/title/UserTitleMultipleAdapter;-><init>(Landroid/content/Context;Ljava/util/List;[I)V

    iput-object v0, p0, Lcom/mimikko/user/function/usertitle/UserTitleActivity;->duL:Lcom/mimikko/user/adapter/title/UserTitleMultipleAdapter;

    .line 87
    iget-object v0, p0, Lcom/mimikko/user/function/usertitle/UserTitleActivity;->mRecyclerView:Landroid/support/v7/widget/RecyclerView;

    iget-object v2, p0, Lcom/mimikko/user/function/usertitle/UserTitleActivity;->duL:Lcom/mimikko/user/adapter/title/UserTitleMultipleAdapter;

    invoke-virtual {v0, v2}, Landroid/support/v7/widget/RecyclerView;->setAdapter(Landroid/support/v7/widget/RecyclerView$Adapter;)V

    .line 88
    invoke-virtual {p0, v1}, Lcom/mimikko/user/function/usertitle/UserTitleActivity;->eP(Z)V

    return-void
.end method

.method public aca()V
    .locals 2

    .line 93
    invoke-static {p0}, Lcom/mimikko/common/network/a;->cl(Landroid/content/Context;)Lretrofit2/Retrofit;

    move-result-object v0

    const-class v1, Ldef/blo;

    invoke-virtual {v0, v1}, Lretrofit2/Retrofit;->create(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldef/blo;

    iput-object v0, p0, Lcom/mimikko/user/function/usertitle/UserTitleActivity;->dmn:Ldef/blo;

    .line 94
    invoke-virtual {p0}, Lcom/mimikko/user/function/usertitle/UserTitleActivity;->aCx()V

    return-void
.end method

.method public acf()V
    .locals 2

    .line 99
    sget v0, Lcom/mimikko/user/b$h;->ic_user_setting:I

    new-instance v1, Lcom/mimikko/user/function/usertitle/-$$Lambda$UserTitleActivity$0iSf1iZalqkDhtfKpKzooa7O-w0;

    invoke-direct {v1, p0}, Lcom/mimikko/user/function/usertitle/-$$Lambda$UserTitleActivity$0iSf1iZalqkDhtfKpKzooa7O-w0;-><init>(Lcom/mimikko/user/function/usertitle/UserTitleActivity;)V

    invoke-virtual {p0, v0, v1}, Lcom/mimikko/user/function/usertitle/UserTitleActivity;->c(ILandroid/view/View$OnClickListener;)V

    .line 106
    iget-object v0, p0, Lcom/mimikko/user/function/usertitle/UserTitleActivity;->ddP:Landroid/support/v4/widget/SwipeRefreshLayout;

    new-instance v1, Lcom/mimikko/user/function/usertitle/-$$Lambda$NIPgQbejb1ESXzAQ-qKtiSE3wbU;

    invoke-direct {v1, p0}, Lcom/mimikko/user/function/usertitle/-$$Lambda$NIPgQbejb1ESXzAQ-qKtiSE3wbU;-><init>(Lcom/mimikko/user/function/usertitle/UserTitleActivity;)V

    invoke-virtual {v0, v1}, Landroid/support/v4/widget/SwipeRefreshLayout;->setOnRefreshListener(Landroid/support/v4/widget/SwipeRefreshLayout$OnRefreshListener;)V

    return-void
.end method

.method public azt()V
    .locals 1

    .line 263
    sget v0, Lcom/mimikko/user/b$q;->title_max_choice_count:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/usertitle/UserTitleActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Ldef/bht;->ad(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method public f(Ljava/util/Set;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Lcom/mimikko/user/beans/UserTitle;",
            ">;)V"
        }
    .end annotation

    .line 256
    iget-object v0, p0, Lcom/mimikko/user/function/usertitle/UserTitleActivity;->duN:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    .line 257
    iget-object v0, p0, Lcom/mimikko/user/function/usertitle/UserTitleActivity;->duN:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 258
    iget-object v0, p0, Lcom/mimikko/user/function/usertitle/UserTitleActivity;->duM:Landroid/widget/TextView;

    sget v1, Lcom/mimikko/user/b$q;->title_current_choose:I

    invoke-virtual {p0, v1}, Lcom/mimikko/user/function/usertitle/UserTitleActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Object;

    invoke-interface {p1}, Ljava/util/Set;->size()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const/4 v3, 0x0

    aput-object p1, v2, v3

    const/4 p1, 0x3

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const/4 v3, 0x1

    aput-object p1, v2, v3

    invoke-static {v1, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method protected getLayoutId()I
    .locals 1

    .line 68
    sget v0, Lcom/mimikko/user/b$l;->activity_user_title:I

    return v0
.end method

.method protected o(IIII)V
    .locals 0

    return-void
.end method

.method protected onDestroy()V
    .locals 0

    .line 250
    invoke-super {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;->onDestroy()V

    return-void
.end method
