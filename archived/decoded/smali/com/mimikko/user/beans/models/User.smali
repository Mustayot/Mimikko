.class public abstract Lcom/mimikko/user/beans/models/User;
.super Ljava/lang/Object;
.source "User.java"


# annotations
.annotation runtime Lio/requery/Entity;
.end annotation

.annotation runtime Lio/requery/aj;
    name = "UserInfo"
.end annotation


# instance fields
.field avatar:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "Avatar"
    .end annotation
.end field

.field continuousSignDays:I
    .annotation runtime Ldef/zt;
        value = "ContinuousSignDays"
    .end annotation
.end field

.field email:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "Email"
    .end annotation
.end field

.field enable:Z
    .annotation runtime Ldef/zt;
        value = "Enable"
    .end annotation

    .annotation runtime Lio/requery/b;
        value = "true"
    .end annotation
.end field

.field extraInfo:Lcom/mimikko/user/beans/UserInformation;
    .annotation runtime Lio/requery/c;
        value = Ldef/bme;
    .end annotation
.end field

.field id:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "UserName"
    .end annotation
.end field

.field modifyUserName:Z
    .annotation runtime Ldef/zt;
        value = "IsModifyUserName"
    .end annotation
.end field

.field phonenum:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "PhoneNumber"
    .end annotation
.end field

.field qqOpenid:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "QqOpenId"
    .end annotation
.end field

.field signed:Z
    .annotation runtime Ldef/zt;
        value = "IsSign"
    .end annotation
.end field

.field signintime:Ljava/util/Date;
    .annotation runtime Ldef/zt;
        value = "CreationTime"
    .end annotation
.end field

.field token:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "Token"
    .end annotation
.end field

.field userid:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "UserId"
    .end annotation

    .annotation runtime Lio/requery/m;
    .end annotation
.end field

.field vip:Z

.field vipInfo:Lcom/mimikko/user/beans/UserVipInfo;
    .annotation runtime Lio/requery/c;
        value = Ldef/bmf;
    .end annotation
.end field

.field wbOpenid:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "WbOpenId"
    .end annotation
.end field

.field wxOpenid:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "WxOpenId"
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 46
    iput-boolean v0, p0, Lcom/mimikko/user/beans/models/User;->modifyUserName:Z

    const/4 v1, 0x0

    .line 49
    iput v1, p0, Lcom/mimikko/user/beans/models/User;->continuousSignDays:I

    .line 61
    iput-boolean v0, p0, Lcom/mimikko/user/beans/models/User;->enable:Z

    .line 65
    iput-boolean v1, p0, Lcom/mimikko/user/beans/models/User;->signed:Z

    .line 69
    iput-boolean v1, p0, Lcom/mimikko/user/beans/models/User;->vip:Z

    return-void
.end method


# virtual methods
.method public abstract getAvatar()Ljava/lang/String;
.end method

.method public abstract getContinuousSignDays()I
.end method

.method public abstract getEmail()Ljava/lang/String;
.end method

.method public abstract getExtraInfo()Lcom/mimikko/user/beans/UserInformation;
.end method

.method public abstract getId()Ljava/lang/String;
.end method

.method public abstract getPhonenum()Ljava/lang/String;
.end method

.method public abstract getQqOpenid()Ljava/lang/String;
.end method

.method public abstract getSignintime()Ljava/util/Date;
.end method

.method public abstract getToken()Ljava/lang/String;
.end method

.method public abstract getUserid()Ljava/lang/String;
.end method

.method public abstract getVipInfo()Lcom/mimikko/user/beans/UserVipInfo;
.end method

.method public abstract getWbOpenid()Ljava/lang/String;
.end method

.method public abstract getWxOpenid()Ljava/lang/String;
.end method

.method public abstract isEnable()Z
.end method

.method public abstract isModifyUserName()Z
.end method

.method public abstract isSigned()Z
.end method

.method public abstract isVip()Z
.end method
