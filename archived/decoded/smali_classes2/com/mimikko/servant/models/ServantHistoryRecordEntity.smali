.class public Lcom/mimikko/servant/models/ServantHistoryRecordEntity;
.super Ljava/lang/Object;
.source "ServantHistoryRecordEntity.java"

# interfaces
.implements Landroid/os/Parcelable;
.implements Lcom/mimikko/servant/models/ServantHistoryRecord;
.implements Lio/requery/v;


# static fields
.field public static final $TYPE:Lio/requery/meta/r;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/requery/meta/r<",
            "Lcom/mimikko/servant/models/ServantHistoryRecordEntity;",
            ">;"
        }
    .end annotation
.end field

.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lcom/mimikko/servant/models/ServantHistoryRecordEntity;",
            ">;"
        }
    .end annotation
.end field

.field public static final DOC:Lio/requery/meta/n;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/requery/meta/n<",
            "Lcom/mimikko/servant/models/ServantHistoryRecordEntity;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public static final ID:Lio/requery/meta/n;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/requery/meta/n<",
            "Lcom/mimikko/servant/models/ServantHistoryRecordEntity;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final PARCELER:Ldef/bor;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/bor<",
            "Lcom/mimikko/servant/models/ServantHistoryRecordEntity;",
            ">;"
        }
    .end annotation
.end field

.field public static final SERVANT_ID:Lio/requery/meta/n;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/requery/meta/n<",
            "Lcom/mimikko/servant/models/ServantHistoryRecordEntity;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public static final TIME_STAMP:Lio/requery/meta/n;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/requery/meta/n<",
            "Lcom/mimikko/servant/models/ServantHistoryRecordEntity;",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private $doc_state:Lio/requery/proxy/PropertyState;

.field private $id_state:Lio/requery/proxy/PropertyState;

.field private final transient $proxy:Lio/requery/proxy/i;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/requery/proxy/i<",
            "Lcom/mimikko/servant/models/ServantHistoryRecordEntity;",
            ">;"
        }
    .end annotation
.end field

.field private $servantId_state:Lio/requery/proxy/PropertyState;

.field private $timeStamp_state:Lio/requery/proxy/PropertyState;

.field private doc:Ljava/lang/String;

.field private id:Ljava/lang/String;

.field private servantId:Ljava/lang/String;

.field private timeStamp:J


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .line 25
    new-instance v0, Lio/requery/meta/b;

    const-string v1, "id"

    const-class v2, Ljava/lang/String;

    invoke-direct {v0, v1, v2}, Lio/requery/meta/b;-><init>(Ljava/lang/String;Ljava/lang/Class;)V

    new-instance v1, Lcom/mimikko/servant/models/ServantHistoryRecordEntity$2;

    invoke-direct {v1}, Lcom/mimikko/servant/models/ServantHistoryRecordEntity$2;-><init>()V

    .line 27
    invoke-virtual {v0, v1}, Lio/requery/meta/b;->b(Lio/requery/proxy/y;)Lio/requery/meta/b;

    move-result-object v0

    const-string v1, "getId"

    .line 38
    invoke-virtual {v0, v1}, Lio/requery/meta/b;->mo(Ljava/lang/String;)Lio/requery/meta/b;

    move-result-object v0

    new-instance v1, Lcom/mimikko/servant/models/ServantHistoryRecordEntity$1;

    invoke-direct {v1}, Lcom/mimikko/servant/models/ServantHistoryRecordEntity$1;-><init>()V

    .line 39
    invoke-virtual {v0, v1}, Lio/requery/meta/b;->c(Lio/requery/proxy/y;)Lio/requery/meta/b;

    move-result-object v0

    const/4 v1, 0x1

    .line 50
    invoke-virtual {v0, v1}, Lio/requery/meta/b;->ge(Z)Lio/requery/meta/b;

    move-result-object v0

    const/4 v2, 0x0

    .line 51
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gb(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 52
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gd(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 53
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gf(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 54
    invoke-virtual {v0, v1}, Lio/requery/meta/b;->gg(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 55
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gh(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 56
    invoke-virtual {v0}, Lio/requery/meta/b;->aGX()Lio/requery/meta/n;

    move-result-object v0

    sput-object v0, Lcom/mimikko/servant/models/ServantHistoryRecordEntity;->ID:Lio/requery/meta/n;

    .line 58
    new-instance v0, Lio/requery/meta/b;

    const-string v3, "timeStamp"

    sget-object v4, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    invoke-direct {v0, v3, v4}, Lio/requery/meta/b;-><init>(Ljava/lang/String;Ljava/lang/Class;)V

    new-instance v3, Lcom/mimikko/servant/models/ServantHistoryRecordEntity$4;

    invoke-direct {v3}, Lcom/mimikko/servant/models/ServantHistoryRecordEntity$4;-><init>()V

    .line 60
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->b(Lio/requery/proxy/y;)Lio/requery/meta/b;

    move-result-object v0

    const-string v3, "getTimeStamp"

    .line 83
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->mo(Ljava/lang/String;)Lio/requery/meta/b;

    move-result-object v0

    new-instance v3, Lcom/mimikko/servant/models/ServantHistoryRecordEntity$3;

    invoke-direct {v3}, Lcom/mimikko/servant/models/ServantHistoryRecordEntity$3;-><init>()V

    .line 84
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->c(Lio/requery/proxy/y;)Lio/requery/meta/b;

    move-result-object v0

    .line 95
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gb(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 96
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gd(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 97
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gf(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 98
    invoke-virtual {v0, v1}, Lio/requery/meta/b;->gg(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 99
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gh(Z)Lio/requery/meta/b;

    move-result-object v0

    const-string v3, "0"

    .line 100
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->mm(Ljava/lang/String;)Lio/requery/meta/b;

    move-result-object v0

    .line 101
    invoke-virtual {v0}, Lio/requery/meta/b;->aGX()Lio/requery/meta/n;

    move-result-object v0

    sput-object v0, Lcom/mimikko/servant/models/ServantHistoryRecordEntity;->TIME_STAMP:Lio/requery/meta/n;

    .line 103
    new-instance v0, Lio/requery/meta/b;

    const-string v3, "doc"

    const-class v4, Ljava/lang/String;

    invoke-direct {v0, v3, v4}, Lio/requery/meta/b;-><init>(Ljava/lang/String;Ljava/lang/Class;)V

    new-instance v3, Lcom/mimikko/servant/models/ServantHistoryRecordEntity$6;

    invoke-direct {v3}, Lcom/mimikko/servant/models/ServantHistoryRecordEntity$6;-><init>()V

    .line 105
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->b(Lio/requery/proxy/y;)Lio/requery/meta/b;

    move-result-object v0

    const-string v3, "getDoc"

    .line 116
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->mo(Ljava/lang/String;)Lio/requery/meta/b;

    move-result-object v0

    new-instance v3, Lcom/mimikko/servant/models/ServantHistoryRecordEntity$5;

    invoke-direct {v3}, Lcom/mimikko/servant/models/ServantHistoryRecordEntity$5;-><init>()V

    .line 117
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->c(Lio/requery/proxy/y;)Lio/requery/meta/b;

    move-result-object v0

    .line 128
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gb(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 129
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gd(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 130
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gf(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 131
    invoke-virtual {v0, v1}, Lio/requery/meta/b;->gg(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 132
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gh(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 133
    invoke-virtual {v0}, Lio/requery/meta/b;->aGX()Lio/requery/meta/n;

    move-result-object v0

    sput-object v0, Lcom/mimikko/servant/models/ServantHistoryRecordEntity;->DOC:Lio/requery/meta/n;

    .line 135
    new-instance v0, Lio/requery/meta/b;

    const-string v3, "servantId"

    const-class v4, Ljava/lang/String;

    invoke-direct {v0, v3, v4}, Lio/requery/meta/b;-><init>(Ljava/lang/String;Ljava/lang/Class;)V

    new-instance v3, Lcom/mimikko/servant/models/ServantHistoryRecordEntity$8;

    invoke-direct {v3}, Lcom/mimikko/servant/models/ServantHistoryRecordEntity$8;-><init>()V

    .line 137
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->b(Lio/requery/proxy/y;)Lio/requery/meta/b;

    move-result-object v0

    const-string v3, "getServantId"

    .line 148
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->mo(Ljava/lang/String;)Lio/requery/meta/b;

    move-result-object v0

    new-instance v3, Lcom/mimikko/servant/models/ServantHistoryRecordEntity$7;

    invoke-direct {v3}, Lcom/mimikko/servant/models/ServantHistoryRecordEntity$7;-><init>()V

    .line 149
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->c(Lio/requery/proxy/y;)Lio/requery/meta/b;

    move-result-object v0

    .line 160
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gb(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 161
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gd(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 162
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gf(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 163
    invoke-virtual {v0, v1}, Lio/requery/meta/b;->gg(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 164
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gh(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 165
    invoke-virtual {v0}, Lio/requery/meta/b;->aGX()Lio/requery/meta/n;

    move-result-object v0

    sput-object v0, Lcom/mimikko/servant/models/ServantHistoryRecordEntity;->SERVANT_ID:Lio/requery/meta/n;

    .line 167
    new-instance v0, Lio/requery/meta/s;

    const-class v3, Lcom/mimikko/servant/models/ServantHistoryRecordEntity;

    const-string v4, "ServantHistoryRecord"

    invoke-direct {v0, v3, v4}, Lio/requery/meta/s;-><init>(Ljava/lang/Class;Ljava/lang/String;)V

    const-class v3, Lcom/mimikko/servant/models/ServantHistoryRecord;

    .line 168
    invoke-virtual {v0, v3}, Lio/requery/meta/s;->ar(Ljava/lang/Class;)Lio/requery/meta/s;

    move-result-object v0

    .line 169
    invoke-virtual {v0, v1}, Lio/requery/meta/s;->gj(Z)Lio/requery/meta/s;

    move-result-object v0

    .line 170
    invoke-virtual {v0, v2}, Lio/requery/meta/s;->gk(Z)Lio/requery/meta/s;

    move-result-object v0

    .line 171
    invoke-virtual {v0, v2}, Lio/requery/meta/s;->gl(Z)Lio/requery/meta/s;

    move-result-object v0

    .line 172
    invoke-virtual {v0, v2}, Lio/requery/meta/s;->gm(Z)Lio/requery/meta/s;

    move-result-object v0

    .line 173
    invoke-virtual {v0, v2}, Lio/requery/meta/s;->gn(Z)Lio/requery/meta/s;

    move-result-object v0

    new-instance v1, Lcom/mimikko/servant/models/ServantHistoryRecordEntity$10;

    invoke-direct {v1}, Lcom/mimikko/servant/models/ServantHistoryRecordEntity$10;-><init>()V

    .line 174
    invoke-virtual {v0, v1}, Lio/requery/meta/s;->e(Ldef/btu;)Lio/requery/meta/s;

    move-result-object v0

    new-instance v1, Lcom/mimikko/servant/models/ServantHistoryRecordEntity$9;

    invoke-direct {v1}, Lcom/mimikko/servant/models/ServantHistoryRecordEntity$9;-><init>()V

    .line 180
    invoke-virtual {v0, v1}, Lio/requery/meta/s;->a(Ldef/bts;)Lio/requery/meta/s;

    move-result-object v0

    sget-object v1, Lcom/mimikko/servant/models/ServantHistoryRecordEntity;->DOC:Lio/requery/meta/n;

    .line 186
    invoke-virtual {v0, v1}, Lio/requery/meta/s;->a(Lio/requery/meta/a;)Lio/requery/meta/s;

    move-result-object v0

    sget-object v1, Lcom/mimikko/servant/models/ServantHistoryRecordEntity;->ID:Lio/requery/meta/n;

    .line 187
    invoke-virtual {v0, v1}, Lio/requery/meta/s;->a(Lio/requery/meta/a;)Lio/requery/meta/s;

    move-result-object v0

    sget-object v1, Lcom/mimikko/servant/models/ServantHistoryRecordEntity;->TIME_STAMP:Lio/requery/meta/n;

    .line 188
    invoke-virtual {v0, v1}, Lio/requery/meta/s;->a(Lio/requery/meta/a;)Lio/requery/meta/s;

    move-result-object v0

    sget-object v1, Lcom/mimikko/servant/models/ServantHistoryRecordEntity;->SERVANT_ID:Lio/requery/meta/n;

    .line 189
    invoke-virtual {v0, v1}, Lio/requery/meta/s;->a(Lio/requery/meta/a;)Lio/requery/meta/s;

    move-result-object v0

    .line 190
    invoke-virtual {v0}, Lio/requery/meta/s;->aHo()Lio/requery/meta/r;

    move-result-object v0

    sput-object v0, Lcom/mimikko/servant/models/ServantHistoryRecordEntity;->$TYPE:Lio/requery/meta/r;

    .line 192
    new-instance v0, Lcom/mimikko/servant/models/ServantHistoryRecordEntity$11;

    invoke-direct {v0}, Lcom/mimikko/servant/models/ServantHistoryRecordEntity$11;-><init>()V

    sput-object v0, Lcom/mimikko/servant/models/ServantHistoryRecordEntity;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 204
    new-instance v0, Ldef/bor;

    sget-object v1, Lcom/mimikko/servant/models/ServantHistoryRecordEntity;->$TYPE:Lio/requery/meta/r;

    invoke-direct {v0, v1}, Ldef/bor;-><init>(Lio/requery/meta/r;)V

    sput-object v0, Lcom/mimikko/servant/models/ServantHistoryRecordEntity;->PARCELER:Ldef/bor;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 224
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 222
    new-instance v0, Lio/requery/proxy/i;

    sget-object v1, Lcom/mimikko/servant/models/ServantHistoryRecordEntity;->$TYPE:Lio/requery/meta/r;

    invoke-direct {v0, p0, v1}, Lio/requery/proxy/i;-><init>(Ljava/lang/Object;Lio/requery/meta/r;)V

    iput-object v0, p0, Lcom/mimikko/servant/models/ServantHistoryRecordEntity;->$proxy:Lio/requery/proxy/i;

    return-void
.end method

.method static synthetic access$000(Lcom/mimikko/servant/models/ServantHistoryRecordEntity;)Lio/requery/proxy/PropertyState;
    .locals 0

    .line 24
    iget-object p0, p0, Lcom/mimikko/servant/models/ServantHistoryRecordEntity;->$id_state:Lio/requery/proxy/PropertyState;

    return-object p0
.end method

.method static synthetic access$002(Lcom/mimikko/servant/models/ServantHistoryRecordEntity;Lio/requery/proxy/PropertyState;)Lio/requery/proxy/PropertyState;
    .locals 0

    .line 24
    iput-object p1, p0, Lcom/mimikko/servant/models/ServantHistoryRecordEntity;->$id_state:Lio/requery/proxy/PropertyState;

    return-object p1
.end method

.method static synthetic access$100(Lcom/mimikko/servant/models/ServantHistoryRecordEntity;)Ljava/lang/String;
    .locals 0

    .line 24
    iget-object p0, p0, Lcom/mimikko/servant/models/ServantHistoryRecordEntity;->id:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$102(Lcom/mimikko/servant/models/ServantHistoryRecordEntity;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 24
    iput-object p1, p0, Lcom/mimikko/servant/models/ServantHistoryRecordEntity;->id:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$200(Lcom/mimikko/servant/models/ServantHistoryRecordEntity;)Lio/requery/proxy/PropertyState;
    .locals 0

    .line 24
    iget-object p0, p0, Lcom/mimikko/servant/models/ServantHistoryRecordEntity;->$timeStamp_state:Lio/requery/proxy/PropertyState;

    return-object p0
.end method

.method static synthetic access$202(Lcom/mimikko/servant/models/ServantHistoryRecordEntity;Lio/requery/proxy/PropertyState;)Lio/requery/proxy/PropertyState;
    .locals 0

    .line 24
    iput-object p1, p0, Lcom/mimikko/servant/models/ServantHistoryRecordEntity;->$timeStamp_state:Lio/requery/proxy/PropertyState;

    return-object p1
.end method

.method static synthetic access$300(Lcom/mimikko/servant/models/ServantHistoryRecordEntity;)J
    .locals 2

    .line 24
    iget-wide v0, p0, Lcom/mimikko/servant/models/ServantHistoryRecordEntity;->timeStamp:J

    return-wide v0
.end method

.method static synthetic access$302(Lcom/mimikko/servant/models/ServantHistoryRecordEntity;J)J
    .locals 0

    .line 24
    iput-wide p1, p0, Lcom/mimikko/servant/models/ServantHistoryRecordEntity;->timeStamp:J

    return-wide p1
.end method

.method static synthetic access$400(Lcom/mimikko/servant/models/ServantHistoryRecordEntity;)Lio/requery/proxy/PropertyState;
    .locals 0

    .line 24
    iget-object p0, p0, Lcom/mimikko/servant/models/ServantHistoryRecordEntity;->$doc_state:Lio/requery/proxy/PropertyState;

    return-object p0
.end method

.method static synthetic access$402(Lcom/mimikko/servant/models/ServantHistoryRecordEntity;Lio/requery/proxy/PropertyState;)Lio/requery/proxy/PropertyState;
    .locals 0

    .line 24
    iput-object p1, p0, Lcom/mimikko/servant/models/ServantHistoryRecordEntity;->$doc_state:Lio/requery/proxy/PropertyState;

    return-object p1
.end method

.method static synthetic access$500(Lcom/mimikko/servant/models/ServantHistoryRecordEntity;)Ljava/lang/String;
    .locals 0

    .line 24
    iget-object p0, p0, Lcom/mimikko/servant/models/ServantHistoryRecordEntity;->doc:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$502(Lcom/mimikko/servant/models/ServantHistoryRecordEntity;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 24
    iput-object p1, p0, Lcom/mimikko/servant/models/ServantHistoryRecordEntity;->doc:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$600(Lcom/mimikko/servant/models/ServantHistoryRecordEntity;)Lio/requery/proxy/PropertyState;
    .locals 0

    .line 24
    iget-object p0, p0, Lcom/mimikko/servant/models/ServantHistoryRecordEntity;->$servantId_state:Lio/requery/proxy/PropertyState;

    return-object p0
.end method

.method static synthetic access$602(Lcom/mimikko/servant/models/ServantHistoryRecordEntity;Lio/requery/proxy/PropertyState;)Lio/requery/proxy/PropertyState;
    .locals 0

    .line 24
    iput-object p1, p0, Lcom/mimikko/servant/models/ServantHistoryRecordEntity;->$servantId_state:Lio/requery/proxy/PropertyState;

    return-object p1
.end method

.method static synthetic access$700(Lcom/mimikko/servant/models/ServantHistoryRecordEntity;)Ljava/lang/String;
    .locals 0

    .line 24
    iget-object p0, p0, Lcom/mimikko/servant/models/ServantHistoryRecordEntity;->servantId:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$702(Lcom/mimikko/servant/models/ServantHistoryRecordEntity;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 24
    iput-object p1, p0, Lcom/mimikko/servant/models/ServantHistoryRecordEntity;->servantId:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$800(Lcom/mimikko/servant/models/ServantHistoryRecordEntity;)Lio/requery/proxy/i;
    .locals 0

    .line 24
    iget-object p0, p0, Lcom/mimikko/servant/models/ServantHistoryRecordEntity;->$proxy:Lio/requery/proxy/i;

    return-object p0
.end method

.method static synthetic access$900()Ldef/bor;
    .locals 1

    .line 24
    sget-object v0, Lcom/mimikko/servant/models/ServantHistoryRecordEntity;->PARCELER:Ldef/bor;

    return-object v0
.end method


# virtual methods
.method public describeContents()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 1

    .line 265
    instance-of v0, p1, Lcom/mimikko/servant/models/ServantHistoryRecordEntity;

    if-eqz v0, :cond_0

    check-cast p1, Lcom/mimikko/servant/models/ServantHistoryRecordEntity;

    iget-object p1, p1, Lcom/mimikko/servant/models/ServantHistoryRecordEntity;->$proxy:Lio/requery/proxy/i;

    iget-object v0, p0, Lcom/mimikko/servant/models/ServantHistoryRecordEntity;->$proxy:Lio/requery/proxy/i;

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

.method public getDoc()Ljava/lang/String;
    .locals 2

    .line 247
    iget-object v0, p0, Lcom/mimikko/servant/models/ServantHistoryRecordEntity;->$proxy:Lio/requery/proxy/i;

    sget-object v1, Lcom/mimikko/servant/models/ServantHistoryRecordEntity;->DOC:Lio/requery/meta/n;

    invoke-virtual {v0, v1}, Lio/requery/proxy/i;->c(Lio/requery/meta/a;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method public getId()Ljava/lang/String;
    .locals 2

    .line 229
    iget-object v0, p0, Lcom/mimikko/servant/models/ServantHistoryRecordEntity;->$proxy:Lio/requery/proxy/i;

    sget-object v1, Lcom/mimikko/servant/models/ServantHistoryRecordEntity;->ID:Lio/requery/meta/n;

    invoke-virtual {v0, v1}, Lio/requery/proxy/i;->c(Lio/requery/meta/a;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method public getServantId()Ljava/lang/String;
    .locals 2

    .line 256
    iget-object v0, p0, Lcom/mimikko/servant/models/ServantHistoryRecordEntity;->$proxy:Lio/requery/proxy/i;

    sget-object v1, Lcom/mimikko/servant/models/ServantHistoryRecordEntity;->SERVANT_ID:Lio/requery/meta/n;

    invoke-virtual {v0, v1}, Lio/requery/proxy/i;->c(Lio/requery/meta/a;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method public getTimeStamp()J
    .locals 2

    .line 238
    iget-object v0, p0, Lcom/mimikko/servant/models/ServantHistoryRecordEntity;->$proxy:Lio/requery/proxy/i;

    sget-object v1, Lcom/mimikko/servant/models/ServantHistoryRecordEntity;->TIME_STAMP:Lio/requery/meta/n;

    invoke-virtual {v0, v1}, Lio/requery/proxy/i;->c(Lio/requery/meta/a;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    return-wide v0
.end method

.method public hashCode()I
    .locals 1

    .line 270
    iget-object v0, p0, Lcom/mimikko/servant/models/ServantHistoryRecordEntity;->$proxy:Lio/requery/proxy/i;

    invoke-virtual {v0}, Lio/requery/proxy/i;->hashCode()I

    move-result v0

    return v0
.end method

.method public setDoc(Ljava/lang/String;)V
    .locals 2

    .line 251
    iget-object v0, p0, Lcom/mimikko/servant/models/ServantHistoryRecordEntity;->$proxy:Lio/requery/proxy/i;

    sget-object v1, Lcom/mimikko/servant/models/ServantHistoryRecordEntity;->DOC:Lio/requery/meta/n;

    invoke-virtual {v0, v1, p1}, Lio/requery/proxy/i;->set(Lio/requery/meta/a;Ljava/lang/Object;)V

    return-void
.end method

.method public setId(Ljava/lang/String;)V
    .locals 2

    .line 233
    iget-object v0, p0, Lcom/mimikko/servant/models/ServantHistoryRecordEntity;->$proxy:Lio/requery/proxy/i;

    sget-object v1, Lcom/mimikko/servant/models/ServantHistoryRecordEntity;->ID:Lio/requery/meta/n;

    invoke-virtual {v0, v1, p1}, Lio/requery/proxy/i;->set(Lio/requery/meta/a;Ljava/lang/Object;)V

    return-void
.end method

.method public setServantId(Ljava/lang/String;)V
    .locals 2

    .line 260
    iget-object v0, p0, Lcom/mimikko/servant/models/ServantHistoryRecordEntity;->$proxy:Lio/requery/proxy/i;

    sget-object v1, Lcom/mimikko/servant/models/ServantHistoryRecordEntity;->SERVANT_ID:Lio/requery/meta/n;

    invoke-virtual {v0, v1, p1}, Lio/requery/proxy/i;->set(Lio/requery/meta/a;Ljava/lang/Object;)V

    return-void
.end method

.method public setTimeStamp(J)V
    .locals 2

    .line 242
    iget-object v0, p0, Lcom/mimikko/servant/models/ServantHistoryRecordEntity;->$proxy:Lio/requery/proxy/i;

    sget-object v1, Lcom/mimikko/servant/models/ServantHistoryRecordEntity;->TIME_STAMP:Lio/requery/meta/n;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Lio/requery/proxy/i;->set(Lio/requery/meta/a;Ljava/lang/Object;)V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .line 275
    iget-object v0, p0, Lcom/mimikko/servant/models/ServantHistoryRecordEntity;->$proxy:Lio/requery/proxy/i;

    invoke-virtual {v0}, Lio/requery/proxy/i;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 0

    .line 285
    sget-object p2, Lcom/mimikko/servant/models/ServantHistoryRecordEntity;->PARCELER:Ldef/bor;

    invoke-virtual {p2, p0, p1}, Ldef/bor;->a(Ljava/lang/Object;Landroid/os/Parcel;)V

    return-void
.end method
