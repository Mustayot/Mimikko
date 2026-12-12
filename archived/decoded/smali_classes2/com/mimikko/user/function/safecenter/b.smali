.class public Lcom/mimikko/user/function/safecenter/b;
.super Ldef/big;
.source "SecurityCenterPresenter.java"

# interfaces
.implements Lcom/mimikko/user/function/safecenter/a$a;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ldef/big<",
        "Lcom/mimikko/user/function/safecenter/a$b;",
        ">;",
        "Lcom/mimikko/user/function/safecenter/a$a;"
    }
.end annotation


# instance fields
.field private dmG:Ldef/blo;

.field private dqp:Lcom/mimikko/common/network/c;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/mimikko/common/network/c<",
            "Lcom/mimikko/user/beans/models/UserEntity;",
            ">;"
        }
    .end annotation
.end field

.field private dsY:Lcom/mimikko/user/beans/models/UserEntity;

.field private dsZ:Ldef/yt;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/yt<",
            "Lcom/mimikko/common/config/enums/LoginType;",
            ">;"
        }
    .end annotation
.end field

.field private dta:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/mimikko/user/beans/LoginMode;",
            ">;"
        }
    .end annotation
.end field

.field private dtb:Ljava/util/regex/Pattern;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 58
    invoke-direct {p0}, Ldef/big;-><init>()V

    .line 45
    invoke-static {}, Ldef/bma;->aCU()Ldef/bma;

    move-result-object v0

    invoke-virtual {v0}, Ldef/bma;->aCW()Lcom/mimikko/user/beans/models/UserEntity;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/user/function/safecenter/b;->dsY:Lcom/mimikko/user/beans/models/UserEntity;

    .line 51
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mimikko/user/function/safecenter/b;->dta:Ljava/util/List;

    return-void
.end method

.method static synthetic a(Lcom/mimikko/user/function/safecenter/b;)Lio/reactivex/disposables/CompositeDisposable;
    .locals 0

    .line 42
    iget-object p0, p0, Lcom/mimikko/user/function/safecenter/b;->cWK:Lio/reactivex/disposables/CompositeDisposable;

    return-object p0
.end method

.method static synthetic a(Lcom/mimikko/user/function/safecenter/b;I)Ljava/lang/String;
    .locals 0

    .line 42
    invoke-direct {p0, p1}, Lcom/mimikko/user/function/safecenter/b;->pf(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private aAL()V
    .locals 2

    .line 80
    new-instance v0, Lcom/mimikko/user/function/safecenter/b$1;

    iget-object v1, p0, Lcom/mimikko/user/function/safecenter/b;->cWJ:Ldef/bij;

    check-cast v1, Lcom/mimikko/user/function/safecenter/a$b;

    invoke-interface {v1}, Lcom/mimikko/user/function/safecenter/a$b;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lcom/mimikko/user/function/safecenter/b$1;-><init>(Lcom/mimikko/user/function/safecenter/b;Landroid/content/Context;)V

    iput-object v0, p0, Lcom/mimikko/user/function/safecenter/b;->dqp:Lcom/mimikko/common/network/c;

    return-void
.end method

.method private aBK()V
    .locals 3

    const/4 v0, 0x0

    .line 192
    :goto_0
    iget-object v1, p0, Lcom/mimikko/user/function/safecenter/b;->dta:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_4

    .line 193
    iget-object v1, p0, Lcom/mimikko/user/function/safecenter/b;->dta:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mimikko/user/beans/LoginMode;

    if-nez v0, :cond_0

    .line 195
    iget-object v2, p0, Lcom/mimikko/user/function/safecenter/b;->cWJ:Ldef/bij;

    check-cast v2, Lcom/mimikko/user/function/safecenter/a$b;

    invoke-interface {v2, v1}, Lcom/mimikko/user/function/safecenter/a$b;->b(Lcom/mimikko/user/beans/LoginMode;)V

    goto :goto_1

    :cond_0
    const/4 v2, 0x1

    if-ne v0, v2, :cond_1

    .line 197
    iget-object v2, p0, Lcom/mimikko/user/function/safecenter/b;->cWJ:Ldef/bij;

    check-cast v2, Lcom/mimikko/user/function/safecenter/a$b;

    invoke-interface {v2, v1}, Lcom/mimikko/user/function/safecenter/a$b;->c(Lcom/mimikko/user/beans/LoginMode;)V

    goto :goto_1

    :cond_1
    const/4 v2, 0x2

    if-ne v0, v2, :cond_2

    .line 199
    iget-object v2, p0, Lcom/mimikko/user/function/safecenter/b;->cWJ:Ldef/bij;

    check-cast v2, Lcom/mimikko/user/function/safecenter/a$b;

    invoke-interface {v2, v1}, Lcom/mimikko/user/function/safecenter/a$b;->d(Lcom/mimikko/user/beans/LoginMode;)V

    goto :goto_1

    :cond_2
    const/4 v2, 0x3

    if-ne v0, v2, :cond_3

    .line 201
    iget-object v2, p0, Lcom/mimikko/user/function/safecenter/b;->cWJ:Ldef/bij;

    check-cast v2, Lcom/mimikko/user/function/safecenter/a$b;

    invoke-interface {v2, v1}, Lcom/mimikko/user/function/safecenter/a$b;->e(Lcom/mimikko/user/beans/LoginMode;)V

    :cond_3
    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_4
    return-void
.end method

.method private aBL()V
    .locals 4

    .line 210
    iget-object v0, p0, Lcom/mimikko/user/function/safecenter/b;->dta:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 211
    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 212
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mimikko/user/beans/LoginMode;

    .line 213
    invoke-virtual {v1}, Lcom/mimikko/user/beans/LoginMode;->getType()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/mimikko/user/function/safecenter/b;->dsZ:Ldef/yt;

    invoke-interface {v3}, Ldef/yt;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/mimikko/common/config/enums/LoginType;

    invoke-virtual {v3}, Lcom/mimikko/common/config/enums/LoginType;->name()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 214
    iget-object v2, p0, Lcom/mimikko/user/function/safecenter/b;->cWJ:Ldef/bij;

    check-cast v2, Lcom/mimikko/user/function/safecenter/a$b;

    invoke-interface {v2, v1}, Lcom/mimikko/user/function/safecenter/a$b;->a(Lcom/mimikko/user/beans/LoginMode;)V

    .line 215
    invoke-interface {v0}, Ljava/util/Iterator;->remove()V

    goto :goto_0

    :cond_1
    return-void
.end method

.method private aBM()V
    .locals 7

    .line 225
    iget-object v0, p0, Lcom/mimikko/user/function/safecenter/b;->dta:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 227
    iget-object v0, p0, Lcom/mimikko/user/function/safecenter/b;->dta:Ljava/util/List;

    new-instance v1, Lcom/mimikko/user/beans/LoginMode;

    sget v2, Lcom/mimikko/user/b$q;->email:I

    invoke-direct {p0, v2}, Lcom/mimikko/user/function/safecenter/b;->pf(I)Ljava/lang/String;

    move-result-object v2

    sget v3, Lcom/mimikko/user/b$h;->ic_line_email:I

    .line 228
    invoke-virtual {p0, v3}, Lcom/mimikko/user/function/safecenter/b;->pg(I)Landroid/graphics/drawable/Drawable;

    move-result-object v3

    sget-object v4, Lcom/mimikko/common/config/enums/LoginType;->EMAIL:Lcom/mimikko/common/config/enums/LoginType;

    invoke-virtual {v4}, Lcom/mimikko/common/config/enums/LoginType;->name()Ljava/lang/String;

    move-result-object v4

    iget-object v5, p0, Lcom/mimikko/user/function/safecenter/b;->dsY:Lcom/mimikko/user/beans/models/UserEntity;

    invoke-virtual {v5}, Lcom/mimikko/user/beans/models/UserEntity;->getEmail()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    const/4 v6, 0x1

    xor-int/2addr v5, v6

    invoke-direct {v1, v2, v3, v4, v5}, Lcom/mimikko/user/beans/LoginMode;-><init>(Ljava/lang/String;Landroid/graphics/drawable/Drawable;Ljava/lang/String;Z)V

    .line 227
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 229
    iget-object v0, p0, Lcom/mimikko/user/function/safecenter/b;->dta:Ljava/util/List;

    new-instance v1, Lcom/mimikko/user/beans/LoginMode;

    sget v2, Lcom/mimikko/user/b$q;->phone:I

    invoke-direct {p0, v2}, Lcom/mimikko/user/function/safecenter/b;->pf(I)Ljava/lang/String;

    move-result-object v2

    sget v3, Lcom/mimikko/user/b$h;->ic_line_phone:I

    .line 230
    invoke-virtual {p0, v3}, Lcom/mimikko/user/function/safecenter/b;->pg(I)Landroid/graphics/drawable/Drawable;

    move-result-object v3

    sget-object v4, Lcom/mimikko/common/config/enums/LoginType;->MOBILE_PHONE:Lcom/mimikko/common/config/enums/LoginType;

    invoke-virtual {v4}, Lcom/mimikko/common/config/enums/LoginType;->name()Ljava/lang/String;

    move-result-object v4

    iget-object v5, p0, Lcom/mimikko/user/function/safecenter/b;->dsY:Lcom/mimikko/user/beans/models/UserEntity;

    invoke-virtual {v5}, Lcom/mimikko/user/beans/models/UserEntity;->getPhonenum()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    xor-int/2addr v5, v6

    invoke-direct {v1, v2, v3, v4, v5}, Lcom/mimikko/user/beans/LoginMode;-><init>(Ljava/lang/String;Landroid/graphics/drawable/Drawable;Ljava/lang/String;Z)V

    .line 229
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 231
    iget-object v0, p0, Lcom/mimikko/user/function/safecenter/b;->dta:Ljava/util/List;

    new-instance v1, Lcom/mimikko/user/beans/LoginMode;

    sget v2, Lcom/mimikko/user/b$q;->qq:I

    invoke-direct {p0, v2}, Lcom/mimikko/user/function/safecenter/b;->pf(I)Ljava/lang/String;

    move-result-object v2

    sget v3, Lcom/mimikko/user/b$h;->ic_line_qq:I

    .line 232
    invoke-virtual {p0, v3}, Lcom/mimikko/user/function/safecenter/b;->pg(I)Landroid/graphics/drawable/Drawable;

    move-result-object v3

    sget-object v4, Lcom/mimikko/common/config/enums/LoginType;->QQ:Lcom/mimikko/common/config/enums/LoginType;

    invoke-virtual {v4}, Lcom/mimikko/common/config/enums/LoginType;->name()Ljava/lang/String;

    move-result-object v4

    iget-object v5, p0, Lcom/mimikko/user/function/safecenter/b;->dsY:Lcom/mimikko/user/beans/models/UserEntity;

    invoke-virtual {v5}, Lcom/mimikko/user/beans/models/UserEntity;->getQqOpenid()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    xor-int/2addr v5, v6

    invoke-direct {v1, v2, v3, v4, v5}, Lcom/mimikko/user/beans/LoginMode;-><init>(Ljava/lang/String;Landroid/graphics/drawable/Drawable;Ljava/lang/String;Z)V

    .line 231
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 234
    iget-object v0, p0, Lcom/mimikko/user/function/safecenter/b;->dta:Ljava/util/List;

    new-instance v1, Lcom/mimikko/user/beans/LoginMode;

    sget v2, Lcom/mimikko/user/b$q;->weixin:I

    invoke-direct {p0, v2}, Lcom/mimikko/user/function/safecenter/b;->pf(I)Ljava/lang/String;

    move-result-object v2

    sget v3, Lcom/mimikko/user/b$h;->ic_line_wechat:I

    .line 235
    invoke-virtual {p0, v3}, Lcom/mimikko/user/function/safecenter/b;->pg(I)Landroid/graphics/drawable/Drawable;

    move-result-object v3

    sget-object v4, Lcom/mimikko/common/config/enums/LoginType;->WEIXIN:Lcom/mimikko/common/config/enums/LoginType;

    invoke-virtual {v4}, Lcom/mimikko/common/config/enums/LoginType;->name()Ljava/lang/String;

    move-result-object v4

    iget-object v5, p0, Lcom/mimikko/user/function/safecenter/b;->dsY:Lcom/mimikko/user/beans/models/UserEntity;

    invoke-virtual {v5}, Lcom/mimikko/user/beans/models/UserEntity;->getWxOpenid()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    xor-int/2addr v5, v6

    invoke-direct {v1, v2, v3, v4, v5}, Lcom/mimikko/user/beans/LoginMode;-><init>(Ljava/lang/String;Landroid/graphics/drawable/Drawable;Ljava/lang/String;Z)V

    .line 234
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 238
    iget-object v0, p0, Lcom/mimikko/user/function/safecenter/b;->dta:Ljava/util/List;

    new-instance v1, Lcom/mimikko/user/beans/LoginMode;

    sget v2, Lcom/mimikko/user/b$q;->user_password:I

    invoke-direct {p0, v2}, Lcom/mimikko/user/function/safecenter/b;->pf(I)Ljava/lang/String;

    move-result-object v2

    sget v3, Lcom/mimikko/user/b$h;->ic_line_lock:I

    .line 239
    invoke-virtual {p0, v3}, Lcom/mimikko/user/function/safecenter/b;->pg(I)Landroid/graphics/drawable/Drawable;

    move-result-object v3

    sget-object v4, Lcom/mimikko/common/config/enums/LoginType;->ACCOUNT:Lcom/mimikko/common/config/enums/LoginType;

    invoke-virtual {v4}, Lcom/mimikko/common/config/enums/LoginType;->name()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v1, v2, v3, v4, v6}, Lcom/mimikko/user/beans/LoginMode;-><init>(Ljava/lang/String;Landroid/graphics/drawable/Drawable;Ljava/lang/String;Z)V

    .line 238
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method static synthetic b(Lcom/mimikko/user/function/safecenter/b;)Ldef/bij;
    .locals 0

    .line 42
    iget-object p0, p0, Lcom/mimikko/user/function/safecenter/b;->cWJ:Ldef/bij;

    return-object p0
.end method

.method static synthetic c(Lcom/mimikko/user/function/safecenter/b;)Lcom/mimikko/user/beans/models/UserEntity;
    .locals 0

    .line 42
    iget-object p0, p0, Lcom/mimikko/user/function/safecenter/b;->dsY:Lcom/mimikko/user/beans/models/UserEntity;

    return-object p0
.end method

.method static synthetic d(Lcom/mimikko/user/function/safecenter/b;)Ldef/blo;
    .locals 0

    .line 42
    iget-object p0, p0, Lcom/mimikko/user/function/safecenter/b;->dmG:Ldef/blo;

    return-object p0
.end method

.method static synthetic e(Lcom/mimikko/user/function/safecenter/b;)Lcom/mimikko/common/network/c;
    .locals 0

    .line 42
    iget-object p0, p0, Lcom/mimikko/user/function/safecenter/b;->dqp:Lcom/mimikko/common/network/c;

    return-object p0
.end method

.method static synthetic f(Lcom/mimikko/user/function/safecenter/b;)Ljava/util/regex/Pattern;
    .locals 0

    .line 42
    iget-object p0, p0, Lcom/mimikko/user/function/safecenter/b;->dtb:Ljava/util/regex/Pattern;

    return-object p0
.end method

.method static synthetic g(Lcom/mimikko/user/function/safecenter/b;)Ldef/bij;
    .locals 0

    .line 42
    iget-object p0, p0, Lcom/mimikko/user/function/safecenter/b;->cWJ:Ldef/bij;

    return-object p0
.end method

.method private pf(I)Ljava/lang/String;
    .locals 1

    .line 245
    iget-object v0, p0, Lcom/mimikko/user/function/safecenter/b;->cWJ:Ldef/bij;

    check-cast v0, Lcom/mimikko/user/function/safecenter/a$b;

    invoke-interface {v0}, Lcom/mimikko/user/function/safecenter/a$b;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method


# virtual methods
.method public ZQ()V
    .locals 4

    .line 64
    iget-object v0, p0, Lcom/mimikko/user/function/safecenter/b;->cWJ:Ldef/bij;

    check-cast v0, Lcom/mimikko/user/function/safecenter/a$b;

    invoke-interface {v0}, Lcom/mimikko/user/function/safecenter/a$b;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/mimikko/common/network/a;->cl(Landroid/content/Context;)Lretrofit2/Retrofit;

    move-result-object v0

    const-class v1, Ldef/blo;

    invoke-virtual {v0, v1}, Lretrofit2/Retrofit;->create(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldef/blo;

    iput-object v0, p0, Lcom/mimikko/user/function/safecenter/b;->dmG:Ldef/blo;

    const-string v0, "\u9519\u8bef\u4fe1\u606f\uff1a(\\S+)"

    .line 66
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/user/function/safecenter/b;->dtb:Ljava/util/regex/Pattern;

    .line 68
    iget-object v0, p0, Lcom/mimikko/user/function/safecenter/b;->cWJ:Ldef/bij;

    check-cast v0, Lcom/mimikko/user/function/safecenter/a$b;

    invoke-interface {v0}, Lcom/mimikko/user/function/safecenter/a$b;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Ldef/bjo;->gH(Landroid/content/Context;)Ldef/yw;

    move-result-object v0

    const-string v1, "key_logintype"

    sget-object v2, Lcom/mimikko/common/config/enums/LoginType;->ACCOUNT:Lcom/mimikko/common/config/enums/LoginType;

    const-class v3, Lcom/mimikko/common/config/enums/LoginType;

    invoke-virtual {v0, v1, v2, v3}, Ldef/yw;->a(Ljava/lang/String;Ljava/lang/Enum;Ljava/lang/Class;)Ldef/yt;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/user/function/safecenter/b;->dsZ:Ldef/yt;

    .line 70
    iget-object v0, p0, Lcom/mimikko/user/function/safecenter/b;->dsY:Lcom/mimikko/user/beans/models/UserEntity;

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/safecenter/b;->c(Lcom/mimikko/user/beans/models/UserEntity;)V

    .line 72
    invoke-direct {p0}, Lcom/mimikko/user/function/safecenter/b;->aAL()V

    return-void
.end method

.method public c(Lcom/mimikko/user/beans/models/UserEntity;)V
    .locals 0

    if-nez p1, :cond_0

    return-void

    .line 178
    :cond_0
    iput-object p1, p0, Lcom/mimikko/user/function/safecenter/b;->dsY:Lcom/mimikko/user/beans/models/UserEntity;

    .line 180
    invoke-direct {p0}, Lcom/mimikko/user/function/safecenter/b;->aBM()V

    .line 182
    invoke-direct {p0}, Lcom/mimikko/user/function/safecenter/b;->aBL()V

    .line 184
    invoke-direct {p0}, Lcom/mimikko/user/function/safecenter/b;->aBK()V

    return-void
.end method

.method public d(Lcom/umeng/socialize/bean/SHARE_MEDIA;)V
    .locals 3

    .line 111
    iget-object v0, p0, Lcom/mimikko/user/function/safecenter/b;->cWJ:Ldef/bij;

    check-cast v0, Lcom/mimikko/user/function/safecenter/a$b;

    invoke-interface {v0}, Lcom/mimikko/user/function/safecenter/a$b;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/umeng/socialize/UMShareAPI;->get(Landroid/content/Context;)Lcom/umeng/socialize/UMShareAPI;

    move-result-object v0

    iget-object v1, p0, Lcom/mimikko/user/function/safecenter/b;->cWJ:Ldef/bij;

    check-cast v1, Landroid/app/Activity;

    new-instance v2, Lcom/mimikko/user/function/safecenter/b$2;

    invoke-direct {v2, p0}, Lcom/mimikko/user/function/safecenter/b$2;-><init>(Lcom/mimikko/user/function/safecenter/b;)V

    invoke-virtual {v0, v1, p1, v2}, Lcom/umeng/socialize/UMShareAPI;->getPlatformInfo(Landroid/app/Activity;Lcom/umeng/socialize/bean/SHARE_MEDIA;Lcom/umeng/socialize/UMAuthListener;)V

    return-void
.end method

.method public kW(Ljava/lang/String;)V
    .locals 2

    .line 142
    sget-object v0, Lcom/mimikko/user/enums/AuthType;->QQ:Lcom/mimikko/user/enums/AuthType;

    invoke-virtual {v0}, Lcom/mimikko/user/enums/AuthType;->name()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    sget-object v0, Lcom/mimikko/user/enums/AuthType;->WEIXIN:Lcom/mimikko/user/enums/AuthType;

    invoke-virtual {v0}, Lcom/mimikko/user/enums/AuthType;->name()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 158
    :cond_0
    iget-object v0, p0, Lcom/mimikko/user/function/safecenter/b;->dsY:Lcom/mimikko/user/beans/models/UserEntity;

    invoke-virtual {v0}, Lcom/mimikko/user/beans/models/UserEntity;->getPhonenum()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/mimikko/user/function/safecenter/b;->dsY:Lcom/mimikko/user/beans/models/UserEntity;

    invoke-virtual {v0}, Lcom/mimikko/user/beans/models/UserEntity;->getEmail()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 159
    sget-object v0, Lcom/mimikko/user/enums/VerifyType;->PHONE:Lcom/mimikko/user/enums/VerifyType;

    invoke-virtual {v0}, Lcom/mimikko/user/enums/VerifyType;->name()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 161
    iget-object v0, p0, Lcom/mimikko/user/function/safecenter/b;->cWJ:Ldef/bij;

    check-cast v0, Lcom/mimikko/user/function/safecenter/a$b;

    invoke-interface {v0, p1}, Lcom/mimikko/user/function/safecenter/a$b;->kU(Ljava/lang/String;)V

    goto :goto_1

    .line 162
    :cond_1
    sget-object v0, Lcom/mimikko/user/enums/VerifyType;->EMAIL:Lcom/mimikko/user/enums/VerifyType;

    invoke-virtual {v0}, Lcom/mimikko/user/enums/VerifyType;->name()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 164
    iget-object v0, p0, Lcom/mimikko/user/function/safecenter/b;->cWJ:Ldef/bij;

    check-cast v0, Lcom/mimikko/user/function/safecenter/a$b;

    invoke-interface {v0, p1}, Lcom/mimikko/user/function/safecenter/a$b;->kT(Ljava/lang/String;)V

    goto :goto_1

    .line 167
    :cond_2
    iget-object p1, p0, Lcom/mimikko/user/function/safecenter/b;->cWJ:Ldef/bij;

    check-cast p1, Lcom/mimikko/user/function/safecenter/a$b;

    iget-object v0, p0, Lcom/mimikko/user/function/safecenter/b;->cWJ:Ldef/bij;

    check-cast v0, Lcom/mimikko/user/function/safecenter/a$b;

    invoke-interface {v0}, Lcom/mimikko/user/function/safecenter/a$b;->getContext()Landroid/content/Context;

    move-result-object v0

    sget v1, Lcom/mimikko/user/b$q;->msg_not_together_unbind_phone_email:I

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0}, Lcom/mimikko/user/function/safecenter/a$b;->kS(Ljava/lang/String;)V

    goto :goto_1

    .line 143
    :cond_3
    :goto_0
    iget-object v0, p0, Lcom/mimikko/user/function/safecenter/b;->dsY:Lcom/mimikko/user/beans/models/UserEntity;

    invoke-virtual {v0}, Lcom/mimikko/user/beans/models/UserEntity;->getPhonenum()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_4

    .line 145
    iget-object v0, p0, Lcom/mimikko/user/function/safecenter/b;->cWJ:Ldef/bij;

    check-cast v0, Lcom/mimikko/user/function/safecenter/a$b;

    invoke-interface {v0, p1}, Lcom/mimikko/user/function/safecenter/a$b;->kU(Ljava/lang/String;)V

    goto :goto_1

    .line 147
    :cond_4
    iget-object v0, p0, Lcom/mimikko/user/function/safecenter/b;->dsY:Lcom/mimikko/user/beans/models/UserEntity;

    invoke-virtual {v0}, Lcom/mimikko/user/beans/models/UserEntity;->getEmail()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_5

    .line 149
    iget-object v0, p0, Lcom/mimikko/user/function/safecenter/b;->cWJ:Ldef/bij;

    check-cast v0, Lcom/mimikko/user/function/safecenter/a$b;

    invoke-interface {v0, p1}, Lcom/mimikko/user/function/safecenter/a$b;->kT(Ljava/lang/String;)V

    goto :goto_1

    .line 153
    :cond_5
    iget-object p1, p0, Lcom/mimikko/user/function/safecenter/b;->cWJ:Ldef/bij;

    check-cast p1, Lcom/mimikko/user/function/safecenter/a$b;

    invoke-interface {p1}, Lcom/mimikko/user/function/safecenter/a$b;->aBG()V

    .line 154
    iget-object p1, p0, Lcom/mimikko/user/function/safecenter/b;->cWJ:Ldef/bij;

    check-cast p1, Lcom/mimikko/user/function/safecenter/a$b;

    iget-object v0, p0, Lcom/mimikko/user/function/safecenter/b;->cWJ:Ldef/bij;

    check-cast v0, Lcom/mimikko/user/function/safecenter/a$b;

    invoke-interface {v0}, Lcom/mimikko/user/function/safecenter/a$b;->getContext()Landroid/content/Context;

    move-result-object v0

    sget v1, Lcom/mimikko/user/b$q;->msg_not_bind_phone_email_not_unbind_qq_weixin:I

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0}, Lcom/mimikko/user/function/safecenter/a$b;->kS(Ljava/lang/String;)V

    :cond_6
    :goto_1
    return-void
.end method

.method public pg(I)Landroid/graphics/drawable/Drawable;
    .locals 1

    .line 250
    iget-object v0, p0, Lcom/mimikko/user/function/safecenter/b;->cWJ:Ldef/bij;

    check-cast v0, Lcom/mimikko/user/function/safecenter/a$b;

    invoke-interface {v0}, Lcom/mimikko/user/function/safecenter/a$b;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    return-object p1
.end method
