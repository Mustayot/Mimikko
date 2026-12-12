.class public Lcom/mimikko/user/beans/models/SignRecordEntity;
.super Lcom/mimikko/user/beans/models/SignRecord;
.source "SignRecordEntity.java"

# interfaces
.implements Lio/requery/v;


# static fields
.field public static final $TYPE:Lio/requery/meta/r;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/requery/meta/r<",
            "Lcom/mimikko/user/beans/models/SignRecordEntity;",
            ">;"
        }
    .end annotation
.end field

.field public static final KEY:Lio/requery/meta/n;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/requery/meta/n<",
            "Lcom/mimikko/user/beans/models/SignRecordEntity;",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field public static final LOCAL_TIME:Lio/requery/meta/n;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/requery/meta/n<",
            "Lcom/mimikko/user/beans/models/SignRecordEntity;",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field public static final SERVER_TIME:Lio/requery/meta/n;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/requery/meta/n<",
            "Lcom/mimikko/user/beans/models/SignRecordEntity;",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field public static final USER_ID:Lio/requery/meta/n;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/requery/meta/n<",
            "Lcom/mimikko/user/beans/models/SignRecordEntity;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private $key_state:Lio/requery/proxy/PropertyState;

.field private $localTime_state:Lio/requery/proxy/PropertyState;

.field private final transient $proxy:Lio/requery/proxy/i;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/requery/proxy/i<",
            "Lcom/mimikko/user/beans/models/SignRecordEntity;",
            ">;"
        }
    .end annotation
.end field

.field private $serverTime_state:Lio/requery/proxy/PropertyState;

.field private $userId_state:Lio/requery/proxy/PropertyState;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .line 21
    new-instance v0, Lio/requery/meta/b;

    const-string v1, "key"

    const-class v2, Ljava/lang/Long;

    invoke-direct {v0, v1, v2}, Lio/requery/meta/b;-><init>(Ljava/lang/String;Ljava/lang/Class;)V

    new-instance v1, Lcom/mimikko/user/beans/models/SignRecordEntity$2;

    invoke-direct {v1}, Lcom/mimikko/user/beans/models/SignRecordEntity$2;-><init>()V

    .line 23
    invoke-virtual {v0, v1}, Lio/requery/meta/b;->b(Lio/requery/proxy/y;)Lio/requery/meta/b;

    move-result-object v0

    const-string v1, "key"

    .line 34
    invoke-virtual {v0, v1}, Lio/requery/meta/b;->mo(Ljava/lang/String;)Lio/requery/meta/b;

    move-result-object v0

    new-instance v1, Lcom/mimikko/user/beans/models/SignRecordEntity$1;

    invoke-direct {v1}, Lcom/mimikko/user/beans/models/SignRecordEntity$1;-><init>()V

    .line 35
    invoke-virtual {v0, v1}, Lio/requery/meta/b;->c(Lio/requery/proxy/y;)Lio/requery/meta/b;

    move-result-object v0

    const/4 v1, 0x1

    .line 46
    invoke-virtual {v0, v1}, Lio/requery/meta/b;->ge(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 47
    invoke-virtual {v0, v1}, Lio/requery/meta/b;->gb(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 48
    invoke-virtual {v0, v1}, Lio/requery/meta/b;->gd(Z)Lio/requery/meta/b;

    move-result-object v0

    const/4 v2, 0x0

    .line 49
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gf(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 50
    invoke-virtual {v0, v1}, Lio/requery/meta/b;->gg(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 51
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gh(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 52
    invoke-virtual {v0}, Lio/requery/meta/b;->aGX()Lio/requery/meta/n;

    move-result-object v0

    sput-object v0, Lcom/mimikko/user/beans/models/SignRecordEntity;->KEY:Lio/requery/meta/n;

    .line 54
    new-instance v0, Lio/requery/meta/b;

    const-string v3, "serverTime"

    sget-object v4, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    invoke-direct {v0, v3, v4}, Lio/requery/meta/b;-><init>(Ljava/lang/String;Ljava/lang/Class;)V

    new-instance v3, Lcom/mimikko/user/beans/models/SignRecordEntity$4;

    invoke-direct {v3}, Lcom/mimikko/user/beans/models/SignRecordEntity$4;-><init>()V

    .line 56
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->b(Lio/requery/proxy/y;)Lio/requery/meta/b;

    move-result-object v0

    const-string v3, "serverTime"

    .line 77
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->mo(Ljava/lang/String;)Lio/requery/meta/b;

    move-result-object v0

    new-instance v3, Lcom/mimikko/user/beans/models/SignRecordEntity$3;

    invoke-direct {v3}, Lcom/mimikko/user/beans/models/SignRecordEntity$3;-><init>()V

    .line 78
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->c(Lio/requery/proxy/y;)Lio/requery/meta/b;

    move-result-object v0

    .line 89
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gb(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 90
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gd(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 91
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gf(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 92
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gg(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 93
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gh(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 94
    invoke-virtual {v0}, Lio/requery/meta/b;->aGX()Lio/requery/meta/n;

    move-result-object v0

    sput-object v0, Lcom/mimikko/user/beans/models/SignRecordEntity;->SERVER_TIME:Lio/requery/meta/n;

    .line 96
    new-instance v0, Lio/requery/meta/b;

    const-string v3, "localTime"

    sget-object v4, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    invoke-direct {v0, v3, v4}, Lio/requery/meta/b;-><init>(Ljava/lang/String;Ljava/lang/Class;)V

    new-instance v3, Lcom/mimikko/user/beans/models/SignRecordEntity$6;

    invoke-direct {v3}, Lcom/mimikko/user/beans/models/SignRecordEntity$6;-><init>()V

    .line 98
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->b(Lio/requery/proxy/y;)Lio/requery/meta/b;

    move-result-object v0

    const-string v3, "localTime"

    .line 119
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->mo(Ljava/lang/String;)Lio/requery/meta/b;

    move-result-object v0

    new-instance v3, Lcom/mimikko/user/beans/models/SignRecordEntity$5;

    invoke-direct {v3}, Lcom/mimikko/user/beans/models/SignRecordEntity$5;-><init>()V

    .line 120
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->c(Lio/requery/proxy/y;)Lio/requery/meta/b;

    move-result-object v0

    .line 131
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gb(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 132
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gd(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 133
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gf(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 134
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gg(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 135
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gh(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 136
    invoke-virtual {v0}, Lio/requery/meta/b;->aGX()Lio/requery/meta/n;

    move-result-object v0

    sput-object v0, Lcom/mimikko/user/beans/models/SignRecordEntity;->LOCAL_TIME:Lio/requery/meta/n;

    .line 138
    new-instance v0, Lio/requery/meta/b;

    const-string v3, "userId"

    const-class v4, Ljava/lang/String;

    invoke-direct {v0, v3, v4}, Lio/requery/meta/b;-><init>(Ljava/lang/String;Ljava/lang/Class;)V

    new-instance v3, Lcom/mimikko/user/beans/models/SignRecordEntity$8;

    invoke-direct {v3}, Lcom/mimikko/user/beans/models/SignRecordEntity$8;-><init>()V

    .line 140
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->b(Lio/requery/proxy/y;)Lio/requery/meta/b;

    move-result-object v0

    const-string v3, "userId"

    .line 151
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->mo(Ljava/lang/String;)Lio/requery/meta/b;

    move-result-object v0

    new-instance v3, Lcom/mimikko/user/beans/models/SignRecordEntity$7;

    invoke-direct {v3}, Lcom/mimikko/user/beans/models/SignRecordEntity$7;-><init>()V

    .line 152
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->c(Lio/requery/proxy/y;)Lio/requery/meta/b;

    move-result-object v0

    .line 163
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gb(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 164
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gd(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 165
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gf(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 166
    invoke-virtual {v0, v1}, Lio/requery/meta/b;->gg(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 167
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gh(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 168
    invoke-virtual {v0}, Lio/requery/meta/b;->aGX()Lio/requery/meta/n;

    move-result-object v0

    sput-object v0, Lcom/mimikko/user/beans/models/SignRecordEntity;->USER_ID:Lio/requery/meta/n;

    .line 170
    new-instance v0, Lio/requery/meta/s;

    const-class v3, Lcom/mimikko/user/beans/models/SignRecordEntity;

    const-string v4, "SignRecord"

    invoke-direct {v0, v3, v4}, Lio/requery/meta/s;-><init>(Ljava/lang/Class;Ljava/lang/String;)V

    const-class v3, Lcom/mimikko/user/beans/models/SignRecord;

    .line 171
    invoke-virtual {v0, v3}, Lio/requery/meta/s;->ar(Ljava/lang/Class;)Lio/requery/meta/s;

    move-result-object v0

    .line 172
    invoke-virtual {v0, v1}, Lio/requery/meta/s;->gj(Z)Lio/requery/meta/s;

    move-result-object v0

    .line 173
    invoke-virtual {v0, v2}, Lio/requery/meta/s;->gk(Z)Lio/requery/meta/s;

    move-result-object v0

    .line 174
    invoke-virtual {v0, v2}, Lio/requery/meta/s;->gl(Z)Lio/requery/meta/s;

    move-result-object v0

    .line 175
    invoke-virtual {v0, v2}, Lio/requery/meta/s;->gm(Z)Lio/requery/meta/s;

    move-result-object v0

    .line 176
    invoke-virtual {v0, v2}, Lio/requery/meta/s;->gn(Z)Lio/requery/meta/s;

    move-result-object v0

    new-instance v1, Lcom/mimikko/user/beans/models/SignRecordEntity$10;

    invoke-direct {v1}, Lcom/mimikko/user/beans/models/SignRecordEntity$10;-><init>()V

    .line 177
    invoke-virtual {v0, v1}, Lio/requery/meta/s;->e(Ldef/btu;)Lio/requery/meta/s;

    move-result-object v0

    new-instance v1, Lcom/mimikko/user/beans/models/SignRecordEntity$9;

    invoke-direct {v1}, Lcom/mimikko/user/beans/models/SignRecordEntity$9;-><init>()V

    .line 183
    invoke-virtual {v0, v1}, Lio/requery/meta/s;->a(Ldef/bts;)Lio/requery/meta/s;

    move-result-object v0

    sget-object v1, Lcom/mimikko/user/beans/models/SignRecordEntity;->LOCAL_TIME:Lio/requery/meta/n;

    .line 189
    invoke-virtual {v0, v1}, Lio/requery/meta/s;->a(Lio/requery/meta/a;)Lio/requery/meta/s;

    move-result-object v0

    sget-object v1, Lcom/mimikko/user/beans/models/SignRecordEntity;->SERVER_TIME:Lio/requery/meta/n;

    .line 190
    invoke-virtual {v0, v1}, Lio/requery/meta/s;->a(Lio/requery/meta/a;)Lio/requery/meta/s;

    move-result-object v0

    sget-object v1, Lcom/mimikko/user/beans/models/SignRecordEntity;->USER_ID:Lio/requery/meta/n;

    .line 191
    invoke-virtual {v0, v1}, Lio/requery/meta/s;->a(Lio/requery/meta/a;)Lio/requery/meta/s;

    move-result-object v0

    sget-object v1, Lcom/mimikko/user/beans/models/SignRecordEntity;->KEY:Lio/requery/meta/n;

    .line 192
    invoke-virtual {v0, v1}, Lio/requery/meta/s;->a(Lio/requery/meta/a;)Lio/requery/meta/s;

    move-result-object v0

    .line 193
    invoke-virtual {v0}, Lio/requery/meta/s;->aHo()Lio/requery/meta/r;

    move-result-object v0

    sput-object v0, Lcom/mimikko/user/beans/models/SignRecordEntity;->$TYPE:Lio/requery/meta/r;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 205
    invoke-direct {p0}, Lcom/mimikko/user/beans/models/SignRecord;-><init>()V

    .line 203
    new-instance v0, Lio/requery/proxy/i;

    sget-object v1, Lcom/mimikko/user/beans/models/SignRecordEntity;->$TYPE:Lio/requery/meta/r;

    invoke-direct {v0, p0, v1}, Lio/requery/proxy/i;-><init>(Ljava/lang/Object;Lio/requery/meta/r;)V

    iput-object v0, p0, Lcom/mimikko/user/beans/models/SignRecordEntity;->$proxy:Lio/requery/proxy/i;

    return-void
.end method

.method static synthetic access$000(Lcom/mimikko/user/beans/models/SignRecordEntity;)Lio/requery/proxy/PropertyState;
    .locals 0

    .line 20
    iget-object p0, p0, Lcom/mimikko/user/beans/models/SignRecordEntity;->$key_state:Lio/requery/proxy/PropertyState;

    return-object p0
.end method

.method static synthetic access$002(Lcom/mimikko/user/beans/models/SignRecordEntity;Lio/requery/proxy/PropertyState;)Lio/requery/proxy/PropertyState;
    .locals 0

    .line 20
    iput-object p1, p0, Lcom/mimikko/user/beans/models/SignRecordEntity;->$key_state:Lio/requery/proxy/PropertyState;

    return-object p1
.end method

.method static synthetic access$100(Lcom/mimikko/user/beans/models/SignRecordEntity;)Lio/requery/proxy/PropertyState;
    .locals 0

    .line 20
    iget-object p0, p0, Lcom/mimikko/user/beans/models/SignRecordEntity;->$serverTime_state:Lio/requery/proxy/PropertyState;

    return-object p0
.end method

.method static synthetic access$102(Lcom/mimikko/user/beans/models/SignRecordEntity;Lio/requery/proxy/PropertyState;)Lio/requery/proxy/PropertyState;
    .locals 0

    .line 20
    iput-object p1, p0, Lcom/mimikko/user/beans/models/SignRecordEntity;->$serverTime_state:Lio/requery/proxy/PropertyState;

    return-object p1
.end method

.method static synthetic access$200(Lcom/mimikko/user/beans/models/SignRecordEntity;)Lio/requery/proxy/PropertyState;
    .locals 0

    .line 20
    iget-object p0, p0, Lcom/mimikko/user/beans/models/SignRecordEntity;->$localTime_state:Lio/requery/proxy/PropertyState;

    return-object p0
.end method

.method static synthetic access$202(Lcom/mimikko/user/beans/models/SignRecordEntity;Lio/requery/proxy/PropertyState;)Lio/requery/proxy/PropertyState;
    .locals 0

    .line 20
    iput-object p1, p0, Lcom/mimikko/user/beans/models/SignRecordEntity;->$localTime_state:Lio/requery/proxy/PropertyState;

    return-object p1
.end method

.method static synthetic access$300(Lcom/mimikko/user/beans/models/SignRecordEntity;)Lio/requery/proxy/PropertyState;
    .locals 0

    .line 20
    iget-object p0, p0, Lcom/mimikko/user/beans/models/SignRecordEntity;->$userId_state:Lio/requery/proxy/PropertyState;

    return-object p0
.end method

.method static synthetic access$302(Lcom/mimikko/user/beans/models/SignRecordEntity;Lio/requery/proxy/PropertyState;)Lio/requery/proxy/PropertyState;
    .locals 0

    .line 20
    iput-object p1, p0, Lcom/mimikko/user/beans/models/SignRecordEntity;->$userId_state:Lio/requery/proxy/PropertyState;

    return-object p1
.end method

.method static synthetic access$400(Lcom/mimikko/user/beans/models/SignRecordEntity;)Lio/requery/proxy/i;
    .locals 0

    .line 20
    iget-object p0, p0, Lcom/mimikko/user/beans/models/SignRecordEntity;->$proxy:Lio/requery/proxy/i;

    return-object p0
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 1

    .line 238
    instance-of v0, p1, Lcom/mimikko/user/beans/models/SignRecordEntity;

    if-eqz v0, :cond_0

    check-cast p1, Lcom/mimikko/user/beans/models/SignRecordEntity;

    iget-object p1, p1, Lcom/mimikko/user/beans/models/SignRecordEntity;->$proxy:Lio/requery/proxy/i;

    iget-object v0, p0, Lcom/mimikko/user/beans/models/SignRecordEntity;->$proxy:Lio/requery/proxy/i;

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

.method public getKey()Ljava/lang/Long;
    .locals 2

    .line 209
    iget-object v0, p0, Lcom/mimikko/user/beans/models/SignRecordEntity;->$proxy:Lio/requery/proxy/i;

    sget-object v1, Lcom/mimikko/user/beans/models/SignRecordEntity;->KEY:Lio/requery/meta/n;

    invoke-virtual {v0, v1}, Lio/requery/proxy/i;->c(Lio/requery/meta/a;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Long;

    return-object v0
.end method

.method public getLocalTime()J
    .locals 2

    .line 221
    iget-object v0, p0, Lcom/mimikko/user/beans/models/SignRecordEntity;->$proxy:Lio/requery/proxy/i;

    sget-object v1, Lcom/mimikko/user/beans/models/SignRecordEntity;->LOCAL_TIME:Lio/requery/meta/n;

    invoke-virtual {v0, v1}, Lio/requery/proxy/i;->c(Lio/requery/meta/a;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    return-wide v0
.end method

.method public getServerTime()J
    .locals 2

    .line 213
    iget-object v0, p0, Lcom/mimikko/user/beans/models/SignRecordEntity;->$proxy:Lio/requery/proxy/i;

    sget-object v1, Lcom/mimikko/user/beans/models/SignRecordEntity;->SERVER_TIME:Lio/requery/meta/n;

    invoke-virtual {v0, v1}, Lio/requery/proxy/i;->c(Lio/requery/meta/a;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    return-wide v0
.end method

.method public getUserId()Ljava/lang/String;
    .locals 2

    .line 229
    iget-object v0, p0, Lcom/mimikko/user/beans/models/SignRecordEntity;->$proxy:Lio/requery/proxy/i;

    sget-object v1, Lcom/mimikko/user/beans/models/SignRecordEntity;->USER_ID:Lio/requery/meta/n;

    invoke-virtual {v0, v1}, Lio/requery/proxy/i;->c(Lio/requery/meta/a;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method public hashCode()I
    .locals 1

    .line 243
    iget-object v0, p0, Lcom/mimikko/user/beans/models/SignRecordEntity;->$proxy:Lio/requery/proxy/i;

    invoke-virtual {v0}, Lio/requery/proxy/i;->hashCode()I

    move-result v0

    return v0
.end method

.method public setLocalTime(J)V
    .locals 2

    .line 225
    iget-object v0, p0, Lcom/mimikko/user/beans/models/SignRecordEntity;->$proxy:Lio/requery/proxy/i;

    sget-object v1, Lcom/mimikko/user/beans/models/SignRecordEntity;->LOCAL_TIME:Lio/requery/meta/n;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Lio/requery/proxy/i;->set(Lio/requery/meta/a;Ljava/lang/Object;)V

    return-void
.end method

.method public setServerTime(J)V
    .locals 2

    .line 217
    iget-object v0, p0, Lcom/mimikko/user/beans/models/SignRecordEntity;->$proxy:Lio/requery/proxy/i;

    sget-object v1, Lcom/mimikko/user/beans/models/SignRecordEntity;->SERVER_TIME:Lio/requery/meta/n;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Lio/requery/proxy/i;->set(Lio/requery/meta/a;Ljava/lang/Object;)V

    return-void
.end method

.method public setUserId(Ljava/lang/String;)V
    .locals 2

    .line 233
    iget-object v0, p0, Lcom/mimikko/user/beans/models/SignRecordEntity;->$proxy:Lio/requery/proxy/i;

    sget-object v1, Lcom/mimikko/user/beans/models/SignRecordEntity;->USER_ID:Lio/requery/meta/n;

    invoke-virtual {v0, v1, p1}, Lio/requery/proxy/i;->set(Lio/requery/meta/a;Ljava/lang/Object;)V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .line 248
    iget-object v0, p0, Lcom/mimikko/user/beans/models/SignRecordEntity;->$proxy:Lio/requery/proxy/i;

    invoke-virtual {v0}, Lio/requery/proxy/i;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
