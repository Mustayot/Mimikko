.class public Ldef/blm;
.super Ldef/bfv;
.source "RegisterByEmailFragment.java"


# instance fields
.field private cWK:Lio/reactivex/disposables/CompositeDisposable;

.field private dmA:Landroid/widget/EditText;

.field private dmB:Landroid/widget/EditText;

.field private dmC:Landroid/widget/Button;

.field private dmE:Landroid/widget/ImageView;

.field private dmG:Ldef/blo;

.field private dmH:Lcom/mimikko/common/network/c;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/mimikko/common/network/c<",
            "Ljava/lang/Void;",
            ">;"
        }
    .end annotation
.end field

.field private dmJ:Ljava/lang/Runnable;

.field private dmK:Landroid/os/CountDownTimer;

.field private dpn:Landroid/widget/ImageView;

.field private dpr:Landroid/widget/EditText;

.field private dsn:Landroid/support/v4/content/LocalBroadcastManager;

.field private dso:Landroid/content/BroadcastReceiver;

.field private dsp:Landroid/widget/EditText;

.field private dsq:Landroid/widget/EditText;

.field private dsr:Landroid/widget/EditText;

.field private dss:Landroid/widget/ImageView;

.field private dst:Landroid/widget/ImageView;

.field private dsu:Landroid/widget/ImageView;

.field private dsv:Landroid/widget/ImageView;

.field private dsw:Lcom/mimikko/common/network/c;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/mimikko/common/network/c<",
            "Lcom/mimikko/user/beans/models/UserEntity;",
            ">;"
        }
    .end annotation
.end field

.field private handler:Landroid/os/Handler;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 39
    invoke-direct {p0}, Ldef/bfv;-><init>()V

    .line 44
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    iput-object v0, p0, Ldef/blm;->handler:Landroid/os/Handler;

    .line 53
    new-instance v0, Lio/reactivex/disposables/CompositeDisposable;

    invoke-direct {v0}, Lio/reactivex/disposables/CompositeDisposable;-><init>()V

    iput-object v0, p0, Ldef/blm;->cWK:Lio/reactivex/disposables/CompositeDisposable;

    .line 61
    new-instance v0, Ldef/-$$Lambda$blm$fucnvUuxhOSoa6ZvlQSlCImfm8Q;

    invoke-direct {v0, p0}, Ldef/-$$Lambda$blm$fucnvUuxhOSoa6ZvlQSlCImfm8Q;-><init>(Ldef/blm;)V

    iput-object v0, p0, Ldef/blm;->dmJ:Ljava/lang/Runnable;

    return-void
.end method

.method private ZR()V
    .locals 2

    .line 100
    iget-object v0, p0, Ldef/blm;->dmC:Landroid/widget/Button;

    new-instance v1, Ldef/-$$Lambda$blm$PK0McnUccji8uyWq3nbxhAB1sMQ;

    invoke-direct {v1, p0}, Ldef/-$$Lambda$blm$PK0McnUccji8uyWq3nbxhAB1sMQ;-><init>(Ldef/blm;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 102
    invoke-direct {p0}, Ldef/blm;->adX()V

    return-void
.end method

.method static synthetic a(Ldef/blm;)Lio/reactivex/disposables/CompositeDisposable;
    .locals 0

    .line 39
    iget-object p0, p0, Ldef/blm;->cWK:Lio/reactivex/disposables/CompositeDisposable;

    return-object p0
.end method

.method private a(Landroid/widget/EditText;I)V
    .locals 0

    .line 286
    invoke-virtual {p1, p2}, Landroid/widget/EditText;->setTextColor(I)V

    .line 287
    invoke-virtual {p1, p2}, Landroid/widget/EditText;->setHintTextColor(I)V

    return-void
.end method

.method private aBB()V
    .locals 2

    .line 107
    new-instance v0, Ldef/blm$1;

    invoke-virtual {p0}, Ldef/blm;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Ldef/blm$1;-><init>(Ldef/blm;Landroid/content/Context;)V

    iput-object v0, p0, Ldef/blm;->dmH:Lcom/mimikko/common/network/c;

    return-void
.end method

.method private aBC()V
    .locals 2

    .line 131
    new-instance v0, Ldef/blm$2;

    invoke-virtual {p0}, Ldef/blm;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Ldef/blm$2;-><init>(Ldef/blm;Landroid/content/Context;)V

    iput-object v0, p0, Ldef/blm;->dsw:Lcom/mimikko/common/network/c;

    return-void
.end method

.method private aBD()V
    .locals 8

    .line 179
    iget-object v0, p0, Ldef/blm;->dmA:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    .line 180
    iget-object v0, p0, Ldef/blm;->dmB:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    .line 181
    iget-object v0, p0, Ldef/blm;->dsq:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    .line 182
    iget-object v0, p0, Ldef/blm;->dpr:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 183
    iget-object v1, p0, Ldef/blm;->dsr:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    .line 184
    iget-object v4, p0, Ldef/blm;->dsp:Landroid/widget/EditText;

    invoke-virtual {v4}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    .line 186
    invoke-static {v2}, Ldef/bhl;->ij(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_4

    invoke-static {v6}, Ldef/bhl;->ij(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_4

    invoke-static {v3}, Ldef/bhl;->ij(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_4

    .line 187
    invoke-static {v0}, Ldef/bhl;->ij(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_4

    invoke-static {v1}, Ldef/bhl;->ij(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_0

    goto :goto_0

    .line 192
    :cond_0
    invoke-static {v2}, Ldef/bhi;->is(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_1

    .line 193
    invoke-virtual {p0}, Ldef/blm;->getContext()Landroid/content/Context;

    move-result-object v0

    sget v1, Lcom/mimikko/user/b$q;->msg_info_regex_wrong_email:I

    invoke-static {v0, v1}, Ldef/bhl;->J(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ldef/blm;->fB(Ljava/lang/String;)V

    return-void

    .line 197
    :cond_1
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_2

    const-string v0, "\u9601\u4e0b,\u4e24\u6b21\u5bc6\u7801\u4e0d\u4e00\u81f4~"

    .line 198
    invoke-virtual {p0, v0}, Ldef/blm;->fB(Ljava/lang/String;)V

    return-void

    .line 202
    :cond_2
    invoke-virtual {p0}, Ldef/blm;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-static {v4, v3}, Ldef/bhl;->ac(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_3

    .line 203
    invoke-static {v0}, Lcom/mimikko/common/utils/f;->eE(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 204
    invoke-static {v1}, Lcom/mimikko/common/utils/f;->eE(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 205
    new-instance v0, Lcom/mimikko/user/beans/EmailSignInForm;

    move-object v1, v0

    invoke-direct/range {v1 .. v7}, Lcom/mimikko/user/beans/EmailSignInForm;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 206
    new-instance v1, Lcom/mimikko/common/network/a$b;

    invoke-direct {v1, v0}, Lcom/mimikko/common/network/a$b;-><init>(Lcom/mimikko/common/network/d;)V

    .line 207
    iget-object v0, p0, Ldef/blm;->dmG:Ldef/blo;

    invoke-virtual {v1}, Lcom/mimikko/common/network/a$b;->XH()Lokhttp3/ac;

    move-result-object v1

    invoke-interface {v0, v1}, Ldef/blo;->b(Lokhttp3/ac;)Lio/reactivex/Observable;

    move-result-object v0

    iget-object v1, p0, Ldef/blm;->dsw:Lcom/mimikko/common/network/c;

    invoke-static {v0, v1}, Lcom/mimikko/common/network/a;->a(Lio/reactivex/Observable;Lio/reactivex/Observer;)V

    :cond_3
    return-void

    .line 188
    :cond_4
    :goto_0
    invoke-virtual {p0}, Ldef/blm;->getContext()Landroid/content/Context;

    move-result-object v0

    sget v1, Lcom/mimikko/user/b$q;->msg_empty:I

    invoke-static {v0, v1}, Ldef/bhl;->J(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ldef/blm;->fB(Ljava/lang/String;)V

    return-void
.end method

.method private acl()V
    .locals 2

    .line 92
    invoke-virtual {p0}, Ldef/blm;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/mimikko/common/network/a;->cl(Landroid/content/Context;)Lretrofit2/Retrofit;

    move-result-object v0

    const-class v1, Ldef/blo;

    invoke-virtual {v0, v1}, Lretrofit2/Retrofit;->create(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldef/blo;

    iput-object v0, p0, Ldef/blm;->dmG:Ldef/blo;

    .line 94
    invoke-direct {p0}, Ldef/blm;->aBB()V

    .line 96
    invoke-direct {p0}, Ldef/blm;->aBC()V

    return-void
.end method

.method private adX()V
    .locals 3

    .line 167
    invoke-virtual {p0}, Ldef/blm;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    invoke-static {v0}, Landroid/support/v4/content/LocalBroadcastManager;->getInstance(Landroid/content/Context;)Landroid/support/v4/content/LocalBroadcastManager;

    move-result-object v0

    iput-object v0, p0, Ldef/blm;->dsn:Landroid/support/v4/content/LocalBroadcastManager;

    .line 168
    new-instance v0, Landroid/content/IntentFilter;

    const-string v1, "registerByEmail"

    invoke-direct {v0, v1}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 169
    new-instance v1, Ldef/blm$3;

    invoke-direct {v1, p0}, Ldef/blm$3;-><init>(Ldef/blm;)V

    iput-object v1, p0, Ldef/blm;->dso:Landroid/content/BroadcastReceiver;

    .line 175
    iget-object v1, p0, Ldef/blm;->dsn:Landroid/support/v4/content/LocalBroadcastManager;

    iget-object v2, p0, Ldef/blm;->dso:Landroid/content/BroadcastReceiver;

    invoke-virtual {v1, v2, v0}, Landroid/support/v4/content/LocalBroadcastManager;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)V

    return-void
.end method

.method private synthetic afE()V
    .locals 1

    const/4 v0, 0x1

    .line 61
    invoke-virtual {p0, v0}, Ldef/blm;->fk(Z)V

    return-void
.end method

.method private azA()V
    .locals 2

    .line 157
    iget-object v0, p0, Ldef/blm;->dmA:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 159
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1

    invoke-static {v0}, Ldef/bhi;->is(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    .line 163
    :cond_0
    iget-object v1, p0, Ldef/blm;->dmG:Ldef/blo;

    invoke-interface {v1, v0}, Ldef/blo;->lo(Ljava/lang/String;)Lio/reactivex/Observable;

    move-result-object v0

    iget-object v1, p0, Ldef/blm;->dmH:Lcom/mimikko/common/network/c;

    invoke-static {v0, v1}, Lcom/mimikko/common/network/a;->a(Lio/reactivex/Observable;Lio/reactivex/Observer;)V

    return-void

    .line 160
    :cond_1
    :goto_0
    invoke-virtual {p0}, Ldef/blm;->getContext()Landroid/content/Context;

    move-result-object v0

    sget v1, Lcom/mimikko/user/b$q;->msg_info_regex_wrong_email:I

    invoke-static {v0, v1}, Ldef/bhl;->J(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ldef/blm;->fB(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic b(Ldef/blm;)Ljava/lang/Runnable;
    .locals 0

    .line 39
    iget-object p0, p0, Ldef/blm;->dmJ:Ljava/lang/Runnable;

    return-object p0
.end method

.method private synthetic bJ(Landroid/view/View;)V
    .locals 0

    .line 100
    invoke-direct {p0}, Ldef/blm;->azA()V

    return-void
.end method

.method static synthetic c(Ldef/blm;)Landroid/os/Handler;
    .locals 0

    .line 39
    iget-object p0, p0, Ldef/blm;->handler:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic d(Ldef/blm;)V
    .locals 0

    .line 39
    invoke-direct {p0}, Ldef/blm;->aBD()V

    return-void
.end method

.method static synthetic e(Ldef/blm;)Landroid/widget/Button;
    .locals 0

    .line 39
    iget-object p0, p0, Ldef/blm;->dmC:Landroid/widget/Button;

    return-object p0
.end method

.method public static synthetic lambda$PK0McnUccji8uyWq3nbxhAB1sMQ(Ldef/blm;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Ldef/blm;->bJ(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic lambda$fucnvUuxhOSoa6ZvlQSlCImfm8Q(Ldef/blm;)V
    .locals 0

    invoke-direct {p0}, Ldef/blm;->afE()V

    return-void
.end method


# virtual methods
.method public azI()V
    .locals 7

    .line 226
    iget-object v0, p0, Ldef/blm;->dmK:Landroid/os/CountDownTimer;

    if-nez v0, :cond_0

    .line 227
    new-instance v0, Ldef/blm$4;

    const-wide/32 v3, 0xea60

    const-wide/16 v5, 0x3e8

    move-object v1, v0

    move-object v2, p0

    invoke-direct/range {v1 .. v6}, Ldef/blm$4;-><init>(Ldef/blm;JJ)V

    iput-object v0, p0, Ldef/blm;->dmK:Landroid/os/CountDownTimer;

    .line 240
    :cond_0
    iget-object v0, p0, Ldef/blm;->dmK:Landroid/os/CountDownTimer;

    invoke-virtual {v0}, Landroid/os/CountDownTimer;->start()Landroid/os/CountDownTimer;

    return-void
.end method

.method public cd(II)V
    .locals 2

    .line 270
    iget-object v0, p0, Ldef/blm;->dmE:Landroid/widget/ImageView;

    invoke-virtual {v0, p2}, Landroid/widget/ImageView;->setColorFilter(I)V

    .line 271
    iget-object v0, p0, Ldef/blm;->dss:Landroid/widget/ImageView;

    invoke-virtual {v0, p2}, Landroid/widget/ImageView;->setColorFilter(I)V

    .line 272
    iget-object v0, p0, Ldef/blm;->dst:Landroid/widget/ImageView;

    invoke-virtual {v0, p2}, Landroid/widget/ImageView;->setColorFilter(I)V

    .line 273
    iget-object v0, p0, Ldef/blm;->dpn:Landroid/widget/ImageView;

    invoke-virtual {v0, p2}, Landroid/widget/ImageView;->setColorFilter(I)V

    .line 274
    iget-object v0, p0, Ldef/blm;->dsu:Landroid/widget/ImageView;

    invoke-virtual {v0, p2}, Landroid/widget/ImageView;->setColorFilter(I)V

    .line 275
    iget-object v0, p0, Ldef/blm;->dsv:Landroid/widget/ImageView;

    invoke-virtual {v0, p2}, Landroid/widget/ImageView;->setColorFilter(I)V

    .line 276
    iget-object v0, p0, Ldef/blm;->dmC:Landroid/widget/Button;

    invoke-virtual {v0}, Landroid/widget/Button;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    sget-object v1, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {v0, p1, v1}, Landroid/graphics/drawable/Drawable;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    .line 277
    iget-object p1, p0, Ldef/blm;->dpr:Landroid/widget/EditText;

    invoke-direct {p0, p1, p2}, Ldef/blm;->a(Landroid/widget/EditText;I)V

    .line 278
    iget-object p1, p0, Ldef/blm;->dmA:Landroid/widget/EditText;

    invoke-direct {p0, p1, p2}, Ldef/blm;->a(Landroid/widget/EditText;I)V

    .line 279
    iget-object p1, p0, Ldef/blm;->dmB:Landroid/widget/EditText;

    invoke-direct {p0, p1, p2}, Ldef/blm;->a(Landroid/widget/EditText;I)V

    .line 280
    iget-object p1, p0, Ldef/blm;->dsq:Landroid/widget/EditText;

    invoke-direct {p0, p1, p2}, Ldef/blm;->a(Landroid/widget/EditText;I)V

    .line 281
    iget-object p1, p0, Ldef/blm;->dsr:Landroid/widget/EditText;

    invoke-direct {p0, p1, p2}, Ldef/blm;->a(Landroid/widget/EditText;I)V

    .line 282
    iget-object p1, p0, Ldef/blm;->dsp:Landroid/widget/EditText;

    invoke-direct {p0, p1, p2}, Ldef/blm;->a(Landroid/widget/EditText;I)V

    return-void
.end method

.method public fk(Z)V
    .locals 1

    .line 216
    iget-object v0, p0, Ldef/blm;->dmA:Landroid/widget/EditText;

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setEnabled(Z)V

    .line 217
    iget-object v0, p0, Ldef/blm;->dmB:Landroid/widget/EditText;

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setEnabled(Z)V

    .line 218
    iget-object v0, p0, Ldef/blm;->dsp:Landroid/widget/EditText;

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setEnabled(Z)V

    .line 219
    iget-object v0, p0, Ldef/blm;->dsq:Landroid/widget/EditText;

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setEnabled(Z)V

    .line 220
    iget-object v0, p0, Ldef/blm;->dpr:Landroid/widget/EditText;

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setEnabled(Z)V

    .line 221
    iget-object v0, p0, Ldef/blm;->dsr:Landroid/widget/EditText;

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setEnabled(Z)V

    .line 222
    iget-object v0, p0, Ldef/blm;->dmC:Landroid/widget/Button;

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setEnabled(Z)V

    return-void
.end method

.method public fl(Z)V
    .locals 1

    .line 212
    iget-object v0, p0, Ldef/blm;->dmC:Landroid/widget/Button;

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setEnabled(Z)V

    return-void
.end method

.method protected getLayoutId()I
    .locals 1

    .line 266
    sget v0, Lcom/mimikko/user/b$l;->fragment_register_by_email:I

    return v0
.end method

.method public onDestroy()V
    .locals 2

    .line 246
    iget-object v0, p0, Ldef/blm;->handler:Landroid/os/Handler;

    if-eqz v0, :cond_0

    iget-object v0, p0, Ldef/blm;->dmJ:Ljava/lang/Runnable;

    if-eqz v0, :cond_0

    .line 247
    iget-object v0, p0, Ldef/blm;->handler:Landroid/os/Handler;

    iget-object v1, p0, Ldef/blm;->dmJ:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 249
    :cond_0
    iget-object v0, p0, Ldef/blm;->dsn:Landroid/support/v4/content/LocalBroadcastManager;

    if-eqz v0, :cond_1

    iget-object v0, p0, Ldef/blm;->dso:Landroid/content/BroadcastReceiver;

    if-eqz v0, :cond_1

    .line 250
    iget-object v0, p0, Ldef/blm;->dsn:Landroid/support/v4/content/LocalBroadcastManager;

    iget-object v1, p0, Ldef/blm;->dso:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, v1}, Landroid/support/v4/content/LocalBroadcastManager;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 252
    :cond_1
    iget-object v0, p0, Ldef/blm;->dmK:Landroid/os/CountDownTimer;

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    .line 253
    iget-object v0, p0, Ldef/blm;->dmK:Landroid/os/CountDownTimer;

    invoke-virtual {v0}, Landroid/os/CountDownTimer;->cancel()V

    .line 254
    iput-object v1, p0, Ldef/blm;->dmK:Landroid/os/CountDownTimer;

    .line 256
    :cond_2
    iget-object v0, p0, Ldef/blm;->cWK:Lio/reactivex/disposables/CompositeDisposable;

    if-eqz v0, :cond_3

    .line 257
    iget-object v0, p0, Ldef/blm;->cWK:Lio/reactivex/disposables/CompositeDisposable;

    invoke-virtual {v0}, Lio/reactivex/disposables/CompositeDisposable;->clear()V

    .line 258
    iput-object v1, p0, Ldef/blm;->cWK:Lio/reactivex/disposables/CompositeDisposable;

    .line 260
    :cond_3
    invoke-super {p0}, Ldef/bfv;->onDestroy()V

    return-void
.end method

.method public onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V
    .locals 1
    .param p1    # Landroid/view/View;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Landroid/os/Bundle;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 65
    invoke-super {p0, p1, p2}, Ldef/bfv;->onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V

    .line 67
    sget p2, Lcom/mimikko/user/b$i;->et_register_email_content:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/EditText;

    iput-object p2, p0, Ldef/blm;->dmA:Landroid/widget/EditText;

    .line 68
    sget p2, Lcom/mimikko/user/b$i;->et_register_email_verify_code:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/EditText;

    iput-object p2, p0, Ldef/blm;->dmB:Landroid/widget/EditText;

    .line 69
    sget p2, Lcom/mimikko/user/b$i;->et_register_email_invitation_code:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/EditText;

    iput-object p2, p0, Ldef/blm;->dsp:Landroid/widget/EditText;

    .line 70
    sget p2, Lcom/mimikko/user/b$i;->tv_register_email_user_id:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/EditText;

    iput-object p2, p0, Ldef/blm;->dsq:Landroid/widget/EditText;

    .line 71
    sget p2, Lcom/mimikko/user/b$i;->et_register_email_pswd:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/EditText;

    iput-object p2, p0, Ldef/blm;->dpr:Landroid/widget/EditText;

    .line 72
    sget p2, Lcom/mimikko/user/b$i;->et_register_email_pswd_repeat:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/EditText;

    iput-object p2, p0, Ldef/blm;->dsr:Landroid/widget/EditText;

    .line 73
    sget p2, Lcom/mimikko/user/b$i;->btn_register_email_send_code:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/Button;

    iput-object p2, p0, Ldef/blm;->dmC:Landroid/widget/Button;

    .line 74
    sget p2, Lcom/mimikko/user/b$i;->iv_register_email_content:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/ImageView;

    iput-object p2, p0, Ldef/blm;->dmE:Landroid/widget/ImageView;

    .line 75
    sget p2, Lcom/mimikko/user/b$i;->iv_register_email_verify_code:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/ImageView;

    iput-object p2, p0, Ldef/blm;->dss:Landroid/widget/ImageView;

    .line 76
    sget p2, Lcom/mimikko/user/b$i;->iv_register_email_user_id:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/ImageView;

    iput-object p2, p0, Ldef/blm;->dst:Landroid/widget/ImageView;

    .line 77
    sget p2, Lcom/mimikko/user/b$i;->iv_register_email_pswd:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/ImageView;

    iput-object p2, p0, Ldef/blm;->dpn:Landroid/widget/ImageView;

    .line 78
    sget p2, Lcom/mimikko/user/b$i;->iv_register_email_pswd_repeat:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/ImageView;

    iput-object p2, p0, Ldef/blm;->dsu:Landroid/widget/ImageView;

    .line 79
    sget p2, Lcom/mimikko/user/b$i;->iv_register_email_invitation_code:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Ldef/blm;->dsv:Landroid/widget/ImageView;

    .line 81
    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object p1

    invoke-virtual {p1}, Ldef/bja;->avd()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 82
    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object p1

    invoke-virtual {p1}, Ldef/bja;->getSkinThemeColor()I

    move-result p1

    invoke-virtual {p0}, Ldef/blm;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    sget v0, Lcom/mimikko/user/b$f;->white:I

    invoke-virtual {p2, v0}, Landroid/content/res/Resources;->getColor(I)I

    move-result p2

    invoke-virtual {p0, p1, p2}, Ldef/blm;->cd(II)V

    .line 85
    :cond_0
    invoke-direct {p0}, Ldef/blm;->acl()V

    .line 87
    invoke-direct {p0}, Ldef/blm;->ZR()V

    return-void
.end method
