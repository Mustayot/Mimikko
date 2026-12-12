.class Ldef/ia$5;
.super Ljava/lang/Object;
.source "RandomCompat.java"

# interfaces
.implements Ldef/jk;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/ia;->h(JJ)Ldef/ht;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic aqI:Ldef/ia;

.field private final aqM:J

.field private final aqN:J

.field final synthetic aqO:J

.field final synthetic aqP:J


# direct methods
.method constructor <init>(Ldef/ia;JJ)V
    .locals 0

    .line 284
    iput-object p1, p0, Ldef/ia$5;->aqI:Ldef/ia;

    iput-wide p2, p0, Ldef/ia$5;->aqO:J

    iput-wide p4, p0, Ldef/ia$5;->aqP:J

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 286
    iget-wide p1, p0, Ldef/ia$5;->aqO:J

    iget-wide p3, p0, Ldef/ia$5;->aqP:J

    sub-long/2addr p1, p3

    iput-wide p1, p0, Ldef/ia$5;->aqM:J

    .line 287
    iget-wide p1, p0, Ldef/ia$5;->aqM:J

    const-wide/16 p3, 0x1

    sub-long/2addr p1, p3

    iput-wide p1, p0, Ldef/ia$5;->aqN:J

    return-void
.end method


# virtual methods
.method public getAsLong()J
    .locals 10

    .line 291
    iget-object v0, p0, Ldef/ia$5;->aqI:Ldef/ia;

    invoke-static {v0}, Ldef/ia;->a(Ldef/ia;)Ljava/util/Random;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Random;->nextLong()J

    move-result-wide v0

    .line 292
    iget-wide v2, p0, Ldef/ia$5;->aqM:J

    iget-wide v4, p0, Ldef/ia$5;->aqN:J

    and-long/2addr v2, v4

    const-wide/16 v4, 0x0

    cmp-long v6, v2, v4

    if-nez v6, :cond_0

    .line 294
    iget-wide v2, p0, Ldef/ia$5;->aqN:J

    and-long/2addr v0, v2

    iget-wide v2, p0, Ldef/ia$5;->aqP:J

    add-long/2addr v0, v2

    goto :goto_2

    .line 295
    :cond_0
    iget-wide v2, p0, Ldef/ia$5;->aqM:J

    cmp-long v6, v2, v4

    if-lez v6, :cond_2

    const/4 v2, 0x1

    ushr-long/2addr v0, v2

    .line 298
    :goto_0
    iget-wide v6, p0, Ldef/ia$5;->aqN:J

    add-long/2addr v6, v0

    iget-wide v8, p0, Ldef/ia$5;->aqM:J

    rem-long/2addr v0, v8

    sub-long/2addr v6, v0

    cmp-long v3, v6, v4

    if-gez v3, :cond_1

    .line 299
    iget-object v0, p0, Ldef/ia$5;->aqI:Ldef/ia;

    invoke-static {v0}, Ldef/ia;->a(Ldef/ia;)Ljava/util/Random;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Random;->nextLong()J

    move-result-wide v0

    ushr-long/2addr v0, v2

    goto :goto_0

    .line 301
    :cond_1
    iget-wide v2, p0, Ldef/ia$5;->aqP:J

    add-long/2addr v0, v2

    goto :goto_2

    .line 304
    :cond_2
    :goto_1
    iget-wide v2, p0, Ldef/ia$5;->aqP:J

    cmp-long v4, v2, v0

    if-gez v4, :cond_4

    iget-wide v2, p0, Ldef/ia$5;->aqO:J

    cmp-long v4, v0, v2

    if-ltz v4, :cond_3

    goto :goto_3

    :cond_3
    :goto_2
    return-wide v0

    .line 305
    :cond_4
    :goto_3
    iget-object v0, p0, Ldef/ia$5;->aqI:Ldef/ia;

    invoke-static {v0}, Ldef/ia;->a(Ldef/ia;)Ljava/util/Random;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Random;->nextLong()J

    move-result-wide v0

    goto :goto_1
.end method
