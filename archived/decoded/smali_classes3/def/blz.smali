.class public Ldef/blz;
.super Ljava/lang/Object;
.source "UserInfoMaster.java"


# static fields
.field public static final TAG:Ljava/lang/String; = "UserInfoMaster"

.field private static volatile dvC:Ldef/blz;


# instance fields
.field private dvD:Ldef/yt;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/yt<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private dvE:Ldef/yt;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/yt<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private dvF:Ldef/yt;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/yt<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private dvG:Ldef/yt;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/yt<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private dvH:Ldef/yt;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/yt<",
            "Lcom/mimikko/common/config/enums/Career;",
            ">;"
        }
    .end annotation
.end field

.field private mContext:Landroid/content/Context;


# direct methods
.method private constructor <init>()V
    .locals 4

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 36
    invoke-static {}, Lcom/mimikko/common/App;->WY()Lcom/mimikko/common/App;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mimikko/common/App;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Ldef/blz;->mContext:Landroid/content/Context;

    .line 37
    iget-object v0, p0, Ldef/blz;->mContext:Landroid/content/Context;

    invoke-static {v0}, Ldef/bjo;->gK(Landroid/content/Context;)Ldef/yw;

    move-result-object v0

    const-string v1, "key_user_information"

    const-string v2, ""

    invoke-virtual {v0, v1, v2}, Ldef/yw;->B(Ljava/lang/String;Ljava/lang/String;)Ldef/yt;

    move-result-object v0

    iput-object v0, p0, Ldef/blz;->dvD:Ldef/yt;

    .line 38
    iget-object v0, p0, Ldef/blz;->mContext:Landroid/content/Context;

    invoke-static {v0}, Ldef/bjo;->gH(Landroid/content/Context;)Ldef/yw;

    move-result-object v0

    const-string v1, "key_launcher_name"

    const-string v2, ""

    invoke-virtual {v0, v1, v2}, Ldef/yw;->B(Ljava/lang/String;Ljava/lang/String;)Ldef/yt;

    move-result-object v0

    iput-object v0, p0, Ldef/blz;->dvE:Ldef/yt;

    .line 39
    iget-object v0, p0, Ldef/blz;->mContext:Landroid/content/Context;

    invoke-static {v0}, Ldef/bjo;->gH(Landroid/content/Context;)Ldef/yw;

    move-result-object v0

    const-string v1, "key_career"

    sget-object v2, Lcom/mimikko/common/config/enums/Career;->STUDENT:Lcom/mimikko/common/config/enums/Career;

    const-class v3, Lcom/mimikko/common/config/enums/Career;

    invoke-virtual {v0, v1, v2, v3}, Ldef/yw;->a(Ljava/lang/String;Ljava/lang/Enum;Ljava/lang/Class;)Ldef/yt;

    move-result-object v0

    iput-object v0, p0, Ldef/blz;->dvH:Ldef/yt;

    .line 40
    iget-object v0, p0, Ldef/blz;->mContext:Landroid/content/Context;

    invoke-static {v0}, Ldef/bjo;->gH(Landroid/content/Context;)Ldef/yw;

    move-result-object v0

    const-string v1, "key_birthday"

    const-string v2, ""

    invoke-virtual {v0, v1, v2}, Ldef/yw;->B(Ljava/lang/String;Ljava/lang/String;)Ldef/yt;

    move-result-object v0

    iput-object v0, p0, Ldef/blz;->dvF:Ldef/yt;

    .line 41
    iget-object v0, p0, Ldef/blz;->mContext:Landroid/content/Context;

    invoke-static {v0}, Ldef/bjo;->gK(Landroid/content/Context;)Ldef/yw;

    move-result-object v0

    const-string v1, "key_latest_login_accounts"

    const-string v2, ""

    invoke-virtual {v0, v1, v2}, Ldef/yw;->B(Ljava/lang/String;Ljava/lang/String;)Ldef/yt;

    move-result-object v0

    iput-object v0, p0, Ldef/blz;->dvG:Ldef/yt;

    return-void
.end method

.method public static aCQ()Ldef/blz;
    .locals 2

    .line 46
    sget-object v0, Ldef/blz;->dvC:Ldef/blz;

    if-nez v0, :cond_1

    .line 47
    const-class v0, Ldef/blz;

    monitor-enter v0

    .line 48
    :try_start_0
    sget-object v1, Ldef/blz;->dvC:Ldef/blz;

    if-nez v1, :cond_0

    .line 49
    new-instance v1, Ldef/blz;

    invoke-direct {v1}, Ldef/blz;-><init>()V

    sput-object v1, Ldef/blz;->dvC:Ldef/blz;

    .line 51
    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    .line 53
    :cond_1
    :goto_0
    sget-object v0, Ldef/blz;->dvC:Ldef/blz;

    return-object v0
.end method

.method private ly(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 90
    iget-object v0, p0, Ldef/blz;->mContext:Landroid/content/Context;

    sget v1, Lcom/mimikko/user/b$q;->dateformat_date_with_year_en:I

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Ldef/bgs;->ac(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Calendar;

    move-result-object p1

    if-nez p1, :cond_0

    const-string p1, "UserInfoMaster"

    const-string v0, "parseInitDate error..."

    .line 92
    invoke-static {p1, v0}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, ""

    return-object p1

    .line 95
    :cond_0
    invoke-virtual {p1}, Ljava/util/Calendar;->getTime()Ljava/util/Date;

    move-result-object p1

    iget-object v0, p0, Ldef/blz;->mContext:Landroid/content/Context;

    sget v1, Lcom/mimikko/user/b$q;->dateformat_date_with_year_zh:I

    .line 96
    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 95
    invoke-static {p1, v0}, Ldef/bgs;->a(Ljava/util/Date;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method


# virtual methods
.method public aCR()Lcom/mimikko/user/beans/UserInformation;
    .locals 3

    .line 57
    iget-object v0, p0, Ldef/blz;->dvD:Ldef/yt;

    invoke-interface {v0}, Ldef/yt;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 58
    new-instance v0, Lcom/google/gson/e;

    invoke-direct {v0}, Lcom/google/gson/e;-><init>()V

    .line 59
    iget-object v1, p0, Ldef/blz;->dvD:Ldef/yt;

    invoke-interface {v1}, Ldef/yt;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    const-class v2, Lcom/mimikko/user/beans/UserInformation;

    invoke-virtual {v0, v1, v2}, Lcom/google/gson/e;->e(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mimikko/user/beans/UserInformation;

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public aCS()V
    .locals 1

    .line 66
    iget-object v0, p0, Ldef/blz;->dvD:Ldef/yt;

    invoke-interface {v0}, Ldef/yt;->delete()V

    return-void
.end method

.method public aCT()Ljava/lang/String;
    .locals 1

    .line 107
    iget-object v0, p0, Ldef/blz;->dvG:Ldef/yt;

    invoke-interface {v0}, Ldef/yt;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method public e(Lcom/mimikko/user/beans/UserInformation;)V
    .locals 3

    if-eqz p1, :cond_2

    .line 70
    invoke-virtual {p1}, Lcom/mimikko/user/beans/UserInformation;->getBirthday()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 74
    :cond_0
    iget-object v0, p0, Ldef/blz;->dvE:Ldef/yt;

    invoke-virtual {p1}, Lcom/mimikko/user/beans/UserInformation;->getUIName()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ldef/yt;->set(Ljava/lang/Object;)V

    .line 75
    iget-object v0, p0, Ldef/blz;->dvH:Ldef/yt;

    invoke-virtual {p1}, Lcom/mimikko/user/beans/UserInformation;->getIdentity()I

    move-result v1

    invoke-static {v1}, Ldef/blw;->pv(I)Lcom/mimikko/common/config/enums/Career;

    move-result-object v1

    invoke-interface {v0, v1}, Ldef/yt;->set(Ljava/lang/Object;)V

    .line 76
    invoke-virtual {p1}, Lcom/mimikko/user/beans/UserInformation;->getBirthday()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0xa

    if-lt v0, v1, :cond_1

    .line 77
    iget-object v0, p0, Ldef/blz;->dvF:Ldef/yt;

    invoke-virtual {p1}, Lcom/mimikko/user/beans/UserInformation;->getBirthday()Ljava/lang/String;

    move-result-object p1

    const/4 v2, 0x0

    invoke-virtual {p1, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ldef/blz;->ly(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, p1}, Ldef/yt;->set(Ljava/lang/Object;)V

    :cond_1
    return-void

    :cond_2
    :goto_0
    const-string p1, "UserInfoMaster"

    const-string v0, "in setUserInfo UserInfo is empty"

    .line 71
    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public hm(Landroid/content/Context;)Lcom/mimikko/user/beans/UserInformation;
    .locals 3

    .line 82
    new-instance v0, Lcom/mimikko/user/beans/UserInformation;

    invoke-direct {v0}, Lcom/mimikko/user/beans/UserInformation;-><init>()V

    .line 83
    iget-object v1, p0, Ldef/blz;->dvE:Ldef/yt;

    invoke-interface {v1}, Ldef/yt;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v1, ""

    goto :goto_0

    :cond_0
    iget-object v1, p0, Ldef/blz;->dvE:Ldef/yt;

    invoke-interface {v1}, Ldef/yt;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    :goto_0
    invoke-virtual {v0, v1}, Lcom/mimikko/user/beans/UserInformation;->setUIName(Ljava/lang/String;)V

    .line 84
    iget-object v1, p0, Ldef/blz;->dvH:Ldef/yt;

    invoke-interface {v1}, Ldef/yt;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mimikko/common/config/enums/Career;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/mimikko/common/config/enums/Career;->getText(Landroid/content/res/Resources;)Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v1}, Ldef/blw;->ar(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {v0, p1}, Lcom/mimikko/user/beans/UserInformation;->setIdentity(I)V

    .line 85
    iget-object p1, p0, Ldef/blz;->dvF:Ldef/yt;

    invoke-interface {p1}, Ldef/yt;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_1

    const-string p1, ""

    goto :goto_1

    :cond_1
    iget-object p1, p0, Ldef/blz;->dvF:Ldef/yt;

    invoke-interface {p1}, Ldef/yt;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    :goto_1
    invoke-virtual {v0, p1}, Lcom/mimikko/user/beans/UserInformation;->setBirthday(Ljava/lang/String;)V

    return-object v0
.end method

.method public lz(Ljava/lang/String;)V
    .locals 1

    .line 100
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 103
    :cond_0
    iget-object v0, p0, Ldef/blz;->dvG:Ldef/yt;

    invoke-interface {v0, p1}, Ldef/yt;->set(Ljava/lang/Object;)V

    return-void
.end method
