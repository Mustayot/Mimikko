.class public Ldef/wb$a;
.super Ljava/lang/Object;
.source "TrackRunBox.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/wb;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field private aMe:J

.field private aNA:Ldef/vu;

.field private aNB:J

.field private aNz:J


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 67
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(JJLdef/vu;I)V
    .locals 0

    .line 70
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 71
    iput-wide p1, p0, Ldef/wb$a;->aNz:J

    .line 72
    iput-wide p3, p0, Ldef/wb$a;->aMe:J

    .line 73
    iput-object p5, p0, Ldef/wb$a;->aNA:Ldef/vu;

    int-to-long p1, p6

    .line 74
    iput-wide p1, p0, Ldef/wb$a;->aNB:J

    return-void
.end method

.method static synthetic a(Ldef/wb$a;)J
    .locals 2

    .line 62
    iget-wide v0, p0, Ldef/wb$a;->aNz:J

    return-wide v0
.end method

.method static synthetic a(Ldef/wb$a;J)V
    .locals 0

    .line 62
    iput-wide p1, p0, Ldef/wb$a;->aNz:J

    return-void
.end method

.method static synthetic a(Ldef/wb$a;Ldef/vu;)V
    .locals 0

    .line 64
    iput-object p1, p0, Ldef/wb$a;->aNA:Ldef/vu;

    return-void
.end method

.method static synthetic b(Ldef/wb$a;)J
    .locals 2

    .line 63
    iget-wide v0, p0, Ldef/wb$a;->aMe:J

    return-wide v0
.end method

.method static synthetic b(Ldef/wb$a;J)V
    .locals 0

    .line 63
    iput-wide p1, p0, Ldef/wb$a;->aMe:J

    return-void
.end method

.method static synthetic c(Ldef/wb$a;)Ldef/vu;
    .locals 0

    .line 64
    iget-object p0, p0, Ldef/wb$a;->aNA:Ldef/vu;

    return-object p0
.end method

.method static synthetic c(Ldef/wb$a;J)V
    .locals 0

    .line 65
    iput-wide p1, p0, Ldef/wb$a;->aNB:J

    return-void
.end method

.method static synthetic d(Ldef/wb$a;)J
    .locals 2

    .line 65
    iget-wide v0, p0, Ldef/wb$a;->aNB:J

    return-wide v0
.end method


# virtual methods
.method public Fa()J
    .locals 2

    .line 78
    iget-wide v0, p0, Ldef/wb$a;->aNz:J

    return-wide v0
.end method

.method public Fb()Ldef/vu;
    .locals 1

    .line 86
    iget-object v0, p0, Ldef/wb$a;->aNA:Ldef/vu;

    return-object v0
.end method

.method public Fc()J
    .locals 2

    .line 90
    iget-wide v0, p0, Ldef/wb$a;->aNB:J

    return-wide v0
.end method

.method public aH(J)V
    .locals 0

    .line 94
    iput-wide p1, p0, Ldef/wb$a;->aNz:J

    return-void
.end method

.method public am(J)V
    .locals 0

    .line 98
    iput-wide p1, p0, Ldef/wb$a;->aMe:J

    return-void
.end method

.method public c(Ldef/vu;)V
    .locals 0

    .line 102
    iput-object p1, p0, Ldef/wb$a;->aNA:Ldef/vu;

    return-void
.end method

.method public ef(I)V
    .locals 2

    int-to-long v0, p1

    .line 106
    iput-wide v0, p0, Ldef/wb$a;->aNB:J

    return-void
.end method

.method public getSampleSize()J
    .locals 2

    .line 82
    iget-wide v0, p0, Ldef/wb$a;->aMe:J

    return-wide v0
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 111
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Entry{duration="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 112
    iget-wide v1, p0, Ldef/wb$a;->aNz:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", size="

    .line 113
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Ldef/wb$a;->aMe:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", dlags="

    .line 114
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Ldef/wb$a;->aNA:Ldef/vu;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", compTimeOffset="

    .line 115
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Ldef/wb$a;->aNB:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    .line 116
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 111
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
