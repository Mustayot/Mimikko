.class public Ldef/bhr;
.super Ljava/lang/Object;
.source "TimeRecorder.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldef/bhr$a;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "TimeRecorder"

.field private static aci:Z = false

.field private static cQW:J = 0x0L

.field public static final cTJ:Ljava/lang/String; = "TimeRecorder"

.field private static cTK:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private static cTL:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/String;",
            "Ldef/bhr$a;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const-string v0, "TimeRecorder"

    .line 31
    invoke-static {v0}, Ldef/bgl;->aB(Ljava/lang/String;)Z

    move-result v0

    sput-boolean v0, Ldef/bhr;->aci:Z

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static G(Ljava/lang/String;)V
    .locals 1
    .param p0    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    const-string v0, "TimeRecorder"

    .line 47
    invoke-static {v0, p0}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static ae(Ljava/lang/String;Ljava/lang/String;)V
    .locals 6
    .param p0    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 117
    sget-boolean v0, Ldef/bhr;->aci:Z

    if-nez v0, :cond_0

    return-void

    .line 120
    :cond_0
    invoke-static {}, Ldef/bhr;->auk()V

    .line 121
    sget-object v0, Ldef/bhr;->cTL:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0, p0}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldef/bhr$a;

    if-eqz v0, :cond_3

    .line 122
    iget v1, v0, Ldef/bhr$a;->count:I

    if-gtz v1, :cond_1

    goto :goto_0

    .line 125
    :cond_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-nez p1, :cond_2

    const-string p1, ""

    :cond_2
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " time spent="

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v2, v0, Ldef/bhr$a;->cTM:J

    .line 126
    invoke-static {v2, v3}, Ldef/bhr;->cF(J)J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p1, ", count="

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p1, v0, Ldef/bhr$a;->count:I

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ", per time spent="

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v2, v0, Ldef/bhr$a;->cTM:J

    iget p1, v0, Ldef/bhr$a;->count:I

    int-to-long v4, p1

    div-long/2addr v2, v4

    .line 128
    invoke-static {v2, v3}, Ldef/bhr;->cF(J)J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p1, "ms"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 125
    invoke-static {p1}, Ldef/bhr;->G(Ljava/lang/String;)V

    .line 129
    sget-object p1, Ldef/bhr;->cTL:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p1, p0}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    :cond_3
    :goto_0
    return-void
.end method

.method public static af(Ljava/lang/String;Ljava/lang/String;)V
    .locals 6
    .param p0    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 187
    sget-boolean v0, Ldef/bhr;->aci:Z

    if-eqz v0, :cond_2

    .line 188
    invoke-static {}, Ldef/bhr;->auj()V

    .line 189
    sget-object v0, Ldef/bhr;->cTK:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0, p0}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Long;

    if-nez v0, :cond_0

    return-void

    .line 193
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-nez p1, :cond_1

    const-string p1, ""

    :cond_1
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " time spent="

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 194
    invoke-static {}, Ldef/bhr;->currentTimeMillis()J

    move-result-wide v2

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v4

    sub-long/2addr v2, v4

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p1, "ms"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 193
    invoke-static {p1}, Ldef/bhr;->G(Ljava/lang/String;)V

    .line 195
    sget-object p1, Ldef/bhr;->cTK:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p1, p0}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_2
    return-void
.end method

.method public static aui()J
    .locals 4

    .line 148
    sget-boolean v0, Ldef/bhr;->aci:Z

    if-eqz v0, :cond_0

    .line 149
    invoke-static {}, Ldef/bhr;->currentTimeMillis()J

    move-result-wide v0

    sget-wide v2, Ldef/bhr;->cQW:J

    sub-long/2addr v0, v2

    return-wide v0

    :cond_0
    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method private static auj()V
    .locals 1

    .line 209
    sget-boolean v0, Ldef/bhr;->aci:Z

    if-eqz v0, :cond_0

    .line 210
    sget-object v0, Ldef/bhr;->cTK:Ljava/util/concurrent/ConcurrentHashMap;

    if-nez v0, :cond_0

    .line 211
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Ldef/bhr;->cTK:Ljava/util/concurrent/ConcurrentHashMap;

    :cond_0
    return-void
.end method

.method private static auk()V
    .locals 1

    .line 217
    sget-boolean v0, Ldef/bhr;->aci:Z

    if-eqz v0, :cond_0

    .line 218
    sget-object v0, Ldef/bhr;->cTL:Ljava/util/concurrent/ConcurrentHashMap;

    if-nez v0, :cond_0

    .line 219
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Ldef/bhr;->cTL:Ljava/util/concurrent/ConcurrentHashMap;

    :cond_0
    return-void
.end method

.method public static begin()V
    .locals 2

    .line 142
    sget-boolean v0, Ldef/bhr;->aci:Z

    if-eqz v0, :cond_0

    .line 143
    invoke-static {}, Ldef/bhr;->currentTimeMillis()J

    move-result-wide v0

    sput-wide v0, Ldef/bhr;->cQW:J

    :cond_0
    return-void
.end method

.method public static cF(J)J
    .locals 2

    const-wide/32 v0, 0xf4240

    .line 133
    div-long/2addr p0, v0

    return-wide p0
.end method

.method private static currentTimeMillis()J
    .locals 2

    .line 205
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    return-wide v0
.end method

.method public static end(Ljava/lang/String;)V
    .locals 1
    .param p0    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    const/4 v0, 0x0

    .line 176
    invoke-static {p0, v0}, Ldef/bhr;->af(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static iu(Ljava/lang/String;)V
    .locals 3
    .param p0    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 60
    sget-boolean v0, Ldef/bhr;->aci:Z

    if-nez v0, :cond_0

    return-void

    .line 63
    :cond_0
    invoke-static {}, Ldef/bhr;->auk()V

    .line 64
    sget-object v0, Ldef/bhr;->cTL:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0, p0}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldef/bhr$a;

    if-nez v0, :cond_1

    .line 66
    new-instance v0, Ldef/bhr$a;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ldef/bhr$a;-><init>(Ldef/bhr$1;)V

    .line 67
    sget-object v1, Ldef/bhr;->cTL:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v1, p0, v0}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-wide/16 v1, 0x0

    .line 68
    iput-wide v1, v0, Ldef/bhr$a;->cTM:J

    const/4 p0, 0x0

    .line 69
    iput p0, v0, Ldef/bhr$a;->count:I

    .line 71
    :cond_1
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v1

    iput-wide v1, v0, Ldef/bhr$a;->nanoTime:J

    return-void
.end method

.method public static iv(Ljava/lang/String;)V
    .locals 8
    .param p0    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 84
    sget-boolean v0, Ldef/bhr;->aci:Z

    if-nez v0, :cond_0

    return-void

    .line 87
    :cond_0
    invoke-static {}, Ldef/bhr;->auk()V

    .line 88
    sget-object v0, Ldef/bhr;->cTL:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0, p0}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ldef/bhr$a;

    if-eqz p0, :cond_2

    .line 89
    iget-wide v0, p0, Ldef/bhr$a;->nanoTime:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-nez v4, :cond_1

    goto :goto_0

    .line 92
    :cond_1
    iget-wide v0, p0, Ldef/bhr$a;->cTM:J

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v4

    iget-wide v6, p0, Ldef/bhr$a;->nanoTime:J

    sub-long/2addr v4, v6

    add-long/2addr v0, v4

    iput-wide v0, p0, Ldef/bhr$a;->cTM:J

    .line 93
    iput-wide v2, p0, Ldef/bhr$a;->nanoTime:J

    .line 94
    iget v0, p0, Ldef/bhr$a;->count:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Ldef/bhr$a;->count:I

    return-void

    :cond_2
    :goto_0
    return-void
.end method

.method public static iw(Ljava/lang/String;)V
    .locals 1
    .param p0    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    const/4 v0, 0x0

    .line 103
    invoke-static {p0, v0}, Ldef/bhr;->ae(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static ix(Ljava/lang/String;)V
    .locals 3
    .param p0    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 163
    sget-boolean v0, Ldef/bhr;->aci:Z

    if-eqz v0, :cond_0

    .line 164
    invoke-static {}, Ldef/bhr;->auj()V

    .line 165
    sget-object v0, Ldef/bhr;->cTK:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {}, Ldef/bhr;->currentTimeMillis()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v0, p0, v1}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    return-void
.end method

.method public static setDebug(Z)V
    .locals 0

    .line 39
    sput-boolean p0, Ldef/bhr;->aci:Z

    return-void
.end method
