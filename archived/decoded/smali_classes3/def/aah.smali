.class public abstract Ldef/aah;
.super Ljava/lang/Object;
.source "MessageNano.java"


# instance fields
.field protected volatile aZR:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 42
    iput v0, p0, Ldef/aah;->aZR:I

    return-void
.end method

.method public static final a(Ldef/aah;[B)Ldef/aah;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ldef/aah;",
            ">(TT;[B)TT;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ldef/aaf;
        }
    .end annotation

    .line 131
    array-length v0, p1

    const/4 v1, 0x0

    invoke-static {p0, p1, v1, v0}, Ldef/aah;->b(Ldef/aah;[BII)Ldef/aah;

    move-result-object p0

    return-object p0
.end method

.method public static final a(Ldef/aah;[BII)V
    .locals 0

    .line 116
    :try_start_0
    invoke-static {p1, p2, p3}, Ldef/zz;->f([BII)Ldef/zz;

    move-result-object p1

    .line 117
    invoke-virtual {p0, p1}, Ldef/aah;->a(Ldef/zz;)V

    .line 118
    invoke-virtual {p1}, Ldef/zz;->Jp()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    .line 120
    new-instance p1, Ljava/lang/RuntimeException;

    const-string p2, "Serializing to a byte array threw an IOException (should never happen)."

    invoke-direct {p1, p2, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p1
.end method

.method public static final a(Ldef/aah;Ldef/aah;)Z
    .locals 4

    if-ne p0, p1, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 v0, 0x0

    if-eqz p0, :cond_4

    if-nez p1, :cond_1

    goto :goto_0

    .line 165
    :cond_1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    if-eq v1, v2, :cond_2

    return v0

    .line 168
    :cond_2
    invoke-virtual {p0}, Ldef/aah;->Jx()I

    move-result v1

    .line 169
    invoke-virtual {p1}, Ldef/aah;->Jx()I

    move-result v2

    if-eq v2, v1, :cond_3

    return v0

    .line 172
    :cond_3
    new-array v2, v1, [B

    .line 173
    new-array v3, v1, [B

    .line 174
    invoke-static {p0, v2, v0, v1}, Ldef/aah;->a(Ldef/aah;[BII)V

    .line 175
    invoke-static {p1, v3, v0, v1}, Ldef/aah;->a(Ldef/aah;[BII)V

    .line 176
    invoke-static {v2, v3}, Ljava/util/Arrays;->equals([B[B)Z

    move-result p0

    return p0

    :cond_4
    :goto_0
    return v0
.end method

.method public static final b(Ldef/aah;[BII)Ldef/aah;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ldef/aah;",
            ">(TT;[BII)TT;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ldef/aaf;
        }
    .end annotation

    .line 142
    :try_start_0
    invoke-static {p1, p2, p3}, Ldef/zy;->e([BII)Ldef/zy;

    move-result-object p1

    .line 143
    invoke-virtual {p0, p1}, Ldef/aah;->c(Ldef/zy;)Ldef/aah;

    const/4 p2, 0x0

    .line 144
    invoke-virtual {p1, p2}, Ldef/zy;->eM(I)V
    :try_end_0
    .catch Ldef/aaf; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    .line 149
    :catch_0
    new-instance p0, Ljava/lang/RuntimeException;

    const-string p1, "Reading from a byte array threw an IOException (should never happen)."

    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0

    :catch_1
    move-exception p0

    .line 147
    throw p0
.end method

.method public static final f(Ldef/aah;)[B
    .locals 3

    .line 100
    invoke-virtual {p0}, Ldef/aah;->Jx()I

    move-result v0

    new-array v0, v0, [B

    .line 101
    array-length v1, v0

    const/4 v2, 0x0

    invoke-static {p0, v0, v2, v1}, Ldef/aah;->a(Ldef/aah;[BII)V

    return-object v0
.end method


# virtual methods
.method public Jr()Ldef/aah;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/CloneNotSupportedException;
        }
    .end annotation

    .line 196
    invoke-super {p0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldef/aah;

    return-object v0
.end method

.method public Jw()I
    .locals 1

    .line 52
    iget v0, p0, Ldef/aah;->aZR:I

    if-gez v0, :cond_0

    .line 54
    invoke-virtual {p0}, Ldef/aah;->Jx()I

    .line 56
    :cond_0
    iget v0, p0, Ldef/aah;->aZR:I

    return v0
.end method

.method public Jx()I
    .locals 1

    .line 65
    invoke-virtual {p0}, Ldef/aah;->rK()I

    move-result v0

    .line 66
    iput v0, p0, Ldef/aah;->aZR:I

    return v0
.end method

.method public a(Ldef/zz;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    return-void
.end method

.method public abstract c(Ldef/zy;)Ldef/aah;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public synthetic clone()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/CloneNotSupportedException;
        }
    .end annotation

    .line 41
    invoke-virtual {p0}, Ldef/aah;->Jr()Ldef/aah;

    move-result-object v0

    return-object v0
.end method

.method protected rK()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .line 188
    invoke-static {p0}, Ldef/aai;->g(Ldef/aah;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
