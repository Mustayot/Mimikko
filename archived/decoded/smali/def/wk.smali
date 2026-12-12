.class public Ldef/wk;
.super Ldef/we;
.source "TextSampleEntry.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldef/wk$a;,
        Ldef/wk$b;
    }
.end annotation


# static fields
.field public static final aMD:Ljava/lang/String; = "tx3g"

.field public static final aNU:Ljava/lang/String; = "enct"


# instance fields
.field private aOk:J

.field private aOl:I

.field private aOm:I

.field private aOn:[I

.field private aOo:Ldef/wk$a;

.field private aOp:Ldef/wk$b;


# direct methods
.method public constructor <init>()V
    .locals 1

    const-string v0, "tx3g"

    .line 60
    invoke-direct {p0, v0}, Ldef/we;-><init>(Ljava/lang/String;)V

    const/4 v0, 0x4

    .line 55
    new-array v0, v0, [I

    iput-object v0, p0, Ldef/wk;->aOn:[I

    .line 56
    new-instance v0, Ldef/wk$a;

    invoke-direct {v0}, Ldef/wk$a;-><init>()V

    iput-object v0, p0, Ldef/wk;->aOo:Ldef/wk$a;

    .line 57
    new-instance v0, Ldef/wk$b;

    invoke-direct {v0}, Ldef/wk$b;-><init>()V

    iput-object v0, p0, Ldef/wk;->aOp:Ldef/wk$b;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 0

    .line 64
    invoke-direct {p0, p1}, Ldef/we;-><init>(Ljava/lang/String;)V

    const/4 p1, 0x4

    .line 55
    new-array p1, p1, [I

    iput-object p1, p0, Ldef/wk;->aOn:[I

    .line 56
    new-instance p1, Ldef/wk$a;

    invoke-direct {p1}, Ldef/wk$a;-><init>()V

    iput-object p1, p0, Ldef/wk;->aOo:Ldef/wk$a;

    .line 57
    new-instance p1, Ldef/wk$b;

    invoke-direct {p1}, Ldef/wk$b;-><init>()V

    iput-object p1, p0, Ldef/wk;->aOp:Ldef/wk$b;

    return-void
.end method


# virtual methods
.method public FA()Z
    .locals 5

    .line 195
    iget-wide v0, p0, Ldef/wk;->aOk:J

    const-wide/32 v2, 0x40000

    and-long/2addr v0, v2

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public FB()I
    .locals 1

    .line 208
    iget v0, p0, Ldef/wk;->aOl:I

    return v0
.end method

.method public FC()I
    .locals 1

    .line 216
    iget v0, p0, Ldef/wk;->aOm:I

    return v0
.end method

.method public FD()[I
    .locals 1

    .line 224
    iget-object v0, p0, Ldef/wk;->aOn:[I

    return-object v0
.end method

.method public Ft()Ldef/wk$a;
    .locals 1

    .line 118
    iget-object v0, p0, Ldef/wk;->aOo:Ldef/wk$a;

    return-object v0
.end method

.method public Fu()Ldef/wk$b;
    .locals 1

    .line 126
    iget-object v0, p0, Ldef/wk;->aOp:Ldef/wk$b;

    return-object v0
.end method

.method public Fv()Z
    .locals 5

    .line 134
    iget-wide v0, p0, Ldef/wk;->aOk:J

    const-wide/16 v2, 0x20

    and-long/2addr v0, v2

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public Fw()Z
    .locals 5

    .line 146
    iget-wide v0, p0, Ldef/wk;->aOk:J

    const-wide/16 v2, 0x40

    and-long/2addr v0, v2

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public Fx()Z
    .locals 5

    .line 158
    iget-wide v0, p0, Ldef/wk;->aOk:J

    const-wide/16 v2, 0x180

    and-long/2addr v0, v2

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public Fy()Z
    .locals 5

    .line 170
    iget-wide v0, p0, Ldef/wk;->aOk:J

    const-wide/16 v2, 0x800

    and-long/2addr v0, v2

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public Fz()Z
    .locals 5

    .line 182
    iget-wide v0, p0, Ldef/wk;->aOk:J

    const-wide/32 v2, 0x20000

    and-long/2addr v0, v2

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public a(Ldef/aap;Ljava/nio/ByteBuffer;JLdef/si;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/16 p2, 0x26

    .line 73
    invoke-static {p2}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object p2

    .line 74
    invoke-interface {p1, p2}, Ldef/aap;->read(Ljava/nio/ByteBuffer;)I

    const/4 v0, 0x6

    .line 75
    invoke-virtual {p2, v0}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 76
    invoke-static {p2}, Ldef/sm;->p(Ljava/nio/ByteBuffer;)I

    move-result v0

    iput v0, p0, Ldef/wk;->aLm:I

    .line 77
    invoke-static {p2}, Ldef/sm;->n(Ljava/nio/ByteBuffer;)J

    move-result-wide v0

    iput-wide v0, p0, Ldef/wk;->aOk:J

    .line 78
    invoke-static {p2}, Ldef/sm;->r(Ljava/nio/ByteBuffer;)I

    move-result v0

    iput v0, p0, Ldef/wk;->aOl:I

    .line 79
    invoke-static {p2}, Ldef/sm;->r(Ljava/nio/ByteBuffer;)I

    move-result v0

    iput v0, p0, Ldef/wk;->aOm:I

    const/4 v0, 0x4

    .line 80
    new-array v0, v0, [I

    iput-object v0, p0, Ldef/wk;->aOn:[I

    .line 81
    iget-object v0, p0, Ldef/wk;->aOn:[I

    invoke-static {p2}, Ldef/sm;->r(Ljava/nio/ByteBuffer;)I

    move-result v1

    const/4 v2, 0x0

    aput v1, v0, v2

    .line 82
    iget-object v0, p0, Ldef/wk;->aOn:[I

    invoke-static {p2}, Ldef/sm;->r(Ljava/nio/ByteBuffer;)I

    move-result v1

    const/4 v2, 0x1

    aput v1, v0, v2

    .line 83
    iget-object v0, p0, Ldef/wk;->aOn:[I

    invoke-static {p2}, Ldef/sm;->r(Ljava/nio/ByteBuffer;)I

    move-result v1

    const/4 v2, 0x2

    aput v1, v0, v2

    .line 84
    iget-object v0, p0, Ldef/wk;->aOn:[I

    invoke-static {p2}, Ldef/sm;->r(Ljava/nio/ByteBuffer;)I

    move-result v1

    const/4 v2, 0x3

    aput v1, v0, v2

    .line 85
    new-instance v0, Ldef/wk$a;

    invoke-direct {v0}, Ldef/wk$a;-><init>()V

    iput-object v0, p0, Ldef/wk;->aOo:Ldef/wk$a;

    .line 86
    iget-object v0, p0, Ldef/wk;->aOo:Ldef/wk$a;

    invoke-virtual {v0, p2}, Ldef/wk$a;->H(Ljava/nio/ByteBuffer;)V

    .line 88
    new-instance v0, Ldef/wk$b;

    invoke-direct {v0}, Ldef/wk$b;-><init>()V

    iput-object v0, p0, Ldef/wk;->aOp:Ldef/wk$b;

    .line 89
    iget-object v0, p0, Ldef/wk;->aOp:Ldef/wk$b;

    invoke-virtual {v0, p2}, Ldef/wk$b;->H(Ljava/nio/ByteBuffer;)V

    const-wide/16 v0, 0x26

    sub-long/2addr p3, v0

    .line 90
    invoke-virtual {p0, p1, p3, p4, p5}, Ldef/wk;->a(Ldef/aap;JLdef/si;)V

    return-void
.end method

.method public a(Ldef/wk$a;)V
    .locals 0

    .line 122
    iput-object p1, p0, Ldef/wk;->aOo:Ldef/wk$a;

    return-void
.end method

.method public a(Ldef/wk$b;)V
    .locals 0

    .line 130
    iput-object p1, p0, Ldef/wk;->aOp:Ldef/wk$b;

    return-void
.end method

.method public a(Ljava/nio/channels/WritableByteChannel;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 95
    invoke-virtual {p0}, Ldef/wk;->JD()Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/nio/channels/WritableByteChannel;->write(Ljava/nio/ByteBuffer;)I

    const/16 v0, 0x26

    .line 96
    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    const/4 v1, 0x6

    .line 97
    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 98
    iget v1, p0, Ldef/wk;->aLm:I

    invoke-static {v0, v1}, Ldef/so;->d(Ljava/nio/ByteBuffer;I)V

    .line 99
    iget-wide v1, p0, Ldef/wk;->aOk:J

    invoke-static {v0, v1, v2}, Ldef/so;->b(Ljava/nio/ByteBuffer;J)V

    .line 100
    iget v1, p0, Ldef/wk;->aOl:I

    invoke-static {v0, v1}, Ldef/so;->f(Ljava/nio/ByteBuffer;I)V

    .line 101
    iget v1, p0, Ldef/wk;->aOm:I

    invoke-static {v0, v1}, Ldef/so;->f(Ljava/nio/ByteBuffer;I)V

    .line 102
    iget-object v1, p0, Ldef/wk;->aOn:[I

    const/4 v2, 0x0

    aget v1, v1, v2

    invoke-static {v0, v1}, Ldef/so;->f(Ljava/nio/ByteBuffer;I)V

    .line 103
    iget-object v1, p0, Ldef/wk;->aOn:[I

    const/4 v2, 0x1

    aget v1, v1, v2

    invoke-static {v0, v1}, Ldef/so;->f(Ljava/nio/ByteBuffer;I)V

    .line 104
    iget-object v1, p0, Ldef/wk;->aOn:[I

    const/4 v2, 0x2

    aget v1, v1, v2

    invoke-static {v0, v1}, Ldef/so;->f(Ljava/nio/ByteBuffer;I)V

    .line 105
    iget-object v1, p0, Ldef/wk;->aOn:[I

    const/4 v2, 0x3

    aget v1, v1, v2

    invoke-static {v0, v1}, Ldef/so;->f(Ljava/nio/ByteBuffer;I)V

    .line 106
    iget-object v1, p0, Ldef/wk;->aOo:Ldef/wk$a;

    invoke-virtual {v1, v0}, Ldef/wk$a;->B(Ljava/nio/ByteBuffer;)V

    .line 107
    iget-object v1, p0, Ldef/wk;->aOp:Ldef/wk$b;

    invoke-virtual {v1, v0}, Ldef/wk$b;->B(Ljava/nio/ByteBuffer;)V

    .line 108
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->rewind()Ljava/nio/Buffer;

    move-result-object v0

    check-cast v0, Ljava/nio/ByteBuffer;

    invoke-interface {p1, v0}, Ljava/nio/channels/WritableByteChannel;->write(Ljava/nio/ByteBuffer;)I

    .line 109
    invoke-virtual {p0, p1}, Ldef/wk;->b(Ljava/nio/channels/WritableByteChannel;)V

    return-void
.end method

.method public bB(Z)V
    .locals 4

    if-eqz p1, :cond_0

    .line 139
    iget-wide v0, p0, Ldef/wk;->aOk:J

    const-wide/16 v2, 0x20

    or-long/2addr v0, v2

    iput-wide v0, p0, Ldef/wk;->aOk:J

    goto :goto_0

    .line 141
    :cond_0
    iget-wide v0, p0, Ldef/wk;->aOk:J

    const-wide/16 v2, -0x21

    and-long/2addr v0, v2

    iput-wide v0, p0, Ldef/wk;->aOk:J

    :goto_0
    return-void
.end method

.method public bC(Z)V
    .locals 4

    if-eqz p1, :cond_0

    .line 151
    iget-wide v0, p0, Ldef/wk;->aOk:J

    const-wide/16 v2, 0x40

    or-long/2addr v0, v2

    iput-wide v0, p0, Ldef/wk;->aOk:J

    goto :goto_0

    .line 153
    :cond_0
    iget-wide v0, p0, Ldef/wk;->aOk:J

    const-wide/16 v2, -0x41

    and-long/2addr v0, v2

    iput-wide v0, p0, Ldef/wk;->aOk:J

    :goto_0
    return-void
.end method

.method public bD(Z)V
    .locals 4

    if-eqz p1, :cond_0

    .line 163
    iget-wide v0, p0, Ldef/wk;->aOk:J

    const-wide/16 v2, 0x180

    or-long/2addr v0, v2

    iput-wide v0, p0, Ldef/wk;->aOk:J

    goto :goto_0

    .line 165
    :cond_0
    iget-wide v0, p0, Ldef/wk;->aOk:J

    const-wide/16 v2, -0x181

    and-long/2addr v0, v2

    iput-wide v0, p0, Ldef/wk;->aOk:J

    :goto_0
    return-void
.end method

.method public bE(Z)V
    .locals 4

    if-eqz p1, :cond_0

    .line 175
    iget-wide v0, p0, Ldef/wk;->aOk:J

    const-wide/16 v2, 0x800

    or-long/2addr v0, v2

    iput-wide v0, p0, Ldef/wk;->aOk:J

    goto :goto_0

    .line 177
    :cond_0
    iget-wide v0, p0, Ldef/wk;->aOk:J

    const-wide/16 v2, -0x801

    and-long/2addr v0, v2

    iput-wide v0, p0, Ldef/wk;->aOk:J

    :goto_0
    return-void
.end method

.method public bF(Z)V
    .locals 4

    if-eqz p1, :cond_0

    .line 187
    iget-wide v0, p0, Ldef/wk;->aOk:J

    const-wide/32 v2, 0x20000

    or-long/2addr v0, v2

    iput-wide v0, p0, Ldef/wk;->aOk:J

    goto :goto_0

    .line 189
    :cond_0
    iget-wide v0, p0, Ldef/wk;->aOk:J

    const-wide/32 v2, -0x20001

    and-long/2addr v0, v2

    iput-wide v0, p0, Ldef/wk;->aOk:J

    :goto_0
    return-void
.end method

.method public bG(Z)V
    .locals 4

    if-eqz p1, :cond_0

    .line 200
    iget-wide v0, p0, Ldef/wk;->aOk:J

    const-wide/32 v2, 0x40000

    or-long/2addr v0, v2

    iput-wide v0, p0, Ldef/wk;->aOk:J

    goto :goto_0

    .line 202
    :cond_0
    iget-wide v0, p0, Ldef/wk;->aOk:J

    const-wide/32 v2, -0x40001

    and-long/2addr v0, v2

    iput-wide v0, p0, Ldef/wk;->aOk:J

    :goto_0
    return-void
.end method

.method public en(I)V
    .locals 0

    .line 212
    iput p1, p0, Ldef/wk;->aOl:I

    return-void
.end method

.method public eo(I)V
    .locals 0

    .line 220
    iput p1, p0, Ldef/wk;->aOm:I

    return-void
.end method

.method public getSize()J
    .locals 5

    .line 390
    invoke-virtual {p0}, Ldef/wk;->JE()J

    move-result-wide v0

    const-wide/16 v2, 0x26

    add-long/2addr v0, v2

    .line 392
    iget-boolean v2, p0, Ldef/wk;->aNC:Z

    if-nez v2, :cond_1

    const-wide v2, 0x100000000L

    cmp-long v4, v0, v2

    if-ltz v4, :cond_0

    goto :goto_0

    :cond_0
    const/16 v2, 0x8

    goto :goto_1

    :cond_1
    :goto_0
    const/16 v2, 0x10

    :goto_1
    int-to-long v2, v2

    add-long/2addr v0, v2

    return-wide v0
.end method

.method public j([I)V
    .locals 0

    .line 228
    iput-object p1, p0, Ldef/wk;->aOn:[I

    return-void
.end method

.method public setType(Ljava/lang/String;)V
    .locals 0

    .line 68
    iput-object p1, p0, Ldef/wk;->type:Ljava/lang/String;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    const-string v0, "TextSampleEntry"

    return-object v0
.end method
