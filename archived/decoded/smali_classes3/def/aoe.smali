.class public Ldef/aoe;
.super Ljava/lang/Object;
.source "ConnectionProfile.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldef/aoe$a;
    }
.end annotation


# static fields
.field static final bxJ:I = -0x1


# instance fields
.field final bxK:J

.field final bxL:J

.field final bxM:J

.field private final bxN:Z

.field private final bxO:Z

.field final contentLength:J


# direct methods
.method private constructor <init>()V
    .locals 2

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, 0x0

    .line 45
    iput-wide v0, p0, Ldef/aoe;->bxK:J

    .line 46
    iput-wide v0, p0, Ldef/aoe;->bxL:J

    .line 47
    iput-wide v0, p0, Ldef/aoe;->bxM:J

    .line 48
    iput-wide v0, p0, Ldef/aoe;->contentLength:J

    const/4 v0, 0x0

    .line 50
    iput-boolean v0, p0, Ldef/aoe;->bxN:Z

    const/4 v0, 0x1

    .line 51
    iput-boolean v0, p0, Ldef/aoe;->bxO:Z

    return-void
.end method

.method private constructor <init>(JJJJ)V
    .locals 10

    const/4 v9, 0x0

    move-object v0, p0

    move-wide v1, p1

    move-wide v3, p3

    move-wide v5, p5

    move-wide/from16 v7, p7

    .line 56
    invoke-direct/range {v0 .. v9}, Ldef/aoe;-><init>(JJJJZ)V

    return-void
.end method

.method synthetic constructor <init>(JJJJLdef/aoe$1;)V
    .locals 0

    .line 28
    invoke-direct/range {p0 .. p8}, Ldef/aoe;-><init>(JJJJ)V

    return-void
.end method

.method private constructor <init>(JJJJZ)V
    .locals 3

    .line 61
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-nez v2, :cond_0

    cmp-long v2, p5, v0

    if-eqz v2, :cond_1

    :cond_0
    if-nez p9, :cond_2

    .line 66
    :cond_1
    iput-wide p1, p0, Ldef/aoe;->bxK:J

    .line 67
    iput-wide p3, p0, Ldef/aoe;->bxL:J

    .line 68
    iput-wide p5, p0, Ldef/aoe;->bxM:J

    .line 69
    iput-wide p7, p0, Ldef/aoe;->contentLength:J

    .line 70
    iput-boolean p9, p0, Ldef/aoe;->bxN:Z

    const/4 p1, 0x0

    .line 71
    iput-boolean p1, p0, Ldef/aoe;->bxO:Z

    return-void

    .line 63
    :cond_2
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p1
.end method

.method synthetic constructor <init>(JJJJZLdef/aoe$1;)V
    .locals 0

    .line 28
    invoke-direct/range {p0 .. p9}, Ldef/aoe;-><init>(JJJJZ)V

    return-void
.end method

.method synthetic constructor <init>(Ldef/aoe$1;)V
    .locals 0

    .line 28
    invoke-direct {p0}, Ldef/aoe;-><init>()V

    return-void
.end method


# virtual methods
.method public d(Ldef/anv;)V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/net/ProtocolException;
        }
    .end annotation

    .line 75
    iget-boolean v0, p0, Ldef/aoe;->bxN:Z

    if-eqz v0, :cond_0

    return-void

    .line 77
    :cond_0
    iget-boolean v0, p0, Ldef/aoe;->bxO:Z

    if-eqz v0, :cond_1

    invoke-static {}, Ldef/apd;->Vw()Ldef/apd;

    move-result-object v0

    iget-boolean v0, v0, Ldef/apd;->bBE:Z

    if-eqz v0, :cond_1

    const-string v0, "HEAD"

    .line 78
    invoke-interface {p1, v0}, Ldef/anv;->du(Ljava/lang/String;)Z

    .line 82
    :cond_1
    iget-wide v0, p0, Ldef/aoe;->bxM:J

    const-wide/16 v2, -0x1

    const/4 v4, 0x0

    const/4 v5, 0x1

    cmp-long v6, v0, v2

    if-nez v6, :cond_2

    const-string v0, "bytes=%d-"

    .line 83
    new-array v1, v5, [Ljava/lang/Object;

    iget-wide v2, p0, Ldef/aoe;->bxL:J

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    aput-object v2, v1, v4

    invoke-static {v0, v1}, Ldef/apf;->h(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_2
    const-string v0, "bytes=%d-%d"

    const/4 v1, 0x2

    .line 85
    new-array v1, v1, [Ljava/lang/Object;

    iget-wide v2, p0, Ldef/aoe;->bxL:J

    .line 86
    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    aput-object v2, v1, v4

    iget-wide v2, p0, Ldef/aoe;->bxM:J

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    aput-object v2, v1, v5

    invoke-static {v0, v1}, Ldef/apf;->h(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    :goto_0
    const-string v1, "Range"

    .line 88
    invoke-interface {p1, v1, v0}, Ldef/anv;->addHeader(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 4

    const-string v0, "range[%d, %d) current offset[%d]"

    const/4 v1, 0x3

    .line 93
    new-array v1, v1, [Ljava/lang/Object;

    iget-wide v2, p0, Ldef/aoe;->bxK:J

    .line 94
    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    const/4 v3, 0x0

    aput-object v2, v1, v3

    iget-wide v2, p0, Ldef/aoe;->bxM:J

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    const/4 v3, 0x1

    aput-object v2, v1, v3

    iget-wide v2, p0, Ldef/aoe;->bxL:J

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    const/4 v3, 0x2

    aput-object v2, v1, v3

    .line 93
    invoke-static {v0, v1}, Ldef/apf;->h(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
