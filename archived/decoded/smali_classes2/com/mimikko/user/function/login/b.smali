.class public Lcom/mimikko/user/function/login/b;
.super Ldef/big;
.source "LoginPresenter.java"

# interfaces
.implements Lcom/mimikko/user/function/login/a$b;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimikko/user/function/login/b$a;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ldef/big<",
        "Lcom/mimikko/user/function/login/a$a;",
        ">;",
        "Lcom/mimikko/user/function/login/a$b;"
    }
.end annotation


# instance fields
.field private final TAG:Ljava/lang/String;

.field private dmn:Ldef/blo;

.field private dqk:Lcom/mimikko/common/config/enums/LoginType;

.field private dql:Ldef/yt;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/yt<",
            "Lcom/mimikko/common/config/enums/LoginType;",
            ">;"
        }
    .end annotation
.end field

.field private dqm:Lcom/mimikko/user/function/login/b$a;

.field private dqn:Lcom/mimikko/user/beans/OAuthPayload;

.field private dqo:Lcom/mimikko/common/network/c;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/mimikko/common/network/c<",
            "Lcom/mimikko/user/beans/models/UserEntity;",
            ">;"
        }
    .end annotation
.end field

.field private dqp:Lcom/mimikko/common/network/c;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/mimikko/common/network/c<",
            "Lcom/mimikko/user/beans/models/UserEntity;",
            ">;"
        }
    .end annotation
.end field

.field private dqq:Lcom/mimikko/common/network/c;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/mimikko/common/network/c<",
            "Lcom/mimikko/common/bean/c<",
            "Lcom/mimikko/user/beans/UserInformation;",
            ">;>;"
        }
    .end annotation
.end field

.field private dqr:Lcom/umeng/socialize/UMAuthListener;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 74
    invoke-direct {p0}, Ldef/big;-><init>()V

    const-string v0, "LoginPresenter"

    .line 61
    iput-object v0, p0, Lcom/mimikko/user/function/login/b;->TAG:Ljava/lang/String;

    const/4 v0, 0x0

    .line 63
    iput-object v0, p0, Lcom/mimikko/user/function/login/b;->dqk:Lcom/mimikko/common/config/enums/LoginType;

    .line 71
    iput-object v0, p0, Lcom/mimikko/user/function/login/b;->dqn:Lcom/mimikko/user/beans/OAuthPayload;

    return-void
.end method

.method private static synthetic E(Ljava/lang/Throwable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 183
    invoke-virtual {p0}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method

.method private synthetic K(Landroid/graphics/Bitmap;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 182
    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object v0

    iget-object v1, p0, Lcom/mimikko/user/function/login/b;->cWJ:Ldef/bij;

    check-cast v1, Lcom/mimikko/user/function/login/a$a;

    invoke-interface {v1}, Lcom/mimikko/user/function/login/a$a;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Ldef/bja;->d(Landroid/content/Context;Landroid/graphics/Bitmap;)Z

    return-void
.end method

.method static synthetic a(Lcom/mimikko/user/function/login/b;Lcom/mimikko/common/config/enums/LoginType;)Lcom/mimikko/common/config/enums/LoginType;
    .locals 0

    .line 59
    iput-object p1, p0, Lcom/mimikko/user/function/login/b;->dqk:Lcom/mimikko/common/config/enums/LoginType;

    return-object p1
.end method

.method static synthetic a(Lcom/mimikko/user/function/login/b;)Lio/reactivex/disposables/CompositeDisposable;
    .locals 0

    .line 59
    iget-object p0, p0, Lcom/mimikko/user/function/login/b;->cWK:Lio/reactivex/disposables/CompositeDisposable;

    return-object p0
.end method

.method private a(Lcom/mimikko/user/beans/UserInformation;)V
    .locals 9
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "CheckResult"
        }
    .end annotation

    .line 155
    iget-object v0, p0, Lcom/mimikko/user/function/login/b;->cWJ:Ldef/bij;

    check-cast v0, Lcom/mimikko/user/function/login/a$a;

    invoke-interface {v0}, Lcom/mimikko/user/function/login/a$a;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 156
    invoke-static {}, Ldef/bma;->aCU()Ldef/bma;

    move-result-object v1

    invoke-virtual {v1}, Ldef/bma;->aCZ()Lcom/mimikko/user/theme/ThemeInfo;

    move-result-object v1

    .line 157
    new-instance v8, Lcom/mimikko/user/theme/ThemeInfo;

    invoke-virtual {p1}, Lcom/mimikko/user/beans/UserInformation;->getThemeTypeId()I

    move-result v3

    invoke-virtual {p1}, Lcom/mimikko/user/beans/UserInformation;->getFuzziness()I

    move-result v4

    .line 158
    invoke-virtual {p1}, Lcom/mimikko/user/beans/UserInformation;->getTransparency()I

    move-result v5

    invoke-virtual {p1}, Lcom/mimikko/user/beans/UserInformation;->getBackgroundUrl()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p1}, Lcom/mimikko/user/beans/UserInformation;->getThemeColor()I

    move-result v7

    move-object v2, v8

    invoke-direct/range {v2 .. v7}, Lcom/mimikko/user/theme/ThemeInfo;-><init>(IIILjava/lang/String;I)V

    const-string p1, "LoginPresenter"

    .line 160
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, " toUseTheme localThemeInfo : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Lcom/mimikko/user/theme/ThemeInfo;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " serverThemeInfo : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 161
    invoke-virtual {v8}, Lcom/mimikko/user/theme/ThemeInfo;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 160
    invoke-static {p1, v2}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 165
    :try_start_0
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "#"

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Lcom/mimikko/user/theme/ThemeInfo;->getPrimaryColor()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 167
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    const-string v2, "LoginPresenter"

    const-string v3, " toUseTheme ,"

    .line 168
    invoke-static {v2, v3, p1}, Ldef/bgl;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 169
    invoke-virtual {v1}, Lcom/mimikko/user/theme/ThemeInfo;->getPrimaryColor()I

    move-result p1

    invoke-virtual {v8, p1}, Lcom/mimikko/user/theme/ThemeInfo;->pt(I)V

    .line 172
    :goto_0
    invoke-virtual {v8}, Lcom/mimikko/user/theme/ThemeInfo;->aCP()Z

    move-result p1

    if-nez p1, :cond_1

    .line 173
    invoke-virtual {v8}, Lcom/mimikko/user/theme/ThemeInfo;->getImageUrl()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 174
    invoke-direct {p0}, Lcom/mimikko/user/function/login/b;->aAG()V

    return-void

    .line 178
    :cond_0
    invoke-virtual {v8}, Lcom/mimikko/user/theme/ThemeInfo;->getImageUrl()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lio/reactivex/Observable;->just(Ljava/lang/Object;)Lio/reactivex/Observable;

    move-result-object p1

    new-instance v1, Lcom/mimikko/user/function/login/-$$Lambda$b$GOO5wEgZK11qc6c1wh-6EcHrK90;

    invoke-direct {v1, v0}, Lcom/mimikko/user/function/login/-$$Lambda$b$GOO5wEgZK11qc6c1wh-6EcHrK90;-><init>(Landroid/content/Context;)V

    .line 179
    invoke-virtual {p1, v1}, Lio/reactivex/Observable;->map(Lio/reactivex/functions/Function;)Lio/reactivex/Observable;

    move-result-object p1

    .line 180
    invoke-static {}, Lio/reactivex/schedulers/Schedulers;->io()Lio/reactivex/Scheduler;

    move-result-object v1

    invoke-virtual {p1, v1}, Lio/reactivex/Observable;->subscribeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Observable;

    move-result-object p1

    .line 181
    invoke-static {}, Lio/reactivex/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/Scheduler;

    move-result-object v1

    invoke-virtual {p1, v1}, Lio/reactivex/Observable;->observeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Observable;

    move-result-object p1

    new-instance v1, Lcom/mimikko/user/function/login/-$$Lambda$b$Awy2bIm5g3JWVuHI19aC7O08NhU;

    invoke-direct {v1, p0}, Lcom/mimikko/user/function/login/-$$Lambda$b$Awy2bIm5g3JWVuHI19aC7O08NhU;-><init>(Lcom/mimikko/user/function/login/b;)V

    sget-object v2, Lcom/mimikko/user/function/login/-$$Lambda$b$6xGYdWt1WgK5hsyTbQjVreZQeQY;->INSTANCE:Lcom/mimikko/user/function/login/-$$Lambda$b$6xGYdWt1WgK5hsyTbQjVreZQeQY;

    .line 182
    invoke-virtual {p1, v1, v2}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/functions/Consumer;Lio/reactivex/functions/Consumer;)Lio/reactivex/disposables/Disposable;

    .line 184
    invoke-static {v0, v8}, Lcom/mimikko/user/theme/a;->a(Landroid/content/Context;Lcom/mimikko/user/theme/ThemeInfo;)V

    .line 185
    invoke-direct {p0}, Lcom/mimikko/user/function/login/b;->aAG()V

    goto :goto_1

    .line 187
    :cond_1
    invoke-virtual {v1}, Lcom/mimikko/user/theme/ThemeInfo;->aCP()Z

    move-result p1

    if-eqz p1, :cond_2

    .line 188
    invoke-direct {p0}, Lcom/mimikko/user/function/login/b;->aAG()V

    return-void

    .line 191
    :cond_2
    invoke-virtual {v1}, Lcom/mimikko/user/theme/ThemeInfo;->getImageUrl()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ldef/bgw;->ii(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_3

    .line 192
    invoke-direct {p0}, Lcom/mimikko/user/function/login/b;->aAG()V

    return-void

    :cond_3
    const-string p1, "LoginPresenter"

    const-string v2, "toUseTheme: upload custom theme"

    .line 195
    invoke-static {p1, v2}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 196
    new-instance p1, Lcom/mimikko/user/function/login/-$$Lambda$b$BlcGBv5ojX4Bc-99FxYBKHMep9I;

    invoke-direct {p1, p0}, Lcom/mimikko/user/function/login/-$$Lambda$b$BlcGBv5ojX4Bc-99FxYBKHMep9I;-><init>(Lcom/mimikko/user/function/login/b;)V

    invoke-static {v0, v1, p1}, Lcom/mimikko/user/theme/a;->a(Landroid/content/Context;Lcom/mimikko/user/theme/ThemeInfo;Lcom/mimikko/user/theme/a$a;)V

    :goto_1
    return-void
.end method

.method static synthetic a(Lcom/mimikko/user/function/login/b;Lcom/mimikko/user/beans/UserInformation;)V
    .locals 0

    .line 59
    invoke-direct {p0, p1}, Lcom/mimikko/user/function/login/b;->a(Lcom/mimikko/user/beans/UserInformation;)V

    return-void
.end method

.method private synthetic a(Lcom/umeng/socialize/bean/SHARE_MEDIA;Ljava/lang/Boolean;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 115
    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p2

    if-eqz p2, :cond_0

    .line 116
    iget-object p2, p0, Lcom/mimikko/user/function/login/b;->cWJ:Ldef/bij;

    check-cast p2, Lcom/mimikko/user/function/login/a$a;

    invoke-interface {p2}, Lcom/mimikko/user/function/login/a$a;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Lcom/umeng/socialize/UMShareAPI;->get(Landroid/content/Context;)Lcom/umeng/socialize/UMShareAPI;

    move-result-object p2

    iget-object v0, p0, Lcom/mimikko/user/function/login/b;->cWJ:Ldef/bij;

    check-cast v0, Lcom/mimikko/user/function/login/a$a;

    invoke-interface {v0}, Lcom/mimikko/user/function/login/a$a;->getContext()Landroid/content/Context;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    iget-object v1, p0, Lcom/mimikko/user/function/login/b;->dqr:Lcom/umeng/socialize/UMAuthListener;

    invoke-virtual {p2, v0, p1, v1}, Lcom/umeng/socialize/UMShareAPI;->getPlatformInfo(Landroid/app/Activity;Lcom/umeng/socialize/bean/SHARE_MEDIA;Lcom/umeng/socialize/UMAuthListener;)V

    :cond_0
    return-void
.end method

.method private aAG()V
    .locals 3

    .line 138
    iget-object v0, p0, Lcom/mimikko/user/function/login/b;->cWJ:Ldef/bij;

    if-nez v0, :cond_0

    return-void

    .line 141
    :cond_0
    iget-object v0, p0, Lcom/mimikko/user/function/login/b;->dqn:Lcom/mimikko/user/beans/OAuthPayload;

    if-nez v0, :cond_1

    .line 142
    iget-object v0, p0, Lcom/mimikko/user/function/login/b;->cWJ:Ldef/bij;

    check-cast v0, Lcom/mimikko/user/function/login/a$a;

    iget-object v1, p0, Lcom/mimikko/user/function/login/b;->cWJ:Ldef/bij;

    check-cast v1, Lcom/mimikko/user/function/login/a$a;

    invoke-interface {v1}, Lcom/mimikko/user/function/login/a$a;->getContext()Landroid/content/Context;

    move-result-object v1

    sget v2, Lcom/mimikko/user/b$q;->login_success:I

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/mimikko/user/function/login/a$a;->fB(Ljava/lang/String;)V

    .line 143
    iget-object v0, p0, Lcom/mimikko/user/function/login/b;->cWJ:Ldef/bij;

    check-cast v0, Lcom/mimikko/user/function/login/a$a;

    invoke-interface {v0}, Lcom/mimikko/user/function/login/a$a;->aAG()V

    goto :goto_0

    .line 145
    :cond_1
    iget-object v0, p0, Lcom/mimikko/user/function/login/b;->cWJ:Ldef/bij;

    check-cast v0, Lcom/mimikko/user/function/login/a$a;

    iget-object v1, p0, Lcom/mimikko/user/function/login/b;->cWJ:Ldef/bij;

    check-cast v1, Lcom/mimikko/user/function/login/a$a;

    invoke-interface {v1}, Lcom/mimikko/user/function/login/a$a;->getContext()Landroid/content/Context;

    move-result-object v1

    sget v2, Lcom/mimikko/user/b$q;->bind_success:I

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/mimikko/user/function/login/a$a;->fB(Ljava/lang/String;)V

    .line 146
    iget-object v0, p0, Lcom/mimikko/user/function/login/b;->cWJ:Ldef/bij;

    check-cast v0, Lcom/mimikko/user/function/login/a$a;

    invoke-interface {v0}, Lcom/mimikko/user/function/login/a$a;->aAG()V

    .line 149
    :goto_0
    iget-object v0, p0, Lcom/mimikko/user/function/login/b;->dql:Ldef/yt;

    iget-object v1, p0, Lcom/mimikko/user/function/login/b;->dqk:Lcom/mimikko/common/config/enums/LoginType;

    invoke-interface {v0, v1}, Ldef/yt;->set(Ljava/lang/Object;)V

    .line 150
    invoke-static {}, Ldef/bma;->aCU()Ldef/bma;

    move-result-object v0

    invoke-virtual {v0}, Ldef/bma;->aDa()V

    return-void
.end method

.method private aAK()V
    .locals 2

    .line 220
    iget-object v0, p0, Lcom/mimikko/user/function/login/b;->dqo:Lcom/mimikko/common/network/c;

    if-nez v0, :cond_0

    .line 221
    new-instance v0, Lcom/mimikko/user/function/login/b$1;

    iget-object v1, p0, Lcom/mimikko/user/function/login/b;->cWJ:Ldef/bij;

    check-cast v1, Lcom/mimikko/user/function/login/a$a;

    invoke-interface {v1}, Lcom/mimikko/user/function/login/a$a;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lcom/mimikko/user/function/login/b$1;-><init>(Lcom/mimikko/user/function/login/b;Landroid/content/Context;)V

    iput-object v0, p0, Lcom/mimikko/user/function/login/b;->dqo:Lcom/mimikko/common/network/c;

    :cond_0
    return-void
.end method

.method private aAL()V
    .locals 2

    .line 267
    new-instance v0, Lcom/mimikko/user/function/login/b$2;

    iget-object v1, p0, Lcom/mimikko/user/function/login/b;->cWJ:Ldef/bij;

    check-cast v1, Lcom/mimikko/user/function/login/a$a;

    invoke-interface {v1}, Lcom/mimikko/user/function/login/a$a;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lcom/mimikko/user/function/login/b$2;-><init>(Lcom/mimikko/user/function/login/b;Landroid/content/Context;)V

    iput-object v0, p0, Lcom/mimikko/user/function/login/b;->dqp:Lcom/mimikko/common/network/c;

    return-void
.end method

.method private aAM()V
    .locals 2

    .line 298
    new-instance v0, Lcom/mimikko/user/function/login/b$3;

    iget-object v1, p0, Lcom/mimikko/user/function/login/b;->cWJ:Ldef/bij;

    check-cast v1, Lcom/mimikko/user/function/login/a$a;

    invoke-interface {v1}, Lcom/mimikko/user/function/login/a$a;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lcom/mimikko/user/function/login/b$3;-><init>(Lcom/mimikko/user/function/login/b;Landroid/content/Context;)V

    iput-object v0, p0, Lcom/mimikko/user/function/login/b;->dqq:Lcom/mimikko/common/network/c;

    return-void
.end method

.method private aAN()V
    .locals 1

    .line 335
    new-instance v0, Lcom/mimikko/user/function/login/b$4;

    invoke-direct {v0, p0}, Lcom/mimikko/user/function/login/b$4;-><init>(Lcom/mimikko/user/function/login/b;)V

    iput-object v0, p0, Lcom/mimikko/user/function/login/b;->dqr:Lcom/umeng/socialize/UMAuthListener;

    return-void
.end method

.method private acl()V
    .locals 2

    .line 129
    iget-object v0, p0, Lcom/mimikko/user/function/login/b;->cWJ:Ldef/bij;

    check-cast v0, Lcom/mimikko/user/function/login/a$a;

    invoke-interface {v0}, Lcom/mimikko/user/function/login/a$a;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/mimikko/common/network/a;->cl(Landroid/content/Context;)Lretrofit2/Retrofit;

    move-result-object v0

    const-class v1, Ldef/blo;

    invoke-virtual {v0, v1}, Lretrofit2/Retrofit;->create(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldef/blo;

    iput-object v0, p0, Lcom/mimikko/user/function/login/b;->dmn:Ldef/blo;

    .line 130
    invoke-direct {p0}, Lcom/mimikko/user/function/login/b;->aAK()V

    .line 131
    invoke-direct {p0}, Lcom/mimikko/user/function/login/b;->aAL()V

    .line 132
    invoke-direct {p0}, Lcom/mimikko/user/function/login/b;->aAM()V

    .line 133
    invoke-direct {p0}, Lcom/mimikko/user/function/login/b;->aAN()V

    .line 134
    new-instance v0, Lcom/mimikko/user/function/login/b$a;

    iget-object v1, p0, Lcom/mimikko/user/function/login/b;->cWJ:Ldef/bij;

    check-cast v1, Lcom/mimikko/user/function/login/a$a;

    invoke-interface {v1}, Lcom/mimikko/user/function/login/a$a;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lcom/mimikko/user/function/login/b$a;-><init>(Lcom/mimikko/user/function/login/b;Landroid/content/Context;)V

    iput-object v0, p0, Lcom/mimikko/user/function/login/b;->dqm:Lcom/mimikko/user/function/login/b$a;

    return-void
.end method

.method private static synthetic am(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 179
    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object v0

    invoke-virtual {v0, p0, p1}, Ldef/bja;->ag(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method static synthetic b(Lcom/mimikko/user/function/login/b;)Ldef/bij;
    .locals 0

    .line 59
    iget-object p0, p0, Lcom/mimikko/user/function/login/b;->cWJ:Ldef/bij;

    return-object p0
.end method

.method static synthetic c(Lcom/mimikko/user/function/login/b;)Ldef/bij;
    .locals 0

    .line 59
    iget-object p0, p0, Lcom/mimikko/user/function/login/b;->cWJ:Ldef/bij;

    return-object p0
.end method

.method static synthetic d(Lcom/mimikko/user/function/login/b;)Ldef/bij;
    .locals 0

    .line 59
    iget-object p0, p0, Lcom/mimikko/user/function/login/b;->cWJ:Ldef/bij;

    return-object p0
.end method

.method static synthetic e(Lcom/mimikko/user/function/login/b;)Lcom/mimikko/user/beans/OAuthPayload;
    .locals 0

    .line 59
    iget-object p0, p0, Lcom/mimikko/user/function/login/b;->dqn:Lcom/mimikko/user/beans/OAuthPayload;

    return-object p0
.end method

.method static synthetic f(Lcom/mimikko/user/function/login/b;)Ldef/blo;
    .locals 0

    .line 59
    iget-object p0, p0, Lcom/mimikko/user/function/login/b;->dmn:Ldef/blo;

    return-object p0
.end method

.method private synthetic fw(Z)V
    .locals 0

    .line 196
    invoke-direct {p0}, Lcom/mimikko/user/function/login/b;->aAG()V

    return-void
.end method

.method static synthetic g(Lcom/mimikko/user/function/login/b;)Lcom/mimikko/common/network/c;
    .locals 0

    .line 59
    iget-object p0, p0, Lcom/mimikko/user/function/login/b;->dqp:Lcom/mimikko/common/network/c;

    return-object p0
.end method

.method static synthetic h(Lcom/mimikko/user/function/login/b;)Ldef/bij;
    .locals 0

    .line 59
    iget-object p0, p0, Lcom/mimikko/user/function/login/b;->cWJ:Ldef/bij;

    return-object p0
.end method

.method static synthetic i(Lcom/mimikko/user/function/login/b;)V
    .locals 0

    .line 59
    invoke-direct {p0}, Lcom/mimikko/user/function/login/b;->reset()V

    return-void
.end method

.method static synthetic j(Lcom/mimikko/user/function/login/b;)Lcom/mimikko/common/network/c;
    .locals 0

    .line 59
    iget-object p0, p0, Lcom/mimikko/user/function/login/b;->dqq:Lcom/mimikko/common/network/c;

    return-object p0
.end method

.method static synthetic k(Lcom/mimikko/user/function/login/b;)Ldef/bij;
    .locals 0

    .line 59
    iget-object p0, p0, Lcom/mimikko/user/function/login/b;->cWJ:Ldef/bij;

    return-object p0
.end method

.method private kL(Ljava/lang/String;)Lcom/mimikko/common/config/enums/LoginType;
    .locals 1

    .line 208
    invoke-static {p1}, Ldef/bhi;->is(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 209
    sget-object p1, Lcom/mimikko/common/config/enums/LoginType;->EMAIL:Lcom/mimikko/common/config/enums/LoginType;

    return-object p1

    .line 211
    :cond_0
    invoke-static {p1}, Ldef/bhi;->ir(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 212
    sget-object p1, Lcom/mimikko/common/config/enums/LoginType;->MOBILE_PHONE:Lcom/mimikko/common/config/enums/LoginType;

    return-object p1

    .line 214
    :cond_1
    sget-object p1, Lcom/mimikko/common/config/enums/LoginType;->ACCOUNT:Lcom/mimikko/common/config/enums/LoginType;

    return-object p1
.end method

.method static synthetic l(Lcom/mimikko/user/function/login/b;)Lio/reactivex/disposables/CompositeDisposable;
    .locals 0

    .line 59
    iget-object p0, p0, Lcom/mimikko/user/function/login/b;->cWK:Lio/reactivex/disposables/CompositeDisposable;

    return-object p0
.end method

.method public static synthetic lambda$6xGYdWt1WgK5hsyTbQjVreZQeQY(Ljava/lang/Throwable;)V
    .locals 0

    invoke-static {p0}, Lcom/mimikko/user/function/login/b;->E(Ljava/lang/Throwable;)V

    return-void
.end method

.method public static synthetic lambda$Awy2bIm5g3JWVuHI19aC7O08NhU(Lcom/mimikko/user/function/login/b;Landroid/graphics/Bitmap;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/user/function/login/b;->K(Landroid/graphics/Bitmap;)V

    return-void
.end method

.method public static synthetic lambda$BlcGBv5ojX4Bc-99FxYBKHMep9I(Lcom/mimikko/user/function/login/b;Z)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/user/function/login/b;->fw(Z)V

    return-void
.end method

.method public static synthetic lambda$GOO5wEgZK11qc6c1wh-6EcHrK90(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;
    .locals 0

    invoke-static {p0, p1}, Lcom/mimikko/user/function/login/b;->am(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic lambda$f0cXcy_zUP0YDMGinUp_lsiGAkU(Lcom/mimikko/user/function/login/b;Lcom/umeng/socialize/bean/SHARE_MEDIA;Ljava/lang/Boolean;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/mimikko/user/function/login/b;->a(Lcom/umeng/socialize/bean/SHARE_MEDIA;Ljava/lang/Boolean;)V

    return-void
.end method

.method static synthetic m(Lcom/mimikko/user/function/login/b;)Lio/reactivex/disposables/CompositeDisposable;
    .locals 0

    .line 59
    iget-object p0, p0, Lcom/mimikko/user/function/login/b;->cWK:Lio/reactivex/disposables/CompositeDisposable;

    return-object p0
.end method

.method static synthetic n(Lcom/mimikko/user/function/login/b;)Ldef/bij;
    .locals 0

    .line 59
    iget-object p0, p0, Lcom/mimikko/user/function/login/b;->cWJ:Ldef/bij;

    return-object p0
.end method

.method static synthetic o(Lcom/mimikko/user/function/login/b;)Ldef/bij;
    .locals 0

    .line 59
    iget-object p0, p0, Lcom/mimikko/user/function/login/b;->cWJ:Ldef/bij;

    return-object p0
.end method

.method static synthetic p(Lcom/mimikko/user/function/login/b;)Ldef/bij;
    .locals 0

    .line 59
    iget-object p0, p0, Lcom/mimikko/user/function/login/b;->cWJ:Ldef/bij;

    return-object p0
.end method

.method static synthetic q(Lcom/mimikko/user/function/login/b;)Lcom/mimikko/user/function/login/b$a;
    .locals 0

    .line 59
    iget-object p0, p0, Lcom/mimikko/user/function/login/b;->dqm:Lcom/mimikko/user/function/login/b$a;

    return-object p0
.end method

.method static synthetic r(Lcom/mimikko/user/function/login/b;)Ldef/bij;
    .locals 0

    .line 59
    iget-object p0, p0, Lcom/mimikko/user/function/login/b;->cWJ:Ldef/bij;

    return-object p0
.end method

.method private reset()V
    .locals 1

    .line 201
    iget-object v0, p0, Lcom/mimikko/user/function/login/b;->cWK:Lio/reactivex/disposables/CompositeDisposable;

    invoke-virtual {v0}, Lio/reactivex/disposables/CompositeDisposable;->clear()V

    .line 202
    iget-object v0, p0, Lcom/mimikko/user/function/login/b;->cWJ:Ldef/bij;

    if-eqz v0, :cond_0

    .line 203
    iget-object v0, p0, Lcom/mimikko/user/function/login/b;->cWJ:Ldef/bij;

    check-cast v0, Lcom/mimikko/user/function/login/a$a;

    invoke-interface {v0}, Lcom/mimikko/user/function/login/a$a;->aAH()V

    :cond_0
    return-void
.end method

.method static synthetic s(Lcom/mimikko/user/function/login/b;)Ldef/bij;
    .locals 0

    .line 59
    iget-object p0, p0, Lcom/mimikko/user/function/login/b;->cWJ:Ldef/bij;

    return-object p0
.end method

.method static synthetic t(Lcom/mimikko/user/function/login/b;)Ldef/bij;
    .locals 0

    .line 59
    iget-object p0, p0, Lcom/mimikko/user/function/login/b;->cWJ:Ldef/bij;

    return-object p0
.end method

.method static synthetic u(Lcom/mimikko/user/function/login/b;)Ldef/bij;
    .locals 0

    .line 59
    iget-object p0, p0, Lcom/mimikko/user/function/login/b;->cWJ:Ldef/bij;

    return-object p0
.end method

.method static synthetic v(Lcom/mimikko/user/function/login/b;)Ldef/bij;
    .locals 0

    .line 59
    iget-object p0, p0, Lcom/mimikko/user/function/login/b;->cWJ:Ldef/bij;

    return-object p0
.end method

.method static synthetic w(Lcom/mimikko/user/function/login/b;)Lio/reactivex/disposables/CompositeDisposable;
    .locals 0

    .line 59
    iget-object p0, p0, Lcom/mimikko/user/function/login/b;->cWK:Lio/reactivex/disposables/CompositeDisposable;

    return-object p0
.end method

.method static synthetic x(Lcom/mimikko/user/function/login/b;)Ldef/bij;
    .locals 0

    .line 59
    iget-object p0, p0, Lcom/mimikko/user/function/login/b;->cWJ:Ldef/bij;

    return-object p0
.end method

.method static synthetic y(Lcom/mimikko/user/function/login/b;)Ldef/bij;
    .locals 0

    .line 59
    iget-object p0, p0, Lcom/mimikko/user/function/login/b;->cWJ:Ldef/bij;

    return-object p0
.end method


# virtual methods
.method public a(Ljava/lang/String;Ljava/lang/String;Lcom/mimikko/user/beans/OAuthPayload;)V
    .locals 1

    .line 89
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 96
    :cond_0
    iput-object p3, p0, Lcom/mimikko/user/function/login/b;->dqn:Lcom/mimikko/user/beans/OAuthPayload;

    .line 97
    invoke-direct {p0, p1}, Lcom/mimikko/user/function/login/b;->kL(Ljava/lang/String;)Lcom/mimikko/common/config/enums/LoginType;

    move-result-object p3

    iput-object p3, p0, Lcom/mimikko/user/function/login/b;->dqk:Lcom/mimikko/common/config/enums/LoginType;

    .line 98
    invoke-static {}, Lcom/mimikko/user/function/login/c;->aAP()Lcom/mimikko/user/function/login/c;

    move-result-object p3

    invoke-virtual {p3, p1}, Lcom/mimikko/user/function/login/c;->kM(Ljava/lang/String;)V

    .line 99
    invoke-static {p2}, Lcom/mimikko/common/utils/f;->eE(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 100
    new-instance p3, Lcom/mimikko/user/beans/MultiTypeLoginForm;

    invoke-direct {p3, p1, p2}, Lcom/mimikko/user/beans/MultiTypeLoginForm;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 101
    new-instance p1, Lcom/mimikko/common/network/a$b;

    invoke-direct {p1, p3}, Lcom/mimikko/common/network/a$b;-><init>(Lcom/mimikko/common/network/d;)V

    invoke-virtual {p1}, Lcom/mimikko/common/network/a$b;->XH()Lokhttp3/ac;

    move-result-object p1

    .line 102
    iget-object p2, p0, Lcom/mimikko/user/function/login/b;->dmn:Ldef/blo;

    invoke-interface {p2, p1}, Ldef/blo;->d(Lokhttp3/ac;)Lio/reactivex/Observable;

    move-result-object p1

    iget-object p2, p0, Lcom/mimikko/user/function/login/b;->dqo:Lcom/mimikko/common/network/c;

    iget-object p3, p0, Lcom/mimikko/user/function/login/b;->cWJ:Ldef/bij;

    check-cast p3, Lcom/mimikko/user/function/login/a$a;

    invoke-interface {p3}, Lcom/mimikko/user/function/login/a$a;->agL()Ldef/bnu;

    move-result-object p3

    invoke-static {p1, p2, p3}, Lcom/mimikko/common/network/a;->a(Lio/reactivex/Observable;Lio/reactivex/Observer;Ldef/bnu;)V

    return-void

    .line 90
    :cond_1
    :goto_0
    iget-object p1, p0, Lcom/mimikko/user/function/login/b;->cWJ:Ldef/bij;

    if-eqz p1, :cond_2

    .line 91
    iget-object p1, p0, Lcom/mimikko/user/function/login/b;->cWJ:Ldef/bij;

    check-cast p1, Lcom/mimikko/user/function/login/a$a;

    iget-object p2, p0, Lcom/mimikko/user/function/login/b;->cWJ:Ldef/bij;

    check-cast p2, Lcom/mimikko/user/function/login/a$a;

    invoke-interface {p2}, Lcom/mimikko/user/function/login/a$a;->getContext()Landroid/content/Context;

    move-result-object p2

    sget p3, Lcom/mimikko/user/b$q;->login_account_pwd_not_null:I

    invoke-virtual {p2, p3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-interface {p1, p2}, Lcom/mimikko/user/function/login/a$a;->fB(Ljava/lang/String;)V

    :cond_2
    return-void
.end method

.method public b(Lcom/mimikko/user/beans/OAuthPayload;)V
    .locals 1

    .line 124
    invoke-static {p1}, Lcom/mimikko/common/network/a;->a(Lcom/mimikko/common/network/d;)Lcom/mimikko/common/network/a$b;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mimikko/common/network/a$b;->XH()Lokhttp3/ac;

    move-result-object p1

    .line 125
    iget-object v0, p0, Lcom/mimikko/user/function/login/b;->dmn:Ldef/blo;

    invoke-interface {v0, p1}, Ldef/blo;->c(Lokhttp3/ac;)Lio/reactivex/Observable;

    move-result-object p1

    iget-object v0, p0, Lcom/mimikko/user/function/login/b;->dqo:Lcom/mimikko/common/network/c;

    invoke-static {p1, v0}, Lcom/mimikko/common/network/a;->a(Lio/reactivex/Observable;Lio/reactivex/Observer;)V

    return-void
.end method

.method public c(Lcom/umeng/socialize/bean/SHARE_MEDIA;)V
    .locals 3

    .line 110
    iget-object v0, p0, Lcom/mimikko/user/function/login/b;->cWJ:Ldef/bij;

    if-eqz v0, :cond_0

    .line 111
    invoke-static {p1}, Lio/reactivex/Observable;->just(Ljava/lang/Object;)Lio/reactivex/Observable;

    move-result-object v0

    iget-object v1, p0, Lcom/mimikko/user/function/login/b;->cWJ:Ldef/bij;

    check-cast v1, Lcom/mimikko/user/function/login/a$a;

    .line 112
    invoke-interface {v1}, Lcom/mimikko/user/function/login/a$a;->getContext()Landroid/content/Context;

    move-result-object v1

    check-cast v1, Landroid/app/Activity;

    const-string v2, "android.permission.ACCESS_WIFI_STATE"

    invoke-static {v1, v2}, Lcom/mimikko/common/utils/e;->f(Landroid/app/Activity;Ljava/lang/String;)Lio/reactivex/ObservableTransformer;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->compose(Lio/reactivex/ObservableTransformer;)Lio/reactivex/Observable;

    move-result-object v0

    iget-object v1, p0, Lcom/mimikko/user/function/login/b;->cWJ:Ldef/bij;

    check-cast v1, Lcom/mimikko/user/function/login/a$a;

    .line 113
    invoke-interface {v1}, Lcom/mimikko/user/function/login/a$a;->agL()Ldef/bnu;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->compose(Lio/reactivex/ObservableTransformer;)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Lcom/mimikko/user/function/login/-$$Lambda$b$f0cXcy_zUP0YDMGinUp_lsiGAkU;

    invoke-direct {v1, p0, p1}, Lcom/mimikko/user/function/login/-$$Lambda$b$f0cXcy_zUP0YDMGinUp_lsiGAkU;-><init>(Lcom/mimikko/user/function/login/b;Lcom/umeng/socialize/bean/SHARE_MEDIA;)V

    sget-object p1, Lcom/mimikko/user/function/login/-$$Lambda$Jxp4LOjD5wh7hYvpBAWXzgH0LNY;->INSTANCE:Lcom/mimikko/user/function/login/-$$Lambda$Jxp4LOjD5wh7hYvpBAWXzgH0LNY;

    .line 114
    invoke-virtual {v0, v1, p1}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/functions/Consumer;Lio/reactivex/functions/Consumer;)Lio/reactivex/disposables/Disposable;

    :cond_0
    return-void
.end method

.method public init()V
    .locals 3

    .line 79
    invoke-direct {p0}, Lcom/mimikko/user/function/login/b;->acl()V

    .line 80
    iget-object v0, p0, Lcom/mimikko/user/function/login/b;->cWJ:Ldef/bij;

    check-cast v0, Lcom/mimikko/user/function/login/a$a;

    invoke-interface {v0}, Lcom/mimikko/user/function/login/a$a;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Ldef/bjo;->gH(Landroid/content/Context;)Ldef/yw;

    move-result-object v0

    const-string v1, "key_logintype"

    .line 81
    const-class v2, Lcom/mimikko/common/config/enums/LoginType;

    invoke-virtual {v0, v1, v2}, Ldef/yw;->d(Ljava/lang/String;Ljava/lang/Class;)Ldef/yt;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/user/function/login/b;->dql:Ldef/yt;

    return-void
.end method
