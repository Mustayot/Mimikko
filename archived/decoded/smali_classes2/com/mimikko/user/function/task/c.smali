.class public Lcom/mimikko/user/function/task/c;
.super Ldef/bjq;
.source "TaskListFragment.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# static fields
.field private static final PAGE_SIZE:I = 0x32

.field private static final TAG:Ljava/lang/String; = "TaskListFragment"

.field public static final cOW:Ljava/lang/String; = "6d0ae58a-e803-11e8-8998-00163e005af0"

.field public static final dtJ:Ljava/lang/String; = "7dfc795e-ec88-11e8-8998-00163e005af0"

.field public static final dtK:Ljava/lang/String; = null

.field private static final dtL:Ljava/lang/String; = "args_task_tag_id"


# instance fields
.field private bXI:Landroid/app/Dialog;

.field private cCD:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/mimikko/user/function/task/d;",
            ">;"
        }
    .end annotation
.end field

.field private dmn:Ldef/blo;

.field private dpa:Z

.field dtM:Landroid/support/v7/widget/RecyclerView;

.field dtN:Landroid/widget/TextView;

.field dtO:Landroid/widget/TextView;

.field dtP:Landroid/widget/TextView;

.field dtQ:Landroid/widget/TextView;

.field private dtR:Lcom/mimikko/user/function/task/TaskListAdapter;

.field private dtS:Lcom/mimikko/user/function/task/a$a;

.field private dtT:Ljava/lang/String;

.field private page:I


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 41
    invoke-direct {p0}, Ldef/bjq;-><init>()V

    .line 56
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mimikko/user/function/task/c;->cCD:Ljava/util/List;

    const/4 v0, 0x0

    .line 66
    iput v0, p0, Lcom/mimikko/user/function/task/c;->page:I

    .line 68
    iput-boolean v0, p0, Lcom/mimikko/user/function/task/c;->dpa:Z

    return-void
.end method

.method static synthetic a(Lcom/mimikko/user/function/task/c;)Ljava/lang/String;
    .locals 0

    .line 41
    iget-object p0, p0, Lcom/mimikko/user/function/task/c;->dtT:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic a(Lcom/mimikko/user/function/task/c;Ljava/lang/String;)V
    .locals 0

    .line 41
    invoke-direct {p0, p1}, Lcom/mimikko/user/function/task/c;->lc(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic a(Lcom/mimikko/user/function/task/c;Ljava/util/List;)V
    .locals 0

    .line 41
    invoke-direct {p0, p1}, Lcom/mimikko/user/function/task/c;->bF(Ljava/util/List;)V

    return-void
.end method

.method static synthetic a(Lcom/mimikko/user/function/task/c;Z)Z
    .locals 0

    .line 41
    iput-boolean p1, p0, Lcom/mimikko/user/function/task/c;->dpa:Z

    return p1
.end method

.method private synthetic aBd()V
    .locals 0

    .line 140
    invoke-direct {p0}, Lcom/mimikko/user/function/task/c;->aCg()V

    return-void
.end method

.method private aCg()V
    .locals 6

    .line 200
    iget-boolean v0, p0, Lcom/mimikko/user/function/task/c;->dpa:Z

    if-eqz v0, :cond_0

    return-void

    .line 203
    :cond_0
    iget-object v0, p0, Lcom/mimikko/user/function/task/c;->cCD:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-nez v0, :cond_1

    .line 204
    iget-object v0, p0, Lcom/mimikko/user/function/task/c;->dtR:Lcom/mimikko/user/function/task/TaskListAdapter;

    invoke-virtual {v0}, Lcom/mimikko/user/function/task/TaskListAdapter;->showLoading()V

    .line 206
    :cond_1
    iget-object v0, p0, Lcom/mimikko/user/function/task/c;->dmn:Ldef/blo;

    iget-object v1, p0, Lcom/mimikko/user/function/task/c;->dtT:Ljava/lang/String;

    iget v2, p0, Lcom/mimikko/user/function/task/c;->page:I

    const/16 v3, 0x32

    iget-object v4, p0, Lcom/mimikko/user/function/task/c;->dtT:Ljava/lang/String;

    sget-object v5, Lcom/mimikko/user/function/task/c;->dtK:Ljava/lang/String;

    .line 207
    invoke-static {v4, v5}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v4

    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    .line 206
    invoke-interface {v0, v1, v2, v3, v4}, Ldef/blo;->a(Ljava/lang/String;IILjava/lang/Boolean;)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Lcom/mimikko/user/function/task/c$1;

    .line 208
    invoke-virtual {p0}, Lcom/mimikko/user/function/task/c;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v2

    invoke-direct {v1, p0, v2}, Lcom/mimikko/user/function/task/c$1;-><init>(Lcom/mimikko/user/function/task/c;Landroid/content/Context;)V

    sget-object v2, Lcom/trello/rxlifecycle2/android/FragmentEvent;->DESTROY:Lcom/trello/rxlifecycle2/android/FragmentEvent;

    .line 234
    invoke-virtual {p0, v2}, Lcom/mimikko/user/function/task/c;->a(Lcom/trello/rxlifecycle2/android/FragmentEvent;)Ldef/bnu;

    move-result-object v2

    .line 206
    invoke-static {v0, v1, v2}, Lcom/mimikko/common/network/a;->a(Lio/reactivex/Observable;Lio/reactivex/Observer;Ldef/bnu;)V

    return-void
.end method

.method private aCh()Ljava/lang/String;
    .locals 2

    .line 320
    invoke-virtual {p0}, Lcom/mimikko/user/function/task/c;->getArguments()Landroid/os/Bundle;

    move-result-object v0

    const-string v1, "args_task_tag_id"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private acy()V
    .locals 1

    .line 339
    iget-object v0, p0, Lcom/mimikko/user/function/task/c;->bXI:Landroid/app/Dialog;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/mimikko/user/function/task/c;->bXI:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 340
    iget-object v0, p0, Lcom/mimikko/user/function/task/c;->bXI:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    const/4 v0, 0x0

    .line 341
    iput-object v0, p0, Lcom/mimikko/user/function/task/c;->bXI:Landroid/app/Dialog;

    :cond_0
    return-void
.end method

.method private acz()V
    .locals 1

    .line 332
    iget-object v0, p0, Lcom/mimikko/user/function/task/c;->bXI:Landroid/app/Dialog;

    if-nez v0, :cond_0

    .line 333
    invoke-virtual {p0}, Lcom/mimikko/user/function/task/c;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    invoke-static {v0}, Ldef/bfy;->fU(Landroid/content/Context;)Landroid/app/Dialog;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/user/function/task/c;->bXI:Landroid/app/Dialog;

    .line 335
    :cond_0
    iget-object v0, p0, Lcom/mimikko/user/function/task/c;->bXI:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    return-void
.end method

.method private arB()V
    .locals 2

    .line 238
    iget-object v0, p0, Lcom/mimikko/user/function/task/c;->cCD:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-nez v0, :cond_0

    .line 239
    iget-object v0, p0, Lcom/mimikko/user/function/task/c;->dtR:Lcom/mimikko/user/function/task/TaskListAdapter;

    invoke-virtual {v0}, Lcom/mimikko/user/function/task/TaskListAdapter;->auv()V

    goto :goto_0

    .line 241
    :cond_0
    iget-object v0, p0, Lcom/mimikko/user/function/task/c;->dtR:Lcom/mimikko/user/function/task/TaskListAdapter;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/mimikko/user/function/task/TaskListAdapter;->loadMoreEnd(Z)V

    :goto_0
    return-void
.end method

.method static synthetic b(Lcom/mimikko/user/function/task/c;)Ljava/util/List;
    .locals 0

    .line 41
    iget-object p0, p0, Lcom/mimikko/user/function/task/c;->cCD:Ljava/util/List;

    return-object p0
.end method

.method static synthetic b(Lcom/mimikko/user/function/task/c;Ljava/lang/String;)V
    .locals 0

    .line 41
    invoke-direct {p0, p1}, Lcom/mimikko/user/function/task/c;->gW(Ljava/lang/String;)V

    return-void
.end method

.method private bF(Ljava/util/List;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/mimikko/user/function/task/d;",
            ">;)V"
        }
    .end annotation

    .line 191
    iget-object v0, p0, Lcom/mimikko/user/function/task/c;->cCD:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 192
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mimikko/user/function/task/d;

    .line 193
    invoke-static {}, Lcom/mimikko/mimikkoui/task/b;->asG()Lcom/mimikko/mimikkoui/task/b;

    move-result-object v1

    iget v2, v0, Lcom/mimikko/user/function/task/d;->taskId:I

    invoke-virtual {v1, v2}, Lcom/mimikko/mimikkoui/task/b;->nt(I)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 194
    iget-object v1, p0, Lcom/mimikko/user/function/task/c;->cCD:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    return-void
.end method

.method static synthetic c(Lcom/mimikko/user/function/task/c;)Lcom/mimikko/user/function/task/TaskListAdapter;
    .locals 0

    .line 41
    iget-object p0, p0, Lcom/mimikko/user/function/task/c;->dtR:Lcom/mimikko/user/function/task/TaskListAdapter;

    return-object p0
.end method

.method private c(Lcom/mimikko/user/function/task/d;)V
    .locals 2

    .line 153
    invoke-static {}, Lcom/mimikko/mimikkoui/task/b;->asG()Lcom/mimikko/mimikkoui/task/b;

    move-result-object v0

    iget v1, p1, Lcom/mimikko/user/function/task/d;->taskId:I

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/task/b;->nu(I)Z

    move-result v0

    .line 154
    iget-boolean v1, p1, Lcom/mimikko/user/function/task/d;->exchanged:Z

    if-nez v1, :cond_1

    if-nez v0, :cond_0

    goto :goto_0

    .line 157
    :cond_0
    iget-object p1, p1, Lcom/mimikko/user/function/task/d;->dtV:Ljava/lang/String;

    invoke-direct {p0, p1}, Lcom/mimikko/user/function/task/c;->lb(Ljava/lang/String;)V

    goto :goto_1

    .line 155
    :cond_1
    :goto_0
    invoke-direct {p0, p1}, Lcom/mimikko/user/function/task/c;->d(Lcom/mimikko/user/function/task/d;)V

    :goto_1
    return-void
.end method

.method static synthetic d(Lcom/mimikko/user/function/task/c;)V
    .locals 0

    .line 41
    invoke-direct {p0}, Lcom/mimikko/user/function/task/c;->arB()V

    return-void
.end method

.method private d(Lcom/mimikko/user/function/task/d;)V
    .locals 4

    .line 173
    invoke-static {}, Lcom/mimikko/mimikkoui/task/b;->asG()Lcom/mimikko/mimikkoui/task/b;

    move-result-object v0

    iget-object v1, p1, Lcom/mimikko/user/function/task/d;->dtV:Ljava/lang/String;

    iget v2, p1, Lcom/mimikko/user/function/task/d;->taskId:I

    iget-boolean v3, p1, Lcom/mimikko/user/function/task/d;->exchanged:Z

    xor-int/lit8 v3, v3, 0x1

    invoke-virtual {v0, v1, v2, v3}, Lcom/mimikko/mimikkoui/task/b;->a(Ljava/lang/String;IZ)Lcom/mimikko/mimikkoui/task/TaskEvent;

    move-result-object v0

    if-nez v0, :cond_0

    const-string v0, "TaskListFragment"

    .line 177
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "doTask not found Task model="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    const-string p1, "TaskListFragment"

    .line 180
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " onItemChildClick path = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, v0, Lcom/mimikko/mimikkoui/task/TaskEvent;->path:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 181
    iget-object p1, v0, Lcom/mimikko/mimikkoui/task/TaskEvent;->path:Ljava/lang/String;

    const-string v1, "@Launcher#home"

    invoke-static {p1, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 182
    iget-object p1, p0, Lcom/mimikko/user/function/task/c;->mContext:Landroid/content/Context;

    const-string v0, "home_page"

    invoke-static {p1, v0}, Lcom/mimikko/common/utils/b;->y(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_0

    .line 183
    :cond_1
    iget-object p1, v0, Lcom/mimikko/mimikkoui/task/TaskEvent;->path:Ljava/lang/String;

    const-string v1, "@Launcher#Service"

    invoke-static {p1, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 184
    iget-object p1, p0, Lcom/mimikko/user/function/task/c;->mContext:Landroid/content/Context;

    const-string v0, "service_page"

    invoke-static {p1, v0}, Lcom/mimikko/common/utils/b;->y(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_0

    .line 186
    :cond_2
    invoke-static {}, Ldef/ga;->ff()Ldef/ga;

    move-result-object p1

    iget-object v0, v0, Lcom/mimikko/mimikkoui/task/TaskEvent;->path:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ldef/ga;->R(Ljava/lang/String;)Ldef/fb;

    move-result-object p1

    invoke-virtual {p0}, Lcom/mimikko/user/function/task/c;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    invoke-virtual {p1, v0}, Ldef/fb;->C(Landroid/content/Context;)Ljava/lang/Object;

    :goto_0
    return-void
.end method

.method static synthetic e(Lcom/mimikko/user/function/task/c;)V
    .locals 0

    .line 41
    invoke-direct {p0}, Lcom/mimikko/user/function/task/c;->acz()V

    return-void
.end method

.method static synthetic f(Lcom/mimikko/user/function/task/c;)Lcom/mimikko/user/function/task/a$a;
    .locals 0

    .line 41
    iget-object p0, p0, Lcom/mimikko/user/function/task/c;->dtS:Lcom/mimikko/user/function/task/a$a;

    return-object p0
.end method

.method static synthetic g(Lcom/mimikko/user/function/task/c;)V
    .locals 0

    .line 41
    invoke-direct {p0}, Lcom/mimikko/user/function/task/c;->acy()V

    return-void
.end method

.method private gW(Ljava/lang/String;)V
    .locals 1

    .line 346
    invoke-virtual {p0}, Lcom/mimikko/user/function/task/c;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, p1}, Ldef/bht;->a(Landroid/content/Context;Ljava/lang/CharSequence;)V

    return-void
.end method

.method public static la(Ljava/lang/String;)Lcom/mimikko/user/function/task/c;
    .locals 3

    .line 73
    new-instance v0, Lcom/mimikko/user/function/task/c;

    invoke-direct {v0}, Lcom/mimikko/user/function/task/c;-><init>()V

    .line 74
    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    const-string v2, "args_task_tag_id"

    .line 75
    invoke-virtual {v1, v2, p0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 76
    invoke-virtual {v0, v1}, Lcom/mimikko/user/function/task/c;->setArguments(Landroid/os/Bundle;)V

    return-object v0
.end method

.method public static synthetic lambda$0aHgIOGLxcI6tFyxaS8gg2n1538(Lcom/mimikko/user/function/task/c;Lcom/chad/library/adapter/base/BaseQuickAdapter;Landroid/view/View;I)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/mimikko/user/function/task/c;->r(Lcom/chad/library/adapter/base/BaseQuickAdapter;Landroid/view/View;I)V

    return-void
.end method

.method public static synthetic lambda$QrVwtUcDJlP4RdxCPaNBk_h5-50(Lcom/mimikko/user/function/task/c;)V
    .locals 0

    invoke-direct {p0}, Lcom/mimikko/user/function/task/c;->aBd()V

    return-void
.end method

.method private lb(Ljava/lang/String;)V
    .locals 3

    .line 246
    iget-object v0, p0, Lcom/mimikko/user/function/task/c;->dmn:Ldef/blo;

    invoke-interface {v0, p1}, Ldef/blo;->lw(Ljava/lang/String;)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Lcom/mimikko/user/function/task/c$2;

    .line 247
    invoke-virtual {p0}, Lcom/mimikko/user/function/task/c;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v2

    invoke-direct {v1, p0, v2, p1}, Lcom/mimikko/user/function/task/c$2;-><init>(Lcom/mimikko/user/function/task/c;Landroid/content/Context;Ljava/lang/String;)V

    .line 277
    invoke-virtual {p0}, Lcom/mimikko/user/function/task/c;->agL()Ldef/bnu;

    move-result-object p1

    .line 246
    invoke-static {v0, v1, p1}, Lcom/mimikko/common/network/a;->a(Lio/reactivex/Observable;Lio/reactivex/Observer;Ldef/bnu;)V

    return-void
.end method

.method private lc(Ljava/lang/String;)V
    .locals 4

    .line 281
    iget-object v0, p0, Lcom/mimikko/user/function/task/c;->dtR:Lcom/mimikko/user/function/task/TaskListAdapter;

    invoke-virtual {v0}, Lcom/mimikko/user/function/task/TaskListAdapter;->getData()Ljava/util/List;

    move-result-object v0

    .line 283
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/mimikko/user/function/task/d;

    .line 284
    iget-object v3, v2, Lcom/mimikko/user/function/task/d;->dtV:Ljava/lang/String;

    invoke-static {v3, p1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_0

    const/4 p1, 0x1

    .line 285
    iput-boolean p1, v2, Lcom/mimikko/user/function/task/d;->exchanged:Z

    goto :goto_0

    :cond_1
    const/4 v2, 0x0

    :goto_0
    if-eqz v2, :cond_2

    .line 290
    iget-object p1, p0, Lcom/mimikko/user/function/task/c;->dtS:Lcom/mimikko/user/function/task/a$a;

    if-eqz p1, :cond_2

    .line 291
    iget-object p1, p0, Lcom/mimikko/user/function/task/c;->dtS:Lcom/mimikko/user/function/task/a$a;

    invoke-interface {p1, v2}, Lcom/mimikko/user/function/task/a$a;->a(Lcom/mimikko/user/function/task/d;)V

    .line 292
    invoke-interface {v0, v2}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 294
    :cond_2
    iget-object p1, p0, Lcom/mimikko/user/function/task/c;->dtR:Lcom/mimikko/user/function/task/TaskListAdapter;

    invoke-virtual {p1}, Lcom/mimikko/user/function/task/TaskListAdapter;->notifyDataSetChanged()V

    return-void
.end method

.method private synthetic r(Lcom/chad/library/adapter/base/BaseQuickAdapter;Landroid/view/View;I)V
    .locals 2

    const-string p2, "TaskListFragment"

    .line 132
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, " setOnItemChildClickListener position = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p2, v0}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 133
    invoke-virtual {p1}, Lcom/chad/library/adapter/base/BaseQuickAdapter;->getData()Ljava/util/List;

    move-result-object p1

    .line 134
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p2

    if-ge p3, p2, :cond_0

    .line 135
    invoke-interface {p1, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/mimikko/user/function/task/d;

    .line 136
    invoke-direct {p0, p1}, Lcom/mimikko/user/function/task/c;->c(Lcom/mimikko/user/function/task/d;)V

    :cond_0
    return-void
.end method

.method private s(Landroid/widget/TextView;)V
    .locals 2

    const/high16 v0, 0x41900000    # 18.0f

    .line 324
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextSize(F)V

    .line 325
    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object v0

    invoke-virtual {v0}, Ldef/bja;->avd()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 326
    invoke-virtual {p0}, Lcom/mimikko/user/function/task/c;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/mimikko/user/b$f;->textColorBlackTint_custom:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    goto :goto_0

    .line 327
    :cond_0
    invoke-virtual {p0}, Lcom/mimikko/user/function/task/c;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/mimikko/user/b$f;->textColorBlackTint:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    .line 328
    :goto_0
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    return-void
.end method


# virtual methods
.method public ahz()V
    .locals 3

    const-string v0, "TaskListFragment"

    .line 148
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "fetchData: mTaskType="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/user/function/task/c;->dtT:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", hash="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/mimikko/user/function/task/c;->hashCode()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 149
    invoke-direct {p0}, Lcom/mimikko/user/function/task/c;->aCg()V

    return-void
.end method

.method public e(Lcom/mimikko/user/function/task/d;)V
    .locals 5

    const-string v0, "TaskListFragment"

    .line 298
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " addExchangedTask model = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/mimikko/user/function/task/d;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " isDataInitiated = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Lcom/mimikko/user/function/task/c;->cRX:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 300
    iget-boolean v0, p0, Lcom/mimikko/user/function/task/c;->cRX:Z

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/mimikko/user/function/task/c;->dtR:Lcom/mimikko/user/function/task/TaskListAdapter;

    invoke-virtual {v0}, Lcom/mimikko/user/function/task/TaskListAdapter;->aux()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 303
    :cond_0
    iget-object v0, p0, Lcom/mimikko/user/function/task/c;->dtR:Lcom/mimikko/user/function/task/TaskListAdapter;

    invoke-virtual {v0}, Lcom/mimikko/user/function/task/TaskListAdapter;->getData()Ljava/util/List;

    move-result-object v0

    const/4 v1, 0x0

    .line 305
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/mimikko/user/function/task/d;

    .line 306
    iget-object v4, p1, Lcom/mimikko/user/function/task/d;->dtV:Ljava/lang/String;

    iget-object v3, v3, Lcom/mimikko/user/function/task/d;->dtV:Ljava/lang/String;

    invoke-static {v4, v3}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_1

    const/4 v1, 0x1

    :cond_2
    if-nez v1, :cond_3

    .line 312
    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 313
    iget-object p1, p0, Lcom/mimikko/user/function/task/c;->dtR:Lcom/mimikko/user/function/task/TaskListAdapter;

    invoke-virtual {p1}, Lcom/mimikko/user/function/task/TaskListAdapter;->notifyDataSetChanged()V

    .line 314
    iget-object p1, p0, Lcom/mimikko/user/function/task/c;->cCD:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->clear()V

    .line 315
    iget-object p1, p0, Lcom/mimikko/user/function/task/c;->cCD:Ljava/util/List;

    invoke-interface {p1, v0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    :cond_3
    return-void

    :cond_4
    :goto_0
    return-void
.end method

.method protected getLayoutId()I
    .locals 1

    .line 82
    sget v0, Lcom/mimikko/user/b$l;->fragment_task_list:I

    return v0
.end method

.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 163
    iget-object v0, p0, Lcom/mimikko/user/function/task/c;->dtN:Landroid/widget/TextView;

    if-ne p1, v0, :cond_0

    .line 164
    iget-object p1, p0, Lcom/mimikko/user/function/task/c;->dtS:Lcom/mimikko/user/function/task/a$a;

    const-string v0, "6d0ae58a-e803-11e8-8998-00163e005af0"

    invoke-interface {p1, v0}, Lcom/mimikko/user/function/task/a$a;->kZ(Ljava/lang/String;)V

    goto :goto_0

    .line 165
    :cond_0
    iget-object v0, p0, Lcom/mimikko/user/function/task/c;->dtO:Landroid/widget/TextView;

    if-ne p1, v0, :cond_1

    .line 166
    iget-object p1, p0, Lcom/mimikko/user/function/task/c;->dtS:Lcom/mimikko/user/function/task/a$a;

    const-string v0, "7dfc795e-ec88-11e8-8998-00163e005af0"

    invoke-interface {p1, v0}, Lcom/mimikko/user/function/task/a$a;->kZ(Ljava/lang/String;)V

    goto :goto_0

    .line 167
    :cond_1
    iget-object v0, p0, Lcom/mimikko/user/function/task/c;->dtP:Landroid/widget/TextView;

    if-ne p1, v0, :cond_2

    .line 168
    iget-object p1, p0, Lcom/mimikko/user/function/task/c;->dtS:Lcom/mimikko/user/function/task/a$a;

    sget-object v0, Lcom/mimikko/user/function/task/c;->dtK:Ljava/lang/String;

    invoke-interface {p1, v0}, Lcom/mimikko/user/function/task/a$a;->kZ(Ljava/lang/String;)V

    :cond_2
    :goto_0
    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 1
    .param p1    # Landroid/os/Bundle;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 87
    invoke-super {p0, p1}, Ldef/bjq;->onCreate(Landroid/os/Bundle;)V

    .line 88
    new-instance p1, Lcom/mimikko/user/function/task/TaskListAdapter;

    iget-object v0, p0, Lcom/mimikko/user/function/task/c;->cCD:Ljava/util/List;

    invoke-direct {p1, v0}, Lcom/mimikko/user/function/task/TaskListAdapter;-><init>(Ljava/util/List;)V

    iput-object p1, p0, Lcom/mimikko/user/function/task/c;->dtR:Lcom/mimikko/user/function/task/TaskListAdapter;

    return-void
.end method

.method public onDestroy()V
    .locals 2

    const-string v0, "TaskListFragment"

    const-string v1, "onDestroy: "

    .line 358
    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 359
    invoke-super {p0}, Ldef/bjq;->onDestroy()V

    return-void
.end method

.method public onDestroyView()V
    .locals 2

    const-string v0, "TaskListFragment"

    const-string v1, "onDestroyView: "

    .line 351
    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 352
    invoke-direct {p0}, Lcom/mimikko/user/function/task/c;->acy()V

    .line 353
    invoke-super {p0}, Ldef/bjq;->onDestroyView()V

    return-void
.end method

.method public onDetach()V
    .locals 2

    const-string v0, "TaskListFragment"

    const-string v1, "onDetach: "

    .line 364
    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 365
    invoke-super {p0}, Ldef/bjq;->onDetach()V

    return-void
.end method

.method public onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V
    .locals 3
    .param p1    # Landroid/view/View;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Landroid/os/Bundle;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 93
    invoke-super {p0, p1, p2}, Ldef/bjq;->onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V

    .line 94
    sget p2, Lcom/mimikko/user/b$i;->rlv_task_list:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/support/v7/widget/RecyclerView;

    iput-object p2, p0, Lcom/mimikko/user/function/task/c;->dtM:Landroid/support/v7/widget/RecyclerView;

    .line 95
    sget p2, Lcom/mimikko/user/b$i;->tv_task_type_newbie:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    iput-object p2, p0, Lcom/mimikko/user/function/task/c;->dtN:Landroid/widget/TextView;

    .line 96
    sget p2, Lcom/mimikko/user/b$i;->tv_task_type_everyday:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    iput-object p2, p0, Lcom/mimikko/user/function/task/c;->dtO:Landroid/widget/TextView;

    .line 97
    sget p2, Lcom/mimikko/user/b$i;->tv_task_type_finished:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    iput-object p2, p0, Lcom/mimikko/user/function/task/c;->dtP:Landroid/widget/TextView;

    .line 98
    sget p2, Lcom/mimikko/user/b$i;->tv_task_type_desc:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/mimikko/user/function/task/c;->dtQ:Landroid/widget/TextView;

    .line 100
    iget-object p1, p0, Lcom/mimikko/user/function/task/c;->dtM:Landroid/support/v7/widget/RecyclerView;

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Landroid/support/v7/widget/RecyclerView;->setHasFixedSize(Z)V

    .line 101
    iget-object p1, p0, Lcom/mimikko/user/function/task/c;->dtM:Landroid/support/v7/widget/RecyclerView;

    new-instance v0, Landroid/support/v7/widget/LinearLayoutManager;

    invoke-virtual {p0}, Lcom/mimikko/user/function/task/c;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v1

    const/4 v2, 0x0

    invoke-direct {v0, v1, p2, v2}, Landroid/support/v7/widget/LinearLayoutManager;-><init>(Landroid/content/Context;IZ)V

    invoke-virtual {p1, v0}, Landroid/support/v7/widget/RecyclerView;->setLayoutManager(Landroid/support/v7/widget/RecyclerView$LayoutManager;)V

    .line 103
    iget-object p1, p0, Lcom/mimikko/user/function/task/c;->dtM:Landroid/support/v7/widget/RecyclerView;

    new-instance v0, Landroid/support/v7/widget/DefaultItemAnimator;

    invoke-direct {v0}, Landroid/support/v7/widget/DefaultItemAnimator;-><init>()V

    invoke-virtual {p1, v0}, Landroid/support/v7/widget/RecyclerView;->setItemAnimator(Landroid/support/v7/widget/RecyclerView$ItemAnimator;)V

    .line 105
    iget-object p1, p0, Lcom/mimikko/user/function/task/c;->dtN:Landroid/widget/TextView;

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 106
    iget-object p1, p0, Lcom/mimikko/user/function/task/c;->dtO:Landroid/widget/TextView;

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 107
    iget-object p1, p0, Lcom/mimikko/user/function/task/c;->dtP:Landroid/widget/TextView;

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 109
    iget-object p1, p0, Lcom/mimikko/user/function/task/c;->dtM:Landroid/support/v7/widget/RecyclerView;

    invoke-virtual {p1, p2}, Landroid/support/v7/widget/RecyclerView;->setVerticalFadingEdgeEnabled(Z)V

    .line 110
    iget-object p1, p0, Lcom/mimikko/user/function/task/c;->dtM:Landroid/support/v7/widget/RecyclerView;

    invoke-virtual {p0}, Lcom/mimikko/user/function/task/c;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object p2

    const/high16 v0, 0x41a00000    # 20.0f

    invoke-static {p2, v0}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/support/v7/widget/RecyclerView;->setFadingEdgeLength(I)V

    .line 111
    invoke-virtual {p0}, Lcom/mimikko/user/function/task/c;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object p1

    invoke-static {p1}, Lcom/mimikko/common/network/a;->cl(Landroid/content/Context;)Lretrofit2/Retrofit;

    move-result-object p1

    const-class p2, Ldef/blo;

    invoke-virtual {p1, p2}, Lretrofit2/Retrofit;->create(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ldef/blo;

    iput-object p1, p0, Lcom/mimikko/user/function/task/c;->dmn:Ldef/blo;

    .line 113
    invoke-direct {p0}, Lcom/mimikko/user/function/task/c;->aCh()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/mimikko/user/function/task/c;->dtT:Ljava/lang/String;

    .line 115
    iget-object p1, p0, Lcom/mimikko/user/function/task/c;->dtM:Landroid/support/v7/widget/RecyclerView;

    iget-object p2, p0, Lcom/mimikko/user/function/task/c;->dtR:Lcom/mimikko/user/function/task/TaskListAdapter;

    invoke-virtual {p1, p2}, Landroid/support/v7/widget/RecyclerView;->setAdapter(Landroid/support/v7/widget/RecyclerView$Adapter;)V

    const-string p1, "TaskListFragment"

    .line 117
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, " mTaskType = "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/mimikko/user/function/task/c;->dtT:Ljava/lang/String;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 118
    iget-object p1, p0, Lcom/mimikko/user/function/task/c;->dtO:Landroid/widget/TextView;

    const/16 p2, 0x8

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 119
    iget-object p1, p0, Lcom/mimikko/user/function/task/c;->dtT:Ljava/lang/String;

    const-string p2, "6d0ae58a-e803-11e8-8998-00163e005af0"

    invoke-static {p1, p2}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 120
    iget-object p1, p0, Lcom/mimikko/user/function/task/c;->dtN:Landroid/widget/TextView;

    invoke-direct {p0, p1}, Lcom/mimikko/user/function/task/c;->s(Landroid/widget/TextView;)V

    .line 121
    iget-object p1, p0, Lcom/mimikko/user/function/task/c;->dtQ:Landroid/widget/TextView;

    sget p2, Lcom/mimikko/user/b$q;->task_center_new_task_tip:I

    invoke-virtual {p0, p2}, Lcom/mimikko/user/function/task/c;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 122
    :cond_0
    iget-object p1, p0, Lcom/mimikko/user/function/task/c;->dtT:Ljava/lang/String;

    const-string p2, "7dfc795e-ec88-11e8-8998-00163e005af0"

    invoke-static {p1, p2}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 123
    iget-object p1, p0, Lcom/mimikko/user/function/task/c;->dtO:Landroid/widget/TextView;

    invoke-direct {p0, p1}, Lcom/mimikko/user/function/task/c;->s(Landroid/widget/TextView;)V

    goto :goto_0

    .line 124
    :cond_1
    iget-object p1, p0, Lcom/mimikko/user/function/task/c;->dtT:Ljava/lang/String;

    sget-object p2, Lcom/mimikko/user/function/task/c;->dtK:Ljava/lang/String;

    invoke-static {p1, p2}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 125
    iget-object p1, p0, Lcom/mimikko/user/function/task/c;->dtP:Landroid/widget/TextView;

    invoke-direct {p0, p1}, Lcom/mimikko/user/function/task/c;->s(Landroid/widget/TextView;)V

    .line 126
    iget-object p1, p0, Lcom/mimikko/user/function/task/c;->dtQ:Landroid/widget/TextView;

    sget p2, Lcom/mimikko/user/b$q;->task_center_finished_task_tip:I

    invoke-virtual {p0, p2}, Lcom/mimikko/user/function/task/c;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 129
    :cond_2
    :goto_0
    invoke-virtual {p0}, Lcom/mimikko/user/function/task/c;->getParentFragment()Landroid/support/v4/app/Fragment;

    move-result-object p1

    check-cast p1, Lcom/mimikko/user/function/task/a$a;

    iput-object p1, p0, Lcom/mimikko/user/function/task/c;->dtS:Lcom/mimikko/user/function/task/a$a;

    .line 131
    iget-object p1, p0, Lcom/mimikko/user/function/task/c;->dtR:Lcom/mimikko/user/function/task/TaskListAdapter;

    new-instance p2, Lcom/mimikko/user/function/task/-$$Lambda$c$0aHgIOGLxcI6tFyxaS8gg2n1538;

    invoke-direct {p2, p0}, Lcom/mimikko/user/function/task/-$$Lambda$c$0aHgIOGLxcI6tFyxaS8gg2n1538;-><init>(Lcom/mimikko/user/function/task/c;)V

    invoke-virtual {p1, p2}, Lcom/mimikko/user/function/task/TaskListAdapter;->setOnItemChildClickListener(Lcom/chad/library/adapter/base/BaseQuickAdapter$OnItemChildClickListener;)V

    .line 140
    iget-object p1, p0, Lcom/mimikko/user/function/task/c;->dtR:Lcom/mimikko/user/function/task/TaskListAdapter;

    new-instance p2, Lcom/mimikko/user/function/task/-$$Lambda$c$QrVwtUcDJlP4RdxCPaNBk_h5-50;

    invoke-direct {p2, p0}, Lcom/mimikko/user/function/task/-$$Lambda$c$QrVwtUcDJlP4RdxCPaNBk_h5-50;-><init>(Lcom/mimikko/user/function/task/c;)V

    invoke-virtual {p1, p2}, Lcom/mimikko/user/function/task/TaskListAdapter;->a(Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/j;)V

    .line 142
    iget-object p1, p0, Lcom/mimikko/user/function/task/c;->dtR:Lcom/mimikko/user/function/task/TaskListAdapter;

    invoke-virtual {p0}, Lcom/mimikko/user/function/task/c;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/mimikko/user/function/task/TaskListAdapter;->co(Landroid/content/Context;)V

    return-void
.end method
