.class public Lcom/mimikko/user/beans/models/UserEntity;
.super Lcom/mimikko/user/beans/models/User;
.source "UserEntity.java"

# interfaces
.implements Lio/requery/v;


# static fields
.field public static final $TYPE:Lio/requery/meta/r;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/requery/meta/r<",
            "Lcom/mimikko/user/beans/models/UserEntity;",
            ">;"
        }
    .end annotation
.end field

.field public static final AVATAR:Lio/requery/meta/n;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/requery/meta/n<",
            "Lcom/mimikko/user/beans/models/UserEntity;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public static final CONTINUOUS_SIGN_DAYS:Lio/requery/meta/n;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/requery/meta/n<",
            "Lcom/mimikko/user/beans/models/UserEntity;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field public static final EMAIL:Lio/requery/meta/n;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/requery/meta/n<",
            "Lcom/mimikko/user/beans/models/UserEntity;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public static final ENABLE:Lio/requery/meta/n;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/requery/meta/n<",
            "Lcom/mimikko/user/beans/models/UserEntity;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field public static final EXTRA_INFO:Lio/requery/meta/n;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/requery/meta/n<",
            "Lcom/mimikko/user/beans/models/UserEntity;",
            "Lcom/mimikko/user/beans/UserInformation;",
            ">;"
        }
    .end annotation
.end field

.field public static final ID:Lio/requery/meta/n;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/requery/meta/n<",
            "Lcom/mimikko/user/beans/models/UserEntity;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public static final MODIFY_USER_NAME:Lio/requery/meta/n;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/requery/meta/n<",
            "Lcom/mimikko/user/beans/models/UserEntity;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field public static final PHONENUM:Lio/requery/meta/n;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/requery/meta/n<",
            "Lcom/mimikko/user/beans/models/UserEntity;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public static final QQ_OPENID:Lio/requery/meta/n;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/requery/meta/n<",
            "Lcom/mimikko/user/beans/models/UserEntity;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public static final SIGNED:Lio/requery/meta/n;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/requery/meta/n<",
            "Lcom/mimikko/user/beans/models/UserEntity;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field public static final SIGNINTIME:Lio/requery/meta/n;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/requery/meta/n<",
            "Lcom/mimikko/user/beans/models/UserEntity;",
            "Ljava/util/Date;",
            ">;"
        }
    .end annotation
.end field

.field public static final TOKEN:Lio/requery/meta/n;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/requery/meta/n<",
            "Lcom/mimikko/user/beans/models/UserEntity;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public static final USERID:Lio/requery/meta/n;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/requery/meta/n<",
            "Lcom/mimikko/user/beans/models/UserEntity;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public static final VIP:Lio/requery/meta/n;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/requery/meta/n<",
            "Lcom/mimikko/user/beans/models/UserEntity;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field public static final VIP_INFO:Lio/requery/meta/n;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/requery/meta/n<",
            "Lcom/mimikko/user/beans/models/UserEntity;",
            "Lcom/mimikko/user/beans/UserVipInfo;",
            ">;"
        }
    .end annotation
.end field

.field public static final WB_OPENID:Lio/requery/meta/n;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/requery/meta/n<",
            "Lcom/mimikko/user/beans/models/UserEntity;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public static final WX_OPENID:Lio/requery/meta/n;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/requery/meta/n<",
            "Lcom/mimikko/user/beans/models/UserEntity;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private $avatar_state:Lio/requery/proxy/PropertyState;

.field private $continuousSignDays_state:Lio/requery/proxy/PropertyState;

.field private $email_state:Lio/requery/proxy/PropertyState;

.field private $enable_state:Lio/requery/proxy/PropertyState;

.field private $extraInfo_state:Lio/requery/proxy/PropertyState;

.field private $id_state:Lio/requery/proxy/PropertyState;

.field private $modifyUserName_state:Lio/requery/proxy/PropertyState;

.field private $phonenum_state:Lio/requery/proxy/PropertyState;

.field private final transient $proxy:Lio/requery/proxy/i;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/requery/proxy/i<",
            "Lcom/mimikko/user/beans/models/UserEntity;",
            ">;"
        }
    .end annotation
.end field

.field private $qqOpenid_state:Lio/requery/proxy/PropertyState;

.field private $signed_state:Lio/requery/proxy/PropertyState;

.field private $signintime_state:Lio/requery/proxy/PropertyState;

.field private $token_state:Lio/requery/proxy/PropertyState;

.field private $userid_state:Lio/requery/proxy/PropertyState;

.field private $vipInfo_state:Lio/requery/proxy/PropertyState;

.field private $vip_state:Lio/requery/proxy/PropertyState;

.field private $wbOpenid_state:Lio/requery/proxy/PropertyState;

.field private $wxOpenid_state:Lio/requery/proxy/PropertyState;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .line 26
    new-instance v0, Lio/requery/meta/b;

    const-string v1, "userid"

    const-class v2, Ljava/lang/String;

    invoke-direct {v0, v1, v2}, Lio/requery/meta/b;-><init>(Ljava/lang/String;Ljava/lang/Class;)V

    new-instance v1, Lcom/mimikko/user/beans/models/UserEntity$2;

    invoke-direct {v1}, Lcom/mimikko/user/beans/models/UserEntity$2;-><init>()V

    .line 28
    invoke-virtual {v0, v1}, Lio/requery/meta/b;->b(Lio/requery/proxy/y;)Lio/requery/meta/b;

    move-result-object v0

    const-string v1, "userid"

    .line 39
    invoke-virtual {v0, v1}, Lio/requery/meta/b;->mo(Ljava/lang/String;)Lio/requery/meta/b;

    move-result-object v0

    new-instance v1, Lcom/mimikko/user/beans/models/UserEntity$1;

    invoke-direct {v1}, Lcom/mimikko/user/beans/models/UserEntity$1;-><init>()V

    .line 40
    invoke-virtual {v0, v1}, Lio/requery/meta/b;->c(Lio/requery/proxy/y;)Lio/requery/meta/b;

    move-result-object v0

    const/4 v1, 0x1

    .line 51
    invoke-virtual {v0, v1}, Lio/requery/meta/b;->ge(Z)Lio/requery/meta/b;

    move-result-object v0

    const/4 v2, 0x0

    .line 52
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gb(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 53
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gd(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 54
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gf(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 55
    invoke-virtual {v0, v1}, Lio/requery/meta/b;->gg(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 56
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gh(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 57
    invoke-virtual {v0}, Lio/requery/meta/b;->aGX()Lio/requery/meta/n;

    move-result-object v0

    sput-object v0, Lcom/mimikko/user/beans/models/UserEntity;->USERID:Lio/requery/meta/n;

    .line 59
    new-instance v0, Lio/requery/meta/b;

    const-string v3, "extraInfo"

    const-class v4, Lcom/mimikko/user/beans/UserInformation;

    invoke-direct {v0, v3, v4}, Lio/requery/meta/b;-><init>(Ljava/lang/String;Ljava/lang/Class;)V

    new-instance v3, Lcom/mimikko/user/beans/models/UserEntity$4;

    invoke-direct {v3}, Lcom/mimikko/user/beans/models/UserEntity$4;-><init>()V

    .line 61
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->b(Lio/requery/proxy/y;)Lio/requery/meta/b;

    move-result-object v0

    const-string v3, "extraInfo"

    .line 72
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->mo(Ljava/lang/String;)Lio/requery/meta/b;

    move-result-object v0

    new-instance v3, Lcom/mimikko/user/beans/models/UserEntity$3;

    invoke-direct {v3}, Lcom/mimikko/user/beans/models/UserEntity$3;-><init>()V

    .line 73
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->c(Lio/requery/proxy/y;)Lio/requery/meta/b;

    move-result-object v0

    .line 84
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gb(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 85
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gd(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 86
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gf(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 87
    invoke-virtual {v0, v1}, Lio/requery/meta/b;->gg(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 88
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gh(Z)Lio/requery/meta/b;

    move-result-object v0

    new-instance v3, Ldef/bme;

    invoke-direct {v3}, Ldef/bme;-><init>()V

    .line 89
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->a(Lio/requery/d;)Lio/requery/meta/b;

    move-result-object v0

    .line 90
    invoke-virtual {v0}, Lio/requery/meta/b;->aGX()Lio/requery/meta/n;

    move-result-object v0

    sput-object v0, Lcom/mimikko/user/beans/models/UserEntity;->EXTRA_INFO:Lio/requery/meta/n;

    .line 92
    new-instance v0, Lio/requery/meta/b;

    const-string v3, "vipInfo"

    const-class v4, Lcom/mimikko/user/beans/UserVipInfo;

    invoke-direct {v0, v3, v4}, Lio/requery/meta/b;-><init>(Ljava/lang/String;Ljava/lang/Class;)V

    new-instance v3, Lcom/mimikko/user/beans/models/UserEntity$6;

    invoke-direct {v3}, Lcom/mimikko/user/beans/models/UserEntity$6;-><init>()V

    .line 94
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->b(Lio/requery/proxy/y;)Lio/requery/meta/b;

    move-result-object v0

    const-string v3, "vipInfo"

    .line 105
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->mo(Ljava/lang/String;)Lio/requery/meta/b;

    move-result-object v0

    new-instance v3, Lcom/mimikko/user/beans/models/UserEntity$5;

    invoke-direct {v3}, Lcom/mimikko/user/beans/models/UserEntity$5;-><init>()V

    .line 106
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->c(Lio/requery/proxy/y;)Lio/requery/meta/b;

    move-result-object v0

    .line 117
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gb(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 118
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gd(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 119
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gf(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 120
    invoke-virtual {v0, v1}, Lio/requery/meta/b;->gg(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 121
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gh(Z)Lio/requery/meta/b;

    move-result-object v0

    new-instance v3, Ldef/bmf;

    invoke-direct {v3}, Ldef/bmf;-><init>()V

    .line 122
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->a(Lio/requery/d;)Lio/requery/meta/b;

    move-result-object v0

    .line 123
    invoke-virtual {v0}, Lio/requery/meta/b;->aGX()Lio/requery/meta/n;

    move-result-object v0

    sput-object v0, Lcom/mimikko/user/beans/models/UserEntity;->VIP_INFO:Lio/requery/meta/n;

    .line 125
    new-instance v0, Lio/requery/meta/b;

    const-string v3, "enable"

    sget-object v4, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    invoke-direct {v0, v3, v4}, Lio/requery/meta/b;-><init>(Ljava/lang/String;Ljava/lang/Class;)V

    new-instance v3, Lcom/mimikko/user/beans/models/UserEntity$8;

    invoke-direct {v3}, Lcom/mimikko/user/beans/models/UserEntity$8;-><init>()V

    .line 127
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->b(Lio/requery/proxy/y;)Lio/requery/meta/b;

    move-result-object v0

    const-string v3, "enable"

    .line 150
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->mo(Ljava/lang/String;)Lio/requery/meta/b;

    move-result-object v0

    new-instance v3, Lcom/mimikko/user/beans/models/UserEntity$7;

    invoke-direct {v3}, Lcom/mimikko/user/beans/models/UserEntity$7;-><init>()V

    .line 151
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->c(Lio/requery/proxy/y;)Lio/requery/meta/b;

    move-result-object v0

    .line 162
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gb(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 163
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gd(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 164
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gf(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 165
    invoke-virtual {v0, v1}, Lio/requery/meta/b;->gg(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 166
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gh(Z)Lio/requery/meta/b;

    move-result-object v0

    const-string v3, "true"

    .line 167
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->mm(Ljava/lang/String;)Lio/requery/meta/b;

    move-result-object v0

    .line 168
    invoke-virtual {v0}, Lio/requery/meta/b;->aGX()Lio/requery/meta/n;

    move-result-object v0

    sput-object v0, Lcom/mimikko/user/beans/models/UserEntity;->ENABLE:Lio/requery/meta/n;

    .line 170
    new-instance v0, Lio/requery/meta/b;

    const-string v3, "wbOpenid"

    const-class v4, Ljava/lang/String;

    invoke-direct {v0, v3, v4}, Lio/requery/meta/b;-><init>(Ljava/lang/String;Ljava/lang/Class;)V

    new-instance v3, Lcom/mimikko/user/beans/models/UserEntity$10;

    invoke-direct {v3}, Lcom/mimikko/user/beans/models/UserEntity$10;-><init>()V

    .line 172
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->b(Lio/requery/proxy/y;)Lio/requery/meta/b;

    move-result-object v0

    const-string v3, "wbOpenid"

    .line 183
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->mo(Ljava/lang/String;)Lio/requery/meta/b;

    move-result-object v0

    new-instance v3, Lcom/mimikko/user/beans/models/UserEntity$9;

    invoke-direct {v3}, Lcom/mimikko/user/beans/models/UserEntity$9;-><init>()V

    .line 184
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->c(Lio/requery/proxy/y;)Lio/requery/meta/b;

    move-result-object v0

    .line 195
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gb(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 196
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gd(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 197
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gf(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 198
    invoke-virtual {v0, v1}, Lio/requery/meta/b;->gg(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 199
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gh(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 200
    invoke-virtual {v0}, Lio/requery/meta/b;->aGX()Lio/requery/meta/n;

    move-result-object v0

    sput-object v0, Lcom/mimikko/user/beans/models/UserEntity;->WB_OPENID:Lio/requery/meta/n;

    .line 202
    new-instance v0, Lio/requery/meta/b;

    const-string v3, "email"

    const-class v4, Ljava/lang/String;

    invoke-direct {v0, v3, v4}, Lio/requery/meta/b;-><init>(Ljava/lang/String;Ljava/lang/Class;)V

    new-instance v3, Lcom/mimikko/user/beans/models/UserEntity$12;

    invoke-direct {v3}, Lcom/mimikko/user/beans/models/UserEntity$12;-><init>()V

    .line 204
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->b(Lio/requery/proxy/y;)Lio/requery/meta/b;

    move-result-object v0

    const-string v3, "email"

    .line 215
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->mo(Ljava/lang/String;)Lio/requery/meta/b;

    move-result-object v0

    new-instance v3, Lcom/mimikko/user/beans/models/UserEntity$11;

    invoke-direct {v3}, Lcom/mimikko/user/beans/models/UserEntity$11;-><init>()V

    .line 216
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->c(Lio/requery/proxy/y;)Lio/requery/meta/b;

    move-result-object v0

    .line 227
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gb(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 228
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gd(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 229
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gf(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 230
    invoke-virtual {v0, v1}, Lio/requery/meta/b;->gg(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 231
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gh(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 232
    invoke-virtual {v0}, Lio/requery/meta/b;->aGX()Lio/requery/meta/n;

    move-result-object v0

    sput-object v0, Lcom/mimikko/user/beans/models/UserEntity;->EMAIL:Lio/requery/meta/n;

    .line 234
    new-instance v0, Lio/requery/meta/b;

    const-string v3, "avatar"

    const-class v4, Ljava/lang/String;

    invoke-direct {v0, v3, v4}, Lio/requery/meta/b;-><init>(Ljava/lang/String;Ljava/lang/Class;)V

    new-instance v3, Lcom/mimikko/user/beans/models/UserEntity$14;

    invoke-direct {v3}, Lcom/mimikko/user/beans/models/UserEntity$14;-><init>()V

    .line 236
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->b(Lio/requery/proxy/y;)Lio/requery/meta/b;

    move-result-object v0

    const-string v3, "avatar"

    .line 247
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->mo(Ljava/lang/String;)Lio/requery/meta/b;

    move-result-object v0

    new-instance v3, Lcom/mimikko/user/beans/models/UserEntity$13;

    invoke-direct {v3}, Lcom/mimikko/user/beans/models/UserEntity$13;-><init>()V

    .line 248
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->c(Lio/requery/proxy/y;)Lio/requery/meta/b;

    move-result-object v0

    .line 259
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gb(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 260
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gd(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 261
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gf(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 262
    invoke-virtual {v0, v1}, Lio/requery/meta/b;->gg(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 263
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gh(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 264
    invoke-virtual {v0}, Lio/requery/meta/b;->aGX()Lio/requery/meta/n;

    move-result-object v0

    sput-object v0, Lcom/mimikko/user/beans/models/UserEntity;->AVATAR:Lio/requery/meta/n;

    .line 266
    new-instance v0, Lio/requery/meta/b;

    const-string v3, "id"

    const-class v4, Ljava/lang/String;

    invoke-direct {v0, v3, v4}, Lio/requery/meta/b;-><init>(Ljava/lang/String;Ljava/lang/Class;)V

    new-instance v3, Lcom/mimikko/user/beans/models/UserEntity$16;

    invoke-direct {v3}, Lcom/mimikko/user/beans/models/UserEntity$16;-><init>()V

    .line 268
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->b(Lio/requery/proxy/y;)Lio/requery/meta/b;

    move-result-object v0

    const-string v3, "id"

    .line 279
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->mo(Ljava/lang/String;)Lio/requery/meta/b;

    move-result-object v0

    new-instance v3, Lcom/mimikko/user/beans/models/UserEntity$15;

    invoke-direct {v3}, Lcom/mimikko/user/beans/models/UserEntity$15;-><init>()V

    .line 280
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->c(Lio/requery/proxy/y;)Lio/requery/meta/b;

    move-result-object v0

    .line 291
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gb(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 292
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gd(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 293
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gf(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 294
    invoke-virtual {v0, v1}, Lio/requery/meta/b;->gg(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 295
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gh(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 296
    invoke-virtual {v0}, Lio/requery/meta/b;->aGX()Lio/requery/meta/n;

    move-result-object v0

    sput-object v0, Lcom/mimikko/user/beans/models/UserEntity;->ID:Lio/requery/meta/n;

    .line 298
    new-instance v0, Lio/requery/meta/b;

    const-string v3, "continuousSignDays"

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-direct {v0, v3, v4}, Lio/requery/meta/b;-><init>(Ljava/lang/String;Ljava/lang/Class;)V

    new-instance v3, Lcom/mimikko/user/beans/models/UserEntity$18;

    invoke-direct {v3}, Lcom/mimikko/user/beans/models/UserEntity$18;-><init>()V

    .line 300
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->b(Lio/requery/proxy/y;)Lio/requery/meta/b;

    move-result-object v0

    const-string v3, "continuousSignDays"

    .line 321
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->mo(Ljava/lang/String;)Lio/requery/meta/b;

    move-result-object v0

    new-instance v3, Lcom/mimikko/user/beans/models/UserEntity$17;

    invoke-direct {v3}, Lcom/mimikko/user/beans/models/UserEntity$17;-><init>()V

    .line 322
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->c(Lio/requery/proxy/y;)Lio/requery/meta/b;

    move-result-object v0

    .line 333
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gb(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 334
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gd(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 335
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gf(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 336
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gg(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 337
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gh(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 338
    invoke-virtual {v0}, Lio/requery/meta/b;->aGX()Lio/requery/meta/n;

    move-result-object v0

    sput-object v0, Lcom/mimikko/user/beans/models/UserEntity;->CONTINUOUS_SIGN_DAYS:Lio/requery/meta/n;

    .line 340
    new-instance v0, Lio/requery/meta/b;

    const-string v3, "qqOpenid"

    const-class v4, Ljava/lang/String;

    invoke-direct {v0, v3, v4}, Lio/requery/meta/b;-><init>(Ljava/lang/String;Ljava/lang/Class;)V

    new-instance v3, Lcom/mimikko/user/beans/models/UserEntity$20;

    invoke-direct {v3}, Lcom/mimikko/user/beans/models/UserEntity$20;-><init>()V

    .line 342
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->b(Lio/requery/proxy/y;)Lio/requery/meta/b;

    move-result-object v0

    const-string v3, "qqOpenid"

    .line 353
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->mo(Ljava/lang/String;)Lio/requery/meta/b;

    move-result-object v0

    new-instance v3, Lcom/mimikko/user/beans/models/UserEntity$19;

    invoke-direct {v3}, Lcom/mimikko/user/beans/models/UserEntity$19;-><init>()V

    .line 354
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->c(Lio/requery/proxy/y;)Lio/requery/meta/b;

    move-result-object v0

    .line 365
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gb(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 366
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gd(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 367
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gf(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 368
    invoke-virtual {v0, v1}, Lio/requery/meta/b;->gg(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 369
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gh(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 370
    invoke-virtual {v0}, Lio/requery/meta/b;->aGX()Lio/requery/meta/n;

    move-result-object v0

    sput-object v0, Lcom/mimikko/user/beans/models/UserEntity;->QQ_OPENID:Lio/requery/meta/n;

    .line 372
    new-instance v0, Lio/requery/meta/b;

    const-string v3, "signintime"

    const-class v4, Ljava/util/Date;

    invoke-direct {v0, v3, v4}, Lio/requery/meta/b;-><init>(Ljava/lang/String;Ljava/lang/Class;)V

    new-instance v3, Lcom/mimikko/user/beans/models/UserEntity$22;

    invoke-direct {v3}, Lcom/mimikko/user/beans/models/UserEntity$22;-><init>()V

    .line 374
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->b(Lio/requery/proxy/y;)Lio/requery/meta/b;

    move-result-object v0

    const-string v3, "signintime"

    .line 385
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->mo(Ljava/lang/String;)Lio/requery/meta/b;

    move-result-object v0

    new-instance v3, Lcom/mimikko/user/beans/models/UserEntity$21;

    invoke-direct {v3}, Lcom/mimikko/user/beans/models/UserEntity$21;-><init>()V

    .line 386
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->c(Lio/requery/proxy/y;)Lio/requery/meta/b;

    move-result-object v0

    .line 397
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gb(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 398
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gd(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 399
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gf(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 400
    invoke-virtual {v0, v1}, Lio/requery/meta/b;->gg(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 401
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gh(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 402
    invoke-virtual {v0}, Lio/requery/meta/b;->aGX()Lio/requery/meta/n;

    move-result-object v0

    sput-object v0, Lcom/mimikko/user/beans/models/UserEntity;->SIGNINTIME:Lio/requery/meta/n;

    .line 404
    new-instance v0, Lio/requery/meta/b;

    const-string v3, "vip"

    sget-object v4, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    invoke-direct {v0, v3, v4}, Lio/requery/meta/b;-><init>(Ljava/lang/String;Ljava/lang/Class;)V

    new-instance v3, Lcom/mimikko/user/beans/models/UserEntity$24;

    invoke-direct {v3}, Lcom/mimikko/user/beans/models/UserEntity$24;-><init>()V

    .line 406
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->b(Lio/requery/proxy/y;)Lio/requery/meta/b;

    move-result-object v0

    const-string v3, "vip"

    .line 427
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->mo(Ljava/lang/String;)Lio/requery/meta/b;

    move-result-object v0

    new-instance v3, Lcom/mimikko/user/beans/models/UserEntity$23;

    invoke-direct {v3}, Lcom/mimikko/user/beans/models/UserEntity$23;-><init>()V

    .line 428
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->c(Lio/requery/proxy/y;)Lio/requery/meta/b;

    move-result-object v0

    .line 439
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gb(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 440
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gd(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 441
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gf(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 442
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gg(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 443
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gh(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 444
    invoke-virtual {v0}, Lio/requery/meta/b;->aGX()Lio/requery/meta/n;

    move-result-object v0

    sput-object v0, Lcom/mimikko/user/beans/models/UserEntity;->VIP:Lio/requery/meta/n;

    .line 446
    new-instance v0, Lio/requery/meta/b;

    const-string v3, "phonenum"

    const-class v4, Ljava/lang/String;

    invoke-direct {v0, v3, v4}, Lio/requery/meta/b;-><init>(Ljava/lang/String;Ljava/lang/Class;)V

    new-instance v3, Lcom/mimikko/user/beans/models/UserEntity$26;

    invoke-direct {v3}, Lcom/mimikko/user/beans/models/UserEntity$26;-><init>()V

    .line 448
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->b(Lio/requery/proxy/y;)Lio/requery/meta/b;

    move-result-object v0

    const-string v3, "phonenum"

    .line 459
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->mo(Ljava/lang/String;)Lio/requery/meta/b;

    move-result-object v0

    new-instance v3, Lcom/mimikko/user/beans/models/UserEntity$25;

    invoke-direct {v3}, Lcom/mimikko/user/beans/models/UserEntity$25;-><init>()V

    .line 460
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->c(Lio/requery/proxy/y;)Lio/requery/meta/b;

    move-result-object v0

    .line 471
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gb(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 472
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gd(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 473
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gf(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 474
    invoke-virtual {v0, v1}, Lio/requery/meta/b;->gg(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 475
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gh(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 476
    invoke-virtual {v0}, Lio/requery/meta/b;->aGX()Lio/requery/meta/n;

    move-result-object v0

    sput-object v0, Lcom/mimikko/user/beans/models/UserEntity;->PHONENUM:Lio/requery/meta/n;

    .line 478
    new-instance v0, Lio/requery/meta/b;

    const-string v3, "signed"

    sget-object v4, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    invoke-direct {v0, v3, v4}, Lio/requery/meta/b;-><init>(Ljava/lang/String;Ljava/lang/Class;)V

    new-instance v3, Lcom/mimikko/user/beans/models/UserEntity$28;

    invoke-direct {v3}, Lcom/mimikko/user/beans/models/UserEntity$28;-><init>()V

    .line 480
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->b(Lio/requery/proxy/y;)Lio/requery/meta/b;

    move-result-object v0

    const-string v3, "signed"

    .line 501
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->mo(Ljava/lang/String;)Lio/requery/meta/b;

    move-result-object v0

    new-instance v3, Lcom/mimikko/user/beans/models/UserEntity$27;

    invoke-direct {v3}, Lcom/mimikko/user/beans/models/UserEntity$27;-><init>()V

    .line 502
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->c(Lio/requery/proxy/y;)Lio/requery/meta/b;

    move-result-object v0

    .line 513
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gb(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 514
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gd(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 515
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gf(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 516
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gg(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 517
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gh(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 518
    invoke-virtual {v0}, Lio/requery/meta/b;->aGX()Lio/requery/meta/n;

    move-result-object v0

    sput-object v0, Lcom/mimikko/user/beans/models/UserEntity;->SIGNED:Lio/requery/meta/n;

    .line 520
    new-instance v0, Lio/requery/meta/b;

    const-string v3, "wxOpenid"

    const-class v4, Ljava/lang/String;

    invoke-direct {v0, v3, v4}, Lio/requery/meta/b;-><init>(Ljava/lang/String;Ljava/lang/Class;)V

    new-instance v3, Lcom/mimikko/user/beans/models/UserEntity$30;

    invoke-direct {v3}, Lcom/mimikko/user/beans/models/UserEntity$30;-><init>()V

    .line 522
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->b(Lio/requery/proxy/y;)Lio/requery/meta/b;

    move-result-object v0

    const-string v3, "wxOpenid"

    .line 533
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->mo(Ljava/lang/String;)Lio/requery/meta/b;

    move-result-object v0

    new-instance v3, Lcom/mimikko/user/beans/models/UserEntity$29;

    invoke-direct {v3}, Lcom/mimikko/user/beans/models/UserEntity$29;-><init>()V

    .line 534
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->c(Lio/requery/proxy/y;)Lio/requery/meta/b;

    move-result-object v0

    .line 545
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gb(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 546
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gd(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 547
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gf(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 548
    invoke-virtual {v0, v1}, Lio/requery/meta/b;->gg(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 549
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gh(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 550
    invoke-virtual {v0}, Lio/requery/meta/b;->aGX()Lio/requery/meta/n;

    move-result-object v0

    sput-object v0, Lcom/mimikko/user/beans/models/UserEntity;->WX_OPENID:Lio/requery/meta/n;

    .line 552
    new-instance v0, Lio/requery/meta/b;

    const-string v3, "token"

    const-class v4, Ljava/lang/String;

    invoke-direct {v0, v3, v4}, Lio/requery/meta/b;-><init>(Ljava/lang/String;Ljava/lang/Class;)V

    new-instance v3, Lcom/mimikko/user/beans/models/UserEntity$32;

    invoke-direct {v3}, Lcom/mimikko/user/beans/models/UserEntity$32;-><init>()V

    .line 554
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->b(Lio/requery/proxy/y;)Lio/requery/meta/b;

    move-result-object v0

    const-string v3, "token"

    .line 565
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->mo(Ljava/lang/String;)Lio/requery/meta/b;

    move-result-object v0

    new-instance v3, Lcom/mimikko/user/beans/models/UserEntity$31;

    invoke-direct {v3}, Lcom/mimikko/user/beans/models/UserEntity$31;-><init>()V

    .line 566
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->c(Lio/requery/proxy/y;)Lio/requery/meta/b;

    move-result-object v0

    .line 577
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gb(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 578
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gd(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 579
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gf(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 580
    invoke-virtual {v0, v1}, Lio/requery/meta/b;->gg(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 581
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gh(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 582
    invoke-virtual {v0}, Lio/requery/meta/b;->aGX()Lio/requery/meta/n;

    move-result-object v0

    sput-object v0, Lcom/mimikko/user/beans/models/UserEntity;->TOKEN:Lio/requery/meta/n;

    .line 584
    new-instance v0, Lio/requery/meta/b;

    const-string v3, "modifyUserName"

    sget-object v4, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    invoke-direct {v0, v3, v4}, Lio/requery/meta/b;-><init>(Ljava/lang/String;Ljava/lang/Class;)V

    new-instance v3, Lcom/mimikko/user/beans/models/UserEntity$34;

    invoke-direct {v3}, Lcom/mimikko/user/beans/models/UserEntity$34;-><init>()V

    .line 586
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->b(Lio/requery/proxy/y;)Lio/requery/meta/b;

    move-result-object v0

    const-string v3, "modifyUserName"

    .line 607
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->mo(Ljava/lang/String;)Lio/requery/meta/b;

    move-result-object v0

    new-instance v3, Lcom/mimikko/user/beans/models/UserEntity$33;

    invoke-direct {v3}, Lcom/mimikko/user/beans/models/UserEntity$33;-><init>()V

    .line 608
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->c(Lio/requery/proxy/y;)Lio/requery/meta/b;

    move-result-object v0

    .line 619
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gb(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 620
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gd(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 621
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gf(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 622
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gg(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 623
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gh(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 624
    invoke-virtual {v0}, Lio/requery/meta/b;->aGX()Lio/requery/meta/n;

    move-result-object v0

    sput-object v0, Lcom/mimikko/user/beans/models/UserEntity;->MODIFY_USER_NAME:Lio/requery/meta/n;

    .line 626
    new-instance v0, Lio/requery/meta/s;

    const-class v3, Lcom/mimikko/user/beans/models/UserEntity;

    const-string v4, "UserInfo"

    invoke-direct {v0, v3, v4}, Lio/requery/meta/s;-><init>(Ljava/lang/Class;Ljava/lang/String;)V

    const-class v3, Lcom/mimikko/user/beans/models/User;

    .line 627
    invoke-virtual {v0, v3}, Lio/requery/meta/s;->ar(Ljava/lang/Class;)Lio/requery/meta/s;

    move-result-object v0

    .line 628
    invoke-virtual {v0, v1}, Lio/requery/meta/s;->gj(Z)Lio/requery/meta/s;

    move-result-object v0

    .line 629
    invoke-virtual {v0, v2}, Lio/requery/meta/s;->gk(Z)Lio/requery/meta/s;

    move-result-object v0

    .line 630
    invoke-virtual {v0, v2}, Lio/requery/meta/s;->gl(Z)Lio/requery/meta/s;

    move-result-object v0

    .line 631
    invoke-virtual {v0, v2}, Lio/requery/meta/s;->gm(Z)Lio/requery/meta/s;

    move-result-object v0

    .line 632
    invoke-virtual {v0, v2}, Lio/requery/meta/s;->gn(Z)Lio/requery/meta/s;

    move-result-object v0

    new-instance v1, Lcom/mimikko/user/beans/models/UserEntity$36;

    invoke-direct {v1}, Lcom/mimikko/user/beans/models/UserEntity$36;-><init>()V

    .line 633
    invoke-virtual {v0, v1}, Lio/requery/meta/s;->e(Ldef/btu;)Lio/requery/meta/s;

    move-result-object v0

    new-instance v1, Lcom/mimikko/user/beans/models/UserEntity$35;

    invoke-direct {v1}, Lcom/mimikko/user/beans/models/UserEntity$35;-><init>()V

    .line 639
    invoke-virtual {v0, v1}, Lio/requery/meta/s;->a(Ldef/bts;)Lio/requery/meta/s;

    move-result-object v0

    sget-object v1, Lcom/mimikko/user/beans/models/UserEntity;->PHONENUM:Lio/requery/meta/n;

    .line 645
    invoke-virtual {v0, v1}, Lio/requery/meta/s;->a(Lio/requery/meta/a;)Lio/requery/meta/s;

    move-result-object v0

    sget-object v1, Lcom/mimikko/user/beans/models/UserEntity;->EXTRA_INFO:Lio/requery/meta/n;

    .line 646
    invoke-virtual {v0, v1}, Lio/requery/meta/s;->a(Lio/requery/meta/a;)Lio/requery/meta/s;

    move-result-object v0

    sget-object v1, Lcom/mimikko/user/beans/models/UserEntity;->QQ_OPENID:Lio/requery/meta/n;

    .line 647
    invoke-virtual {v0, v1}, Lio/requery/meta/s;->a(Lio/requery/meta/a;)Lio/requery/meta/s;

    move-result-object v0

    sget-object v1, Lcom/mimikko/user/beans/models/UserEntity;->ENABLE:Lio/requery/meta/n;

    .line 648
    invoke-virtual {v0, v1}, Lio/requery/meta/s;->a(Lio/requery/meta/a;)Lio/requery/meta/s;

    move-result-object v0

    sget-object v1, Lcom/mimikko/user/beans/models/UserEntity;->EMAIL:Lio/requery/meta/n;

    .line 649
    invoke-virtual {v0, v1}, Lio/requery/meta/s;->a(Lio/requery/meta/a;)Lio/requery/meta/s;

    move-result-object v0

    sget-object v1, Lcom/mimikko/user/beans/models/UserEntity;->WX_OPENID:Lio/requery/meta/n;

    .line 650
    invoke-virtual {v0, v1}, Lio/requery/meta/s;->a(Lio/requery/meta/a;)Lio/requery/meta/s;

    move-result-object v0

    sget-object v1, Lcom/mimikko/user/beans/models/UserEntity;->WB_OPENID:Lio/requery/meta/n;

    .line 651
    invoke-virtual {v0, v1}, Lio/requery/meta/s;->a(Lio/requery/meta/a;)Lio/requery/meta/s;

    move-result-object v0

    sget-object v1, Lcom/mimikko/user/beans/models/UserEntity;->SIGNED:Lio/requery/meta/n;

    .line 652
    invoke-virtual {v0, v1}, Lio/requery/meta/s;->a(Lio/requery/meta/a;)Lio/requery/meta/s;

    move-result-object v0

    sget-object v1, Lcom/mimikko/user/beans/models/UserEntity;->CONTINUOUS_SIGN_DAYS:Lio/requery/meta/n;

    .line 653
    invoke-virtual {v0, v1}, Lio/requery/meta/s;->a(Lio/requery/meta/a;)Lio/requery/meta/s;

    move-result-object v0

    sget-object v1, Lcom/mimikko/user/beans/models/UserEntity;->USERID:Lio/requery/meta/n;

    .line 654
    invoke-virtual {v0, v1}, Lio/requery/meta/s;->a(Lio/requery/meta/a;)Lio/requery/meta/s;

    move-result-object v0

    sget-object v1, Lcom/mimikko/user/beans/models/UserEntity;->ID:Lio/requery/meta/n;

    .line 655
    invoke-virtual {v0, v1}, Lio/requery/meta/s;->a(Lio/requery/meta/a;)Lio/requery/meta/s;

    move-result-object v0

    sget-object v1, Lcom/mimikko/user/beans/models/UserEntity;->VIP_INFO:Lio/requery/meta/n;

    .line 656
    invoke-virtual {v0, v1}, Lio/requery/meta/s;->a(Lio/requery/meta/a;)Lio/requery/meta/s;

    move-result-object v0

    sget-object v1, Lcom/mimikko/user/beans/models/UserEntity;->AVATAR:Lio/requery/meta/n;

    .line 657
    invoke-virtual {v0, v1}, Lio/requery/meta/s;->a(Lio/requery/meta/a;)Lio/requery/meta/s;

    move-result-object v0

    sget-object v1, Lcom/mimikko/user/beans/models/UserEntity;->VIP:Lio/requery/meta/n;

    .line 658
    invoke-virtual {v0, v1}, Lio/requery/meta/s;->a(Lio/requery/meta/a;)Lio/requery/meta/s;

    move-result-object v0

    sget-object v1, Lcom/mimikko/user/beans/models/UserEntity;->TOKEN:Lio/requery/meta/n;

    .line 659
    invoke-virtual {v0, v1}, Lio/requery/meta/s;->a(Lio/requery/meta/a;)Lio/requery/meta/s;

    move-result-object v0

    sget-object v1, Lcom/mimikko/user/beans/models/UserEntity;->MODIFY_USER_NAME:Lio/requery/meta/n;

    .line 660
    invoke-virtual {v0, v1}, Lio/requery/meta/s;->a(Lio/requery/meta/a;)Lio/requery/meta/s;

    move-result-object v0

    sget-object v1, Lcom/mimikko/user/beans/models/UserEntity;->SIGNINTIME:Lio/requery/meta/n;

    .line 661
    invoke-virtual {v0, v1}, Lio/requery/meta/s;->a(Lio/requery/meta/a;)Lio/requery/meta/s;

    move-result-object v0

    .line 662
    invoke-virtual {v0}, Lio/requery/meta/s;->aHo()Lio/requery/meta/r;

    move-result-object v0

    sput-object v0, Lcom/mimikko/user/beans/models/UserEntity;->$TYPE:Lio/requery/meta/r;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 700
    invoke-direct {p0}, Lcom/mimikko/user/beans/models/User;-><init>()V

    .line 698
    new-instance v0, Lio/requery/proxy/i;

    sget-object v1, Lcom/mimikko/user/beans/models/UserEntity;->$TYPE:Lio/requery/meta/r;

    invoke-direct {v0, p0, v1}, Lio/requery/proxy/i;-><init>(Ljava/lang/Object;Lio/requery/meta/r;)V

    iput-object v0, p0, Lcom/mimikko/user/beans/models/UserEntity;->$proxy:Lio/requery/proxy/i;

    return-void
.end method

.method static synthetic access$000(Lcom/mimikko/user/beans/models/UserEntity;)Lio/requery/proxy/PropertyState;
    .locals 0

    .line 25
    iget-object p0, p0, Lcom/mimikko/user/beans/models/UserEntity;->$userid_state:Lio/requery/proxy/PropertyState;

    return-object p0
.end method

.method static synthetic access$002(Lcom/mimikko/user/beans/models/UserEntity;Lio/requery/proxy/PropertyState;)Lio/requery/proxy/PropertyState;
    .locals 0

    .line 25
    iput-object p1, p0, Lcom/mimikko/user/beans/models/UserEntity;->$userid_state:Lio/requery/proxy/PropertyState;

    return-object p1
.end method

.method static synthetic access$100(Lcom/mimikko/user/beans/models/UserEntity;)Lio/requery/proxy/PropertyState;
    .locals 0

    .line 25
    iget-object p0, p0, Lcom/mimikko/user/beans/models/UserEntity;->$extraInfo_state:Lio/requery/proxy/PropertyState;

    return-object p0
.end method

.method static synthetic access$1000(Lcom/mimikko/user/beans/models/UserEntity;)Lio/requery/proxy/PropertyState;
    .locals 0

    .line 25
    iget-object p0, p0, Lcom/mimikko/user/beans/models/UserEntity;->$signintime_state:Lio/requery/proxy/PropertyState;

    return-object p0
.end method

.method static synthetic access$1002(Lcom/mimikko/user/beans/models/UserEntity;Lio/requery/proxy/PropertyState;)Lio/requery/proxy/PropertyState;
    .locals 0

    .line 25
    iput-object p1, p0, Lcom/mimikko/user/beans/models/UserEntity;->$signintime_state:Lio/requery/proxy/PropertyState;

    return-object p1
.end method

.method static synthetic access$102(Lcom/mimikko/user/beans/models/UserEntity;Lio/requery/proxy/PropertyState;)Lio/requery/proxy/PropertyState;
    .locals 0

    .line 25
    iput-object p1, p0, Lcom/mimikko/user/beans/models/UserEntity;->$extraInfo_state:Lio/requery/proxy/PropertyState;

    return-object p1
.end method

.method static synthetic access$1100(Lcom/mimikko/user/beans/models/UserEntity;)Lio/requery/proxy/PropertyState;
    .locals 0

    .line 25
    iget-object p0, p0, Lcom/mimikko/user/beans/models/UserEntity;->$vip_state:Lio/requery/proxy/PropertyState;

    return-object p0
.end method

.method static synthetic access$1102(Lcom/mimikko/user/beans/models/UserEntity;Lio/requery/proxy/PropertyState;)Lio/requery/proxy/PropertyState;
    .locals 0

    .line 25
    iput-object p1, p0, Lcom/mimikko/user/beans/models/UserEntity;->$vip_state:Lio/requery/proxy/PropertyState;

    return-object p1
.end method

.method static synthetic access$1200(Lcom/mimikko/user/beans/models/UserEntity;)Lio/requery/proxy/PropertyState;
    .locals 0

    .line 25
    iget-object p0, p0, Lcom/mimikko/user/beans/models/UserEntity;->$phonenum_state:Lio/requery/proxy/PropertyState;

    return-object p0
.end method

.method static synthetic access$1202(Lcom/mimikko/user/beans/models/UserEntity;Lio/requery/proxy/PropertyState;)Lio/requery/proxy/PropertyState;
    .locals 0

    .line 25
    iput-object p1, p0, Lcom/mimikko/user/beans/models/UserEntity;->$phonenum_state:Lio/requery/proxy/PropertyState;

    return-object p1
.end method

.method static synthetic access$1300(Lcom/mimikko/user/beans/models/UserEntity;)Lio/requery/proxy/PropertyState;
    .locals 0

    .line 25
    iget-object p0, p0, Lcom/mimikko/user/beans/models/UserEntity;->$signed_state:Lio/requery/proxy/PropertyState;

    return-object p0
.end method

.method static synthetic access$1302(Lcom/mimikko/user/beans/models/UserEntity;Lio/requery/proxy/PropertyState;)Lio/requery/proxy/PropertyState;
    .locals 0

    .line 25
    iput-object p1, p0, Lcom/mimikko/user/beans/models/UserEntity;->$signed_state:Lio/requery/proxy/PropertyState;

    return-object p1
.end method

.method static synthetic access$1400(Lcom/mimikko/user/beans/models/UserEntity;)Lio/requery/proxy/PropertyState;
    .locals 0

    .line 25
    iget-object p0, p0, Lcom/mimikko/user/beans/models/UserEntity;->$wxOpenid_state:Lio/requery/proxy/PropertyState;

    return-object p0
.end method

.method static synthetic access$1402(Lcom/mimikko/user/beans/models/UserEntity;Lio/requery/proxy/PropertyState;)Lio/requery/proxy/PropertyState;
    .locals 0

    .line 25
    iput-object p1, p0, Lcom/mimikko/user/beans/models/UserEntity;->$wxOpenid_state:Lio/requery/proxy/PropertyState;

    return-object p1
.end method

.method static synthetic access$1500(Lcom/mimikko/user/beans/models/UserEntity;)Lio/requery/proxy/PropertyState;
    .locals 0

    .line 25
    iget-object p0, p0, Lcom/mimikko/user/beans/models/UserEntity;->$token_state:Lio/requery/proxy/PropertyState;

    return-object p0
.end method

.method static synthetic access$1502(Lcom/mimikko/user/beans/models/UserEntity;Lio/requery/proxy/PropertyState;)Lio/requery/proxy/PropertyState;
    .locals 0

    .line 25
    iput-object p1, p0, Lcom/mimikko/user/beans/models/UserEntity;->$token_state:Lio/requery/proxy/PropertyState;

    return-object p1
.end method

.method static synthetic access$1600(Lcom/mimikko/user/beans/models/UserEntity;)Lio/requery/proxy/PropertyState;
    .locals 0

    .line 25
    iget-object p0, p0, Lcom/mimikko/user/beans/models/UserEntity;->$modifyUserName_state:Lio/requery/proxy/PropertyState;

    return-object p0
.end method

.method static synthetic access$1602(Lcom/mimikko/user/beans/models/UserEntity;Lio/requery/proxy/PropertyState;)Lio/requery/proxy/PropertyState;
    .locals 0

    .line 25
    iput-object p1, p0, Lcom/mimikko/user/beans/models/UserEntity;->$modifyUserName_state:Lio/requery/proxy/PropertyState;

    return-object p1
.end method

.method static synthetic access$1700(Lcom/mimikko/user/beans/models/UserEntity;)Lio/requery/proxy/i;
    .locals 0

    .line 25
    iget-object p0, p0, Lcom/mimikko/user/beans/models/UserEntity;->$proxy:Lio/requery/proxy/i;

    return-object p0
.end method

.method static synthetic access$200(Lcom/mimikko/user/beans/models/UserEntity;)Lio/requery/proxy/PropertyState;
    .locals 0

    .line 25
    iget-object p0, p0, Lcom/mimikko/user/beans/models/UserEntity;->$vipInfo_state:Lio/requery/proxy/PropertyState;

    return-object p0
.end method

.method static synthetic access$202(Lcom/mimikko/user/beans/models/UserEntity;Lio/requery/proxy/PropertyState;)Lio/requery/proxy/PropertyState;
    .locals 0

    .line 25
    iput-object p1, p0, Lcom/mimikko/user/beans/models/UserEntity;->$vipInfo_state:Lio/requery/proxy/PropertyState;

    return-object p1
.end method

.method static synthetic access$300(Lcom/mimikko/user/beans/models/UserEntity;)Lio/requery/proxy/PropertyState;
    .locals 0

    .line 25
    iget-object p0, p0, Lcom/mimikko/user/beans/models/UserEntity;->$enable_state:Lio/requery/proxy/PropertyState;

    return-object p0
.end method

.method static synthetic access$302(Lcom/mimikko/user/beans/models/UserEntity;Lio/requery/proxy/PropertyState;)Lio/requery/proxy/PropertyState;
    .locals 0

    .line 25
    iput-object p1, p0, Lcom/mimikko/user/beans/models/UserEntity;->$enable_state:Lio/requery/proxy/PropertyState;

    return-object p1
.end method

.method static synthetic access$400(Lcom/mimikko/user/beans/models/UserEntity;)Lio/requery/proxy/PropertyState;
    .locals 0

    .line 25
    iget-object p0, p0, Lcom/mimikko/user/beans/models/UserEntity;->$wbOpenid_state:Lio/requery/proxy/PropertyState;

    return-object p0
.end method

.method static synthetic access$402(Lcom/mimikko/user/beans/models/UserEntity;Lio/requery/proxy/PropertyState;)Lio/requery/proxy/PropertyState;
    .locals 0

    .line 25
    iput-object p1, p0, Lcom/mimikko/user/beans/models/UserEntity;->$wbOpenid_state:Lio/requery/proxy/PropertyState;

    return-object p1
.end method

.method static synthetic access$500(Lcom/mimikko/user/beans/models/UserEntity;)Lio/requery/proxy/PropertyState;
    .locals 0

    .line 25
    iget-object p0, p0, Lcom/mimikko/user/beans/models/UserEntity;->$email_state:Lio/requery/proxy/PropertyState;

    return-object p0
.end method

.method static synthetic access$502(Lcom/mimikko/user/beans/models/UserEntity;Lio/requery/proxy/PropertyState;)Lio/requery/proxy/PropertyState;
    .locals 0

    .line 25
    iput-object p1, p0, Lcom/mimikko/user/beans/models/UserEntity;->$email_state:Lio/requery/proxy/PropertyState;

    return-object p1
.end method

.method static synthetic access$600(Lcom/mimikko/user/beans/models/UserEntity;)Lio/requery/proxy/PropertyState;
    .locals 0

    .line 25
    iget-object p0, p0, Lcom/mimikko/user/beans/models/UserEntity;->$avatar_state:Lio/requery/proxy/PropertyState;

    return-object p0
.end method

.method static synthetic access$602(Lcom/mimikko/user/beans/models/UserEntity;Lio/requery/proxy/PropertyState;)Lio/requery/proxy/PropertyState;
    .locals 0

    .line 25
    iput-object p1, p0, Lcom/mimikko/user/beans/models/UserEntity;->$avatar_state:Lio/requery/proxy/PropertyState;

    return-object p1
.end method

.method static synthetic access$700(Lcom/mimikko/user/beans/models/UserEntity;)Lio/requery/proxy/PropertyState;
    .locals 0

    .line 25
    iget-object p0, p0, Lcom/mimikko/user/beans/models/UserEntity;->$id_state:Lio/requery/proxy/PropertyState;

    return-object p0
.end method

.method static synthetic access$702(Lcom/mimikko/user/beans/models/UserEntity;Lio/requery/proxy/PropertyState;)Lio/requery/proxy/PropertyState;
    .locals 0

    .line 25
    iput-object p1, p0, Lcom/mimikko/user/beans/models/UserEntity;->$id_state:Lio/requery/proxy/PropertyState;

    return-object p1
.end method

.method static synthetic access$800(Lcom/mimikko/user/beans/models/UserEntity;)Lio/requery/proxy/PropertyState;
    .locals 0

    .line 25
    iget-object p0, p0, Lcom/mimikko/user/beans/models/UserEntity;->$continuousSignDays_state:Lio/requery/proxy/PropertyState;

    return-object p0
.end method

.method static synthetic access$802(Lcom/mimikko/user/beans/models/UserEntity;Lio/requery/proxy/PropertyState;)Lio/requery/proxy/PropertyState;
    .locals 0

    .line 25
    iput-object p1, p0, Lcom/mimikko/user/beans/models/UserEntity;->$continuousSignDays_state:Lio/requery/proxy/PropertyState;

    return-object p1
.end method

.method static synthetic access$900(Lcom/mimikko/user/beans/models/UserEntity;)Lio/requery/proxy/PropertyState;
    .locals 0

    .line 25
    iget-object p0, p0, Lcom/mimikko/user/beans/models/UserEntity;->$qqOpenid_state:Lio/requery/proxy/PropertyState;

    return-object p0
.end method

.method static synthetic access$902(Lcom/mimikko/user/beans/models/UserEntity;Lio/requery/proxy/PropertyState;)Lio/requery/proxy/PropertyState;
    .locals 0

    .line 25
    iput-object p1, p0, Lcom/mimikko/user/beans/models/UserEntity;->$qqOpenid_state:Lio/requery/proxy/PropertyState;

    return-object p1
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 1

    .line 858
    instance-of v0, p1, Lcom/mimikko/user/beans/models/UserEntity;

    if-eqz v0, :cond_0

    check-cast p1, Lcom/mimikko/user/beans/models/UserEntity;

    iget-object p1, p1, Lcom/mimikko/user/beans/models/UserEntity;->$proxy:Lio/requery/proxy/i;

    iget-object v0, p0, Lcom/mimikko/user/beans/models/UserEntity;->$proxy:Lio/requery/proxy/i;

    invoke-virtual {p1, v0}, Lio/requery/proxy/i;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public getAvatar()Ljava/lang/String;
    .locals 2

    .line 759
    iget-object v0, p0, Lcom/mimikko/user/beans/models/UserEntity;->$proxy:Lio/requery/proxy/i;

    sget-object v1, Lcom/mimikko/user/beans/models/UserEntity;->AVATAR:Lio/requery/meta/n;

    invoke-virtual {v0, v1}, Lio/requery/proxy/i;->c(Lio/requery/meta/a;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method public getContinuousSignDays()I
    .locals 2

    .line 777
    iget-object v0, p0, Lcom/mimikko/user/beans/models/UserEntity;->$proxy:Lio/requery/proxy/i;

    sget-object v1, Lcom/mimikko/user/beans/models/UserEntity;->CONTINUOUS_SIGN_DAYS:Lio/requery/meta/n;

    invoke-virtual {v0, v1}, Lio/requery/proxy/i;->c(Lio/requery/meta/a;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    return v0
.end method

.method public getEmail()Ljava/lang/String;
    .locals 2

    .line 750
    iget-object v0, p0, Lcom/mimikko/user/beans/models/UserEntity;->$proxy:Lio/requery/proxy/i;

    sget-object v1, Lcom/mimikko/user/beans/models/UserEntity;->EMAIL:Lio/requery/meta/n;

    invoke-virtual {v0, v1}, Lio/requery/proxy/i;->c(Lio/requery/meta/a;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method public getExtraInfo()Lcom/mimikko/user/beans/UserInformation;
    .locals 2

    .line 714
    iget-object v0, p0, Lcom/mimikko/user/beans/models/UserEntity;->$proxy:Lio/requery/proxy/i;

    sget-object v1, Lcom/mimikko/user/beans/models/UserEntity;->EXTRA_INFO:Lio/requery/meta/n;

    invoke-virtual {v0, v1}, Lio/requery/proxy/i;->c(Lio/requery/meta/a;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mimikko/user/beans/UserInformation;

    return-object v0
.end method

.method public getId()Ljava/lang/String;
    .locals 2

    .line 768
    iget-object v0, p0, Lcom/mimikko/user/beans/models/UserEntity;->$proxy:Lio/requery/proxy/i;

    sget-object v1, Lcom/mimikko/user/beans/models/UserEntity;->ID:Lio/requery/meta/n;

    invoke-virtual {v0, v1}, Lio/requery/proxy/i;->c(Lio/requery/meta/a;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method public getPhonenum()Ljava/lang/String;
    .locals 2

    .line 813
    iget-object v0, p0, Lcom/mimikko/user/beans/models/UserEntity;->$proxy:Lio/requery/proxy/i;

    sget-object v1, Lcom/mimikko/user/beans/models/UserEntity;->PHONENUM:Lio/requery/meta/n;

    invoke-virtual {v0, v1}, Lio/requery/proxy/i;->c(Lio/requery/meta/a;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method public getQqOpenid()Ljava/lang/String;
    .locals 2

    .line 786
    iget-object v0, p0, Lcom/mimikko/user/beans/models/UserEntity;->$proxy:Lio/requery/proxy/i;

    sget-object v1, Lcom/mimikko/user/beans/models/UserEntity;->QQ_OPENID:Lio/requery/meta/n;

    invoke-virtual {v0, v1}, Lio/requery/proxy/i;->c(Lio/requery/meta/a;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method public getSignintime()Ljava/util/Date;
    .locals 2

    .line 795
    iget-object v0, p0, Lcom/mimikko/user/beans/models/UserEntity;->$proxy:Lio/requery/proxy/i;

    sget-object v1, Lcom/mimikko/user/beans/models/UserEntity;->SIGNINTIME:Lio/requery/meta/n;

    invoke-virtual {v0, v1}, Lio/requery/proxy/i;->c(Lio/requery/meta/a;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Date;

    return-object v0
.end method

.method public getToken()Ljava/lang/String;
    .locals 2

    .line 840
    iget-object v0, p0, Lcom/mimikko/user/beans/models/UserEntity;->$proxy:Lio/requery/proxy/i;

    sget-object v1, Lcom/mimikko/user/beans/models/UserEntity;->TOKEN:Lio/requery/meta/n;

    invoke-virtual {v0, v1}, Lio/requery/proxy/i;->c(Lio/requery/meta/a;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method public getUserid()Ljava/lang/String;
    .locals 2

    .line 705
    iget-object v0, p0, Lcom/mimikko/user/beans/models/UserEntity;->$proxy:Lio/requery/proxy/i;

    sget-object v1, Lcom/mimikko/user/beans/models/UserEntity;->USERID:Lio/requery/meta/n;

    invoke-virtual {v0, v1}, Lio/requery/proxy/i;->c(Lio/requery/meta/a;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method public getVipInfo()Lcom/mimikko/user/beans/UserVipInfo;
    .locals 2

    .line 723
    iget-object v0, p0, Lcom/mimikko/user/beans/models/UserEntity;->$proxy:Lio/requery/proxy/i;

    sget-object v1, Lcom/mimikko/user/beans/models/UserEntity;->VIP_INFO:Lio/requery/meta/n;

    invoke-virtual {v0, v1}, Lio/requery/proxy/i;->c(Lio/requery/meta/a;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mimikko/user/beans/UserVipInfo;

    return-object v0
.end method

.method public getWbOpenid()Ljava/lang/String;
    .locals 2

    .line 741
    iget-object v0, p0, Lcom/mimikko/user/beans/models/UserEntity;->$proxy:Lio/requery/proxy/i;

    sget-object v1, Lcom/mimikko/user/beans/models/UserEntity;->WB_OPENID:Lio/requery/meta/n;

    invoke-virtual {v0, v1}, Lio/requery/proxy/i;->c(Lio/requery/meta/a;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method public getWxOpenid()Ljava/lang/String;
    .locals 2

    .line 831
    iget-object v0, p0, Lcom/mimikko/user/beans/models/UserEntity;->$proxy:Lio/requery/proxy/i;

    sget-object v1, Lcom/mimikko/user/beans/models/UserEntity;->WX_OPENID:Lio/requery/meta/n;

    invoke-virtual {v0, v1}, Lio/requery/proxy/i;->c(Lio/requery/meta/a;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method public hashCode()I
    .locals 1

    .line 863
    iget-object v0, p0, Lcom/mimikko/user/beans/models/UserEntity;->$proxy:Lio/requery/proxy/i;

    invoke-virtual {v0}, Lio/requery/proxy/i;->hashCode()I

    move-result v0

    return v0
.end method

.method public isEnable()Z
    .locals 2

    .line 732
    iget-object v0, p0, Lcom/mimikko/user/beans/models/UserEntity;->$proxy:Lio/requery/proxy/i;

    sget-object v1, Lcom/mimikko/user/beans/models/UserEntity;->ENABLE:Lio/requery/meta/n;

    invoke-virtual {v0, v1}, Lio/requery/proxy/i;->c(Lio/requery/meta/a;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method public isModifyUserName()Z
    .locals 2

    .line 849
    iget-object v0, p0, Lcom/mimikko/user/beans/models/UserEntity;->$proxy:Lio/requery/proxy/i;

    sget-object v1, Lcom/mimikko/user/beans/models/UserEntity;->MODIFY_USER_NAME:Lio/requery/meta/n;

    invoke-virtual {v0, v1}, Lio/requery/proxy/i;->c(Lio/requery/meta/a;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method public isSigned()Z
    .locals 2

    .line 822
    iget-object v0, p0, Lcom/mimikko/user/beans/models/UserEntity;->$proxy:Lio/requery/proxy/i;

    sget-object v1, Lcom/mimikko/user/beans/models/UserEntity;->SIGNED:Lio/requery/meta/n;

    invoke-virtual {v0, v1}, Lio/requery/proxy/i;->c(Lio/requery/meta/a;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method public isVip()Z
    .locals 2

    const/4 v0, 0x1

    return v0
.end method

.method public setAvatar(Ljava/lang/String;)V
    .locals 2

    .line 763
    iget-object v0, p0, Lcom/mimikko/user/beans/models/UserEntity;->$proxy:Lio/requery/proxy/i;

    sget-object v1, Lcom/mimikko/user/beans/models/UserEntity;->AVATAR:Lio/requery/meta/n;

    invoke-virtual {v0, v1, p1}, Lio/requery/proxy/i;->set(Lio/requery/meta/a;Ljava/lang/Object;)V

    return-void
.end method

.method public setContinuousSignDays(I)V
    .locals 2

    .line 781
    iget-object v0, p0, Lcom/mimikko/user/beans/models/UserEntity;->$proxy:Lio/requery/proxy/i;

    sget-object v1, Lcom/mimikko/user/beans/models/UserEntity;->CONTINUOUS_SIGN_DAYS:Lio/requery/meta/n;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Lio/requery/proxy/i;->set(Lio/requery/meta/a;Ljava/lang/Object;)V

    return-void
.end method

.method public setEmail(Ljava/lang/String;)V
    .locals 2

    .line 754
    iget-object v0, p0, Lcom/mimikko/user/beans/models/UserEntity;->$proxy:Lio/requery/proxy/i;

    sget-object v1, Lcom/mimikko/user/beans/models/UserEntity;->EMAIL:Lio/requery/meta/n;

    invoke-virtual {v0, v1, p1}, Lio/requery/proxy/i;->set(Lio/requery/meta/a;Ljava/lang/Object;)V

    return-void
.end method

.method public setEnable(Z)V
    .locals 2

    .line 736
    iget-object v0, p0, Lcom/mimikko/user/beans/models/UserEntity;->$proxy:Lio/requery/proxy/i;

    sget-object v1, Lcom/mimikko/user/beans/models/UserEntity;->ENABLE:Lio/requery/meta/n;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Lio/requery/proxy/i;->set(Lio/requery/meta/a;Ljava/lang/Object;)V

    return-void
.end method

.method public setExtraInfo(Lcom/mimikko/user/beans/UserInformation;)V
    .locals 2

    .line 718
    iget-object v0, p0, Lcom/mimikko/user/beans/models/UserEntity;->$proxy:Lio/requery/proxy/i;

    sget-object v1, Lcom/mimikko/user/beans/models/UserEntity;->EXTRA_INFO:Lio/requery/meta/n;

    invoke-virtual {v0, v1, p1}, Lio/requery/proxy/i;->set(Lio/requery/meta/a;Ljava/lang/Object;)V

    return-void
.end method

.method public setId(Ljava/lang/String;)V
    .locals 2

    .line 772
    iget-object v0, p0, Lcom/mimikko/user/beans/models/UserEntity;->$proxy:Lio/requery/proxy/i;

    sget-object v1, Lcom/mimikko/user/beans/models/UserEntity;->ID:Lio/requery/meta/n;

    invoke-virtual {v0, v1, p1}, Lio/requery/proxy/i;->set(Lio/requery/meta/a;Ljava/lang/Object;)V

    return-void
.end method

.method public setModifyUserName(Z)V
    .locals 2

    .line 853
    iget-object v0, p0, Lcom/mimikko/user/beans/models/UserEntity;->$proxy:Lio/requery/proxy/i;

    sget-object v1, Lcom/mimikko/user/beans/models/UserEntity;->MODIFY_USER_NAME:Lio/requery/meta/n;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Lio/requery/proxy/i;->set(Lio/requery/meta/a;Ljava/lang/Object;)V

    return-void
.end method

.method public setPhonenum(Ljava/lang/String;)V
    .locals 2

    .line 817
    iget-object v0, p0, Lcom/mimikko/user/beans/models/UserEntity;->$proxy:Lio/requery/proxy/i;

    sget-object v1, Lcom/mimikko/user/beans/models/UserEntity;->PHONENUM:Lio/requery/meta/n;

    invoke-virtual {v0, v1, p1}, Lio/requery/proxy/i;->set(Lio/requery/meta/a;Ljava/lang/Object;)V

    return-void
.end method

.method public setQqOpenid(Ljava/lang/String;)V
    .locals 2

    .line 790
    iget-object v0, p0, Lcom/mimikko/user/beans/models/UserEntity;->$proxy:Lio/requery/proxy/i;

    sget-object v1, Lcom/mimikko/user/beans/models/UserEntity;->QQ_OPENID:Lio/requery/meta/n;

    invoke-virtual {v0, v1, p1}, Lio/requery/proxy/i;->set(Lio/requery/meta/a;Ljava/lang/Object;)V

    return-void
.end method

.method public setSigned(Z)V
    .locals 2

    .line 826
    iget-object v0, p0, Lcom/mimikko/user/beans/models/UserEntity;->$proxy:Lio/requery/proxy/i;

    sget-object v1, Lcom/mimikko/user/beans/models/UserEntity;->SIGNED:Lio/requery/meta/n;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Lio/requery/proxy/i;->set(Lio/requery/meta/a;Ljava/lang/Object;)V

    return-void
.end method

.method public setSignintime(Ljava/util/Date;)V
    .locals 2

    .line 799
    iget-object v0, p0, Lcom/mimikko/user/beans/models/UserEntity;->$proxy:Lio/requery/proxy/i;

    sget-object v1, Lcom/mimikko/user/beans/models/UserEntity;->SIGNINTIME:Lio/requery/meta/n;

    invoke-virtual {v0, v1, p1}, Lio/requery/proxy/i;->set(Lio/requery/meta/a;Ljava/lang/Object;)V

    return-void
.end method

.method public setToken(Ljava/lang/String;)V
    .locals 2

    .line 844
    iget-object v0, p0, Lcom/mimikko/user/beans/models/UserEntity;->$proxy:Lio/requery/proxy/i;

    sget-object v1, Lcom/mimikko/user/beans/models/UserEntity;->TOKEN:Lio/requery/meta/n;

    invoke-virtual {v0, v1, p1}, Lio/requery/proxy/i;->set(Lio/requery/meta/a;Ljava/lang/Object;)V

    return-void
.end method

.method public setUserid(Ljava/lang/String;)V
    .locals 2

    .line 709
    iget-object v0, p0, Lcom/mimikko/user/beans/models/UserEntity;->$proxy:Lio/requery/proxy/i;

    sget-object v1, Lcom/mimikko/user/beans/models/UserEntity;->USERID:Lio/requery/meta/n;

    invoke-virtual {v0, v1, p1}, Lio/requery/proxy/i;->set(Lio/requery/meta/a;Ljava/lang/Object;)V

    return-void
.end method

.method public setVip(Z)V
    .locals 2

    .line 808
    iget-object v0, p0, Lcom/mimikko/user/beans/models/UserEntity;->$proxy:Lio/requery/proxy/i;

    sget-object v1, Lcom/mimikko/user/beans/models/UserEntity;->VIP:Lio/requery/meta/n;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Lio/requery/proxy/i;->set(Lio/requery/meta/a;Ljava/lang/Object;)V

    return-void
.end method

.method public setVipInfo(Lcom/mimikko/user/beans/UserVipInfo;)V
    .locals 2

    .line 727
    iget-object v0, p0, Lcom/mimikko/user/beans/models/UserEntity;->$proxy:Lio/requery/proxy/i;

    sget-object v1, Lcom/mimikko/user/beans/models/UserEntity;->VIP_INFO:Lio/requery/meta/n;

    invoke-virtual {v0, v1, p1}, Lio/requery/proxy/i;->set(Lio/requery/meta/a;Ljava/lang/Object;)V

    return-void
.end method

.method public setWbOpenid(Ljava/lang/String;)V
    .locals 2

    .line 745
    iget-object v0, p0, Lcom/mimikko/user/beans/models/UserEntity;->$proxy:Lio/requery/proxy/i;

    sget-object v1, Lcom/mimikko/user/beans/models/UserEntity;->WB_OPENID:Lio/requery/meta/n;

    invoke-virtual {v0, v1, p1}, Lio/requery/proxy/i;->set(Lio/requery/meta/a;Ljava/lang/Object;)V

    return-void
.end method

.method public setWxOpenid(Ljava/lang/String;)V
    .locals 2

    .line 835
    iget-object v0, p0, Lcom/mimikko/user/beans/models/UserEntity;->$proxy:Lio/requery/proxy/i;

    sget-object v1, Lcom/mimikko/user/beans/models/UserEntity;->WX_OPENID:Lio/requery/meta/n;

    invoke-virtual {v0, v1, p1}, Lio/requery/proxy/i;->set(Lio/requery/meta/a;Ljava/lang/Object;)V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .line 868
    iget-object v0, p0, Lcom/mimikko/user/beans/models/UserEntity;->$proxy:Lio/requery/proxy/i;

    invoke-virtual {v0}, Lio/requery/proxy/i;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
