.class public abstract Ldef/bpe;
.super Ldef/bpf;
.source "BasePreparedStatement.java"

# interfaces
.implements Ljava/sql/PreparedStatement;


# annotations
.annotation build Landroid/annotation/SuppressLint;
    value = {
        "SimpleDateFormat"
    }
.end annotation


# static fields
.field private static final dDy:[C

.field static final dDz:Ljava/lang/ThreadLocal;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ThreadLocal<",
            "Ljava/text/DateFormat;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field protected final dDA:I

.field protected dDB:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private dDC:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "[B>;"
        }
    .end annotation
.end field

.field private sql:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const-string v0, "0123456789ABCDEF"

    .line 57
    invoke-virtual {v0}, Ljava/lang/String;->toCharArray()[C

    move-result-object v0

    sput-object v0, Ldef/bpe;->dDy:[C

    .line 59
    new-instance v0, Ldef/bpe$1;

    invoke-direct {v0}, Ldef/bpe$1;-><init>()V

    sput-object v0, Ldef/bpe;->dDz:Ljava/lang/ThreadLocal;

    return-void
.end method

.method protected constructor <init>(Ldef/bpd;Ljava/lang/String;I)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 75
    invoke-direct {p0, p1}, Ldef/bpf;-><init>(Ldef/bpd;)V

    if-eqz p2, :cond_1

    const/4 p1, 0x1

    if-eq p3, p1, :cond_0

    .line 80
    new-instance p1, Ljava/util/ArrayList;

    const/4 v0, 0x4

    invoke-direct {p1, v0}, Ljava/util/ArrayList;-><init>(I)V

    iput-object p1, p0, Ldef/bpe;->dDB:Ljava/util/List;

    .line 82
    :cond_0
    iput-object p2, p0, Ldef/bpe;->sql:Ljava/lang/String;

    .line 83
    iput p3, p0, Ldef/bpe;->dDA:I

    return-void

    .line 77
    :cond_1
    new-instance p1, Ljava/sql/SQLException;

    const-string p2, "null sql"

    invoke-direct {p1, p2}, Ljava/sql/SQLException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private aGk()Ljava/lang/String;
    .locals 6

    .line 123
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 124
    iget-object v1, p0, Ldef/bpe;->sql:Ljava/lang/String;

    const-string v2, "\\?"

    invoke-virtual {v1, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    .line 125
    :goto_0
    array-length v3, v1

    if-ge v2, v3, :cond_2

    .line 126
    aget-object v3, v1, v2

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 127
    iget-object v3, p0, Ldef/bpe;->dDC:Ljava/util/Map;

    add-int/lit8 v4, v2, 0x1

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v3, v5}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    const-string v2, "x\'"

    .line 128
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Ldef/bpe;->dDC:Ljava/util/Map;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [B

    invoke-static {v2}, Ldef/bpe;->af([B)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    .line 129
    :cond_0
    array-length v3, v1

    add-int/lit8 v3, v3, -0x1

    if-ge v2, v3, :cond_1

    const-string v2, "?"

    .line 130
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_1
    :goto_1
    move v2, v4

    goto :goto_0

    .line 133
    :cond_2
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static af([B)Ljava/lang/String;
    .locals 6

    .line 106
    new-instance v0, Ljava/lang/StringBuilder;

    array-length v1, p0

    mul-int/lit8 v1, v1, 0x2

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 107
    array-length v1, p0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-byte v3, p0, v2

    .line 108
    sget-object v4, Ldef/bpe;->dDy:[C

    shr-int/lit8 v5, v3, 0x4

    and-int/lit8 v5, v5, 0xf

    aget-char v4, v4, v5

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 109
    sget-object v4, Ldef/bpe;->dDy:[C

    and-int/lit8 v3, v3, 0xf

    aget-char v3, v4, v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 111
    :cond_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method protected aGj()[Ljava/lang/String;
    .locals 3

    .line 95
    iget-object v0, p0, Ldef/bpe;->dDB:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    .line 96
    :goto_0
    iget-object v2, p0, Ldef/bpe;->dDB:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 97
    iget-object v2, p0, Ldef/bpe;->dDB:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 99
    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method public addBatch()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 145
    new-instance v0, Ljava/sql/SQLFeatureNotSupportedException;

    invoke-direct {v0}, Ljava/sql/SQLFeatureNotSupportedException;-><init>()V

    throw v0
.end method

.method protected abstract bindBlob(I[B)V
.end method

.method protected abstract bindDouble(ID)V
.end method

.method protected abstract bindLong(IJ)V
.end method

.method protected g(I[B)V
    .locals 1

    .line 116
    iget-object v0, p0, Ldef/bpe;->dDC:Ljava/util/Map;

    if-nez v0, :cond_0

    .line 117
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v0, p0, Ldef/bpe;->dDC:Ljava/util/Map;

    .line 119
    :cond_0
    iget-object v0, p0, Ldef/bpe;->dDC:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public getMetaData()Ljava/sql/ResultSetMetaData;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    const/4 v0, 0x0

    return-object v0
.end method

.method public getParameterMetaData()Ljava/sql/ParameterMetaData;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    const/4 v0, 0x0

    return-object v0
.end method

.method protected getSql()Ljava/lang/String;
    .locals 1

    .line 137
    iget-object v0, p0, Ldef/bpe;->dDC:Ljava/util/Map;

    if-eqz v0, :cond_0

    iget-object v0, p0, Ldef/bpe;->dDC:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 138
    invoke-direct {p0}, Ldef/bpe;->aGk()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 140
    :cond_0
    iget-object v0, p0, Ldef/bpe;->sql:Ljava/lang/String;

    return-object v0
.end method

.method protected abstract k(ILjava/lang/Object;)V
.end method

.method public setArray(ILjava/sql/Array;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 160
    new-instance p1, Ljava/sql/SQLFeatureNotSupportedException;

    invoke-direct {p1}, Ljava/sql/SQLFeatureNotSupportedException;-><init>()V

    throw p1
.end method

.method public setAsciiStream(ILjava/io/InputStream;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 492
    new-instance p1, Ljava/sql/SQLFeatureNotSupportedException;

    invoke-direct {p1}, Ljava/sql/SQLFeatureNotSupportedException;-><init>()V

    throw p1
.end method

.method public setAsciiStream(ILjava/io/InputStream;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 166
    new-instance p1, Ljava/sql/SQLFeatureNotSupportedException;

    invoke-direct {p1}, Ljava/sql/SQLFeatureNotSupportedException;-><init>()V

    throw p1
.end method

.method public setAsciiStream(ILjava/io/InputStream;J)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 476
    new-instance p1, Ljava/sql/SQLFeatureNotSupportedException;

    invoke-direct {p1}, Ljava/sql/SQLFeatureNotSupportedException;-><init>()V

    throw p1
.end method

.method public setBigDecimal(ILjava/math/BigDecimal;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 171
    invoke-virtual {p0, p1, p2}, Ldef/bpe;->k(ILjava/lang/Object;)V

    return-void
.end method

.method public setBinaryStream(ILjava/io/InputStream;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 497
    new-instance p1, Ljava/sql/SQLFeatureNotSupportedException;

    invoke-direct {p1}, Ljava/sql/SQLFeatureNotSupportedException;-><init>()V

    throw p1
.end method

.method public setBinaryStream(ILjava/io/InputStream;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 176
    new-instance p1, Ljava/sql/SQLFeatureNotSupportedException;

    invoke-direct {p1}, Ljava/sql/SQLFeatureNotSupportedException;-><init>()V

    throw p1
.end method

.method public setBinaryStream(ILjava/io/InputStream;J)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 482
    new-instance p1, Ljava/sql/SQLFeatureNotSupportedException;

    invoke-direct {p1}, Ljava/sql/SQLFeatureNotSupportedException;-><init>()V

    throw p1
.end method

.method public setBlob(ILjava/io/InputStream;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 517
    new-instance p1, Ljava/sql/SQLFeatureNotSupportedException;

    invoke-direct {p1}, Ljava/sql/SQLFeatureNotSupportedException;-><init>()V

    throw p1
.end method

.method public setBlob(ILjava/io/InputStream;J)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 460
    new-instance p1, Ljava/sql/SQLFeatureNotSupportedException;

    invoke-direct {p1}, Ljava/sql/SQLFeatureNotSupportedException;-><init>()V

    throw p1
.end method

.method public setBlob(ILjava/sql/Blob;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 181
    invoke-interface {p2}, Ljava/sql/Blob;->length()J

    move-result-wide v0

    long-to-int v0, v0

    const-wide/16 v1, 0x0

    invoke-interface {p2, v1, v2, v0}, Ljava/sql/Blob;->getBytes(JI)[B

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Ldef/bpe;->setBytes(I[B)V

    return-void
.end method

.method public setBoolean(IZ)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    if-eqz p2, :cond_0

    const-wide/16 v0, 0x1

    goto :goto_0

    :cond_0
    const-wide/16 v0, 0x0

    .line 187
    :goto_0
    invoke-virtual {p0, p1, v0, v1}, Ldef/bpe;->bindLong(IJ)V

    return-void
.end method

.method public setByte(IB)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    int-to-long v0, p2

    .line 192
    invoke-virtual {p0, p1, v0, v1}, Ldef/bpe;->bindLong(IJ)V

    return-void
.end method

.method public setBytes(I[B)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 197
    invoke-virtual {p0, p1, p2}, Ldef/bpe;->bindBlob(I[B)V

    return-void
.end method

.method public setCharacterStream(ILjava/io/Reader;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 502
    new-instance p1, Ljava/sql/SQLFeatureNotSupportedException;

    invoke-direct {p1}, Ljava/sql/SQLFeatureNotSupportedException;-><init>()V

    throw p1
.end method

.method public setCharacterStream(ILjava/io/Reader;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 202
    new-instance p1, Ljava/sql/SQLFeatureNotSupportedException;

    invoke-direct {p1}, Ljava/sql/SQLFeatureNotSupportedException;-><init>()V

    throw p1
.end method

.method public setCharacterStream(ILjava/io/Reader;J)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 487
    new-instance p1, Ljava/sql/SQLFeatureNotSupportedException;

    invoke-direct {p1}, Ljava/sql/SQLFeatureNotSupportedException;-><init>()V

    throw p1
.end method

.method public setClob(ILjava/io/Reader;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 512
    new-instance p1, Ljava/sql/SQLFeatureNotSupportedException;

    invoke-direct {p1}, Ljava/sql/SQLFeatureNotSupportedException;-><init>()V

    throw p1
.end method

.method public setClob(ILjava/io/Reader;J)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 455
    new-instance p1, Ljava/sql/SQLFeatureNotSupportedException;

    invoke-direct {p1}, Ljava/sql/SQLFeatureNotSupportedException;-><init>()V

    throw p1
.end method

.method public setClob(ILjava/sql/Clob;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 207
    new-instance p1, Ljava/sql/SQLFeatureNotSupportedException;

    invoke-direct {p1}, Ljava/sql/SQLFeatureNotSupportedException;-><init>()V

    throw p1
.end method

.method public setDate(ILjava/sql/Date;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 212
    invoke-virtual {p0, p1, p2, v0}, Ldef/bpe;->setDate(ILjava/sql/Date;Ljava/util/Calendar;)V

    return-void
.end method

.method public setDate(ILjava/sql/Date;Ljava/util/Calendar;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    if-nez p2, :cond_0

    const/4 p2, 0x0

    goto :goto_0

    .line 217
    :cond_0
    sget-object p3, Ldef/bpe;->dDz:Ljava/lang/ThreadLocal;

    invoke-virtual {p3}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/text/DateFormat;

    invoke-virtual {p3, p2}, Ljava/text/DateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object p2

    :goto_0
    invoke-virtual {p0, p1, p2}, Ldef/bpe;->k(ILjava/lang/Object;)V

    return-void
.end method

.method public setDouble(ID)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 222
    invoke-virtual {p0, p1, p2, p3}, Ldef/bpe;->bindDouble(ID)V

    return-void
.end method

.method public setFloat(IF)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    float-to-double v0, p2

    .line 227
    invoke-virtual {p0, p1, v0, v1}, Ldef/bpe;->bindDouble(ID)V

    return-void
.end method

.method public setInt(II)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    int-to-long v0, p2

    .line 232
    invoke-virtual {p0, p1, v0, v1}, Ldef/bpe;->bindLong(IJ)V

    return-void
.end method

.method public setLong(IJ)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 237
    invoke-virtual {p0, p1, p2, p3}, Ldef/bpe;->bindLong(IJ)V

    return-void
.end method

.method public setNCharacterStream(ILjava/io/Reader;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 507
    new-instance p1, Ljava/sql/SQLFeatureNotSupportedException;

    invoke-direct {p1}, Ljava/sql/SQLFeatureNotSupportedException;-><init>()V

    throw p1
.end method

.method public setNCharacterStream(ILjava/io/Reader;J)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 445
    new-instance p1, Ljava/sql/SQLFeatureNotSupportedException;

    invoke-direct {p1}, Ljava/sql/SQLFeatureNotSupportedException;-><init>()V

    throw p1
.end method

.method public setNClob(ILjava/io/Reader;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 522
    new-instance p1, Ljava/sql/SQLFeatureNotSupportedException;

    invoke-direct {p1}, Ljava/sql/SQLFeatureNotSupportedException;-><init>()V

    throw p1
.end method

.method public setNClob(ILjava/io/Reader;J)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 465
    new-instance p1, Ljava/sql/SQLFeatureNotSupportedException;

    invoke-direct {p1}, Ljava/sql/SQLFeatureNotSupportedException;-><init>()V

    throw p1
.end method

.method public setNClob(ILjava/sql/NClob;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 450
    new-instance p1, Ljava/sql/SQLFeatureNotSupportedException;

    invoke-direct {p1}, Ljava/sql/SQLFeatureNotSupportedException;-><init>()V

    throw p1
.end method

.method public setNString(ILjava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 440
    invoke-virtual {p0, p1, p2}, Ldef/bpe;->k(ILjava/lang/Object;)V

    return-void
.end method

.method public setNull(II)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    const/4 p2, 0x0

    .line 242
    invoke-virtual {p0, p1, p2}, Ldef/bpe;->k(ILjava/lang/Object;)V

    return-void
.end method

.method public setNull(IILjava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    const/4 p2, 0x0

    .line 247
    invoke-virtual {p0, p1, p2}, Ldef/bpe;->k(ILjava/lang/Object;)V

    return-void
.end method

.method public setObject(ILjava/lang/Object;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    if-nez p2, :cond_0

    const/4 p2, 0x0

    .line 253
    invoke-virtual {p0, p1, p2}, Ldef/bpe;->setNull(II)V

    goto/16 :goto_1

    .line 255
    :cond_0
    instance-of v0, p2, Ljava/lang/String;

    if-eqz v0, :cond_1

    .line 256
    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Ldef/bpe;->setString(ILjava/lang/String;)V

    goto/16 :goto_1

    .line 257
    :cond_1
    instance-of v0, p2, Ljava/lang/Byte;

    if-eqz v0, :cond_2

    .line 258
    check-cast p2, Ljava/lang/Byte;

    invoke-virtual {p2}, Ljava/lang/Byte;->byteValue()B

    move-result p2

    invoke-virtual {p0, p1, p2}, Ldef/bpe;->setByte(IB)V

    goto/16 :goto_1

    .line 259
    :cond_2
    instance-of v0, p2, Ljava/lang/Short;

    if-eqz v0, :cond_3

    .line 260
    check-cast p2, Ljava/lang/Short;

    invoke-virtual {p2}, Ljava/lang/Short;->shortValue()S

    move-result p2

    invoke-virtual {p0, p1, p2}, Ldef/bpe;->setShort(IS)V

    goto/16 :goto_1

    .line 261
    :cond_3
    instance-of v0, p2, Ljava/lang/Integer;

    if-eqz v0, :cond_4

    .line 262
    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    invoke-virtual {p0, p1, p2}, Ldef/bpe;->setInt(II)V

    goto/16 :goto_1

    .line 263
    :cond_4
    instance-of v0, p2, Ljava/lang/Long;

    if-eqz v0, :cond_5

    .line 264
    check-cast p2, Ljava/lang/Long;

    invoke-virtual {p2}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    invoke-virtual {p0, p1, v0, v1}, Ldef/bpe;->setLong(IJ)V

    goto :goto_1

    .line 265
    :cond_5
    instance-of v0, p2, Ljava/lang/Double;

    if-eqz v0, :cond_6

    .line 266
    check-cast p2, Ljava/lang/Double;

    invoke-virtual {p2}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v0

    invoke-virtual {p0, p1, v0, v1}, Ldef/bpe;->setDouble(ID)V

    goto :goto_1

    .line 267
    :cond_6
    instance-of v0, p2, Ljava/lang/Float;

    if-eqz v0, :cond_7

    .line 268
    check-cast p2, Ljava/lang/Float;

    invoke-virtual {p2}, Ljava/lang/Float;->floatValue()F

    move-result p2

    invoke-virtual {p0, p1, p2}, Ldef/bpe;->setFloat(IF)V

    goto :goto_1

    .line 269
    :cond_7
    instance-of v0, p2, Ljava/lang/Boolean;

    if-eqz v0, :cond_9

    .line 270
    check-cast p2, Ljava/lang/Boolean;

    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p2

    if-eqz p2, :cond_8

    const-wide/16 v0, 0x1

    goto :goto_0

    :cond_8
    const-wide/16 v0, 0x0

    :goto_0
    invoke-virtual {p0, p1, v0, v1}, Ldef/bpe;->setLong(IJ)V

    goto :goto_1

    .line 271
    :cond_9
    instance-of v0, p2, [B

    if-eqz v0, :cond_a

    .line 272
    check-cast p2, [B

    invoke-virtual {p0, p1, p2}, Ldef/bpe;->setBytes(I[B)V

    goto :goto_1

    .line 273
    :cond_a
    instance-of v0, p2, Ljava/sql/Date;

    if-eqz v0, :cond_b

    .line 274
    check-cast p2, Ljava/sql/Date;

    invoke-virtual {p0, p1, p2}, Ldef/bpe;->setDate(ILjava/sql/Date;)V

    goto :goto_1

    .line 275
    :cond_b
    instance-of v0, p2, Ljava/util/Date;

    if-eqz v0, :cond_c

    .line 276
    check-cast p2, Ljava/util/Date;

    .line 277
    new-instance v0, Ljava/sql/Date;

    invoke-virtual {p2}, Ljava/util/Date;->getTime()J

    move-result-wide v1

    invoke-direct {v0, v1, v2}, Ljava/sql/Date;-><init>(J)V

    invoke-virtual {p0, p1, v0}, Ldef/bpe;->setDate(ILjava/sql/Date;)V

    goto :goto_1

    .line 278
    :cond_c
    instance-of v0, p2, Ljava/math/BigDecimal;

    if-eqz v0, :cond_d

    .line 279
    check-cast p2, Ljava/math/BigDecimal;

    invoke-virtual {p0, p1, p2}, Ldef/bpe;->setBigDecimal(ILjava/math/BigDecimal;)V

    :goto_1
    return-void

    .line 281
    :cond_d
    new-instance p1, Ljava/sql/SQLException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "unhandled type "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Class;->getCanonicalName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/sql/SQLException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public setObject(ILjava/lang/Object;I)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    if-eqz p2, :cond_c

    if-nez p3, :cond_0

    goto/16 :goto_2

    :cond_0
    const/16 v0, -0x9

    if-eq p3, v0, :cond_9

    const/16 v0, 0xc

    if-eq p3, v0, :cond_9

    const/16 v0, 0x10

    if-eq p3, v0, :cond_8

    const/16 v0, 0x5b

    if-eq p3, v0, :cond_6

    const/16 v0, 0x5d

    if-eq p3, v0, :cond_5

    const/16 v0, 0x7d4

    if-eq p3, v0, :cond_4

    packed-switch p3, :pswitch_data_0

    packed-switch p3, :pswitch_data_1

    packed-switch p3, :pswitch_data_2

    .line 360
    new-instance p1, Ljava/sql/SQLException;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "unhandled type "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/sql/SQLException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 312
    :pswitch_0
    instance-of p3, p2, Ljava/lang/Double;

    if-eqz p3, :cond_1

    .line 313
    check-cast p2, Ljava/lang/Double;

    invoke-virtual {p2}, Ljava/lang/Double;->doubleValue()D

    move-result-wide p2

    invoke-virtual {p0, p1, p2, p3}, Ldef/bpe;->setDouble(ID)V

    goto/16 :goto_1

    .line 314
    :cond_1
    instance-of p3, p2, Ljava/lang/Float;

    if-eqz p3, :cond_b

    .line 315
    check-cast p2, Ljava/lang/Float;

    invoke-virtual {p2}, Ljava/lang/Float;->floatValue()F

    move-result p2

    invoke-virtual {p0, p1, p2}, Ldef/bpe;->setFloat(IF)V

    goto/16 :goto_1

    .line 296
    :pswitch_1
    instance-of p3, p2, Ljava/lang/Integer;

    if-eqz p3, :cond_2

    .line 297
    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->longValue()J

    move-result-wide p2

    invoke-virtual {p0, p1, p2, p3}, Ldef/bpe;->bindLong(IJ)V

    goto/16 :goto_1

    .line 298
    :cond_2
    instance-of p3, p2, Ljava/lang/Long;

    if-eqz p3, :cond_3

    .line 299
    check-cast p2, Ljava/lang/Long;

    invoke-virtual {p2}, Ljava/lang/Long;->longValue()J

    move-result-wide p2

    invoke-virtual {p0, p1, p2, p3}, Ldef/bpe;->bindLong(IJ)V

    goto/16 :goto_1

    .line 300
    :cond_3
    instance-of p3, p2, Ljava/lang/Short;

    if-eqz p3, :cond_b

    .line 301
    check-cast p2, Ljava/lang/Short;

    invoke-virtual {p2}, Ljava/lang/Short;->longValue()J

    move-result-wide p2

    invoke-virtual {p0, p1, p2, p3}, Ldef/bpe;->bindLong(IJ)V

    goto/16 :goto_1

    .line 319
    :pswitch_2
    instance-of p3, p2, Ljava/math/BigDecimal;

    if-eqz p3, :cond_b

    .line 320
    check-cast p2, Ljava/math/BigDecimal;

    invoke-virtual {p0, p1, p2}, Ldef/bpe;->setBigDecimal(ILjava/math/BigDecimal;)V

    goto :goto_1

    .line 354
    :pswitch_3
    instance-of p3, p2, Ljava/math/BigInteger;

    if-eqz p3, :cond_b

    .line 355
    check-cast p2, Ljava/math/BigInteger;

    .line 356
    invoke-virtual {p2}, Ljava/math/BigInteger;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Ldef/bpe;->k(ILjava/lang/Object;)V

    goto :goto_1

    .line 305
    :pswitch_4
    instance-of p3, p2, Ljava/lang/Byte;

    if-eqz p3, :cond_b

    .line 306
    check-cast p2, Ljava/lang/Byte;

    invoke-virtual {p2}, Ljava/lang/Byte;->longValue()J

    move-result-wide p2

    invoke-virtual {p0, p1, p2, p3}, Ldef/bpe;->bindLong(IJ)V

    goto :goto_1

    .line 326
    :cond_4
    :pswitch_5
    check-cast p2, [B

    invoke-virtual {p0, p1, p2}, Ldef/bpe;->setBytes(I[B)V

    goto :goto_1

    .line 348
    :cond_5
    instance-of p3, p2, Ljava/sql/Timestamp;

    if-eqz p3, :cond_b

    .line 349
    check-cast p2, Ljava/sql/Timestamp;

    .line 350
    invoke-virtual {p2}, Ljava/sql/Timestamp;->getTime()J

    move-result-wide p2

    invoke-virtual {p0, p1, p2, p3}, Ldef/bpe;->setLong(IJ)V

    goto :goto_1

    .line 339
    :cond_6
    instance-of p3, p2, Ljava/sql/Date;

    if-eqz p3, :cond_7

    .line 340
    check-cast p2, Ljava/sql/Date;

    .line 341
    invoke-virtual {p2}, Ljava/sql/Date;->getTime()J

    move-result-wide p2

    invoke-virtual {p0, p1, p2, p3}, Ldef/bpe;->setLong(IJ)V

    goto :goto_1

    .line 342
    :cond_7
    instance-of p3, p2, Ljava/util/Date;

    if-eqz p3, :cond_b

    .line 343
    check-cast p2, Ljava/util/Date;

    .line 344
    invoke-virtual {p2}, Ljava/util/Date;->getTime()J

    move-result-wide p2

    invoke-virtual {p0, p1, p2, p3}, Ldef/bpe;->setLong(IJ)V

    goto :goto_1

    .line 329
    :cond_8
    check-cast p2, Ljava/lang/Boolean;

    .line 330
    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p2

    invoke-virtual {p0, p1, p2}, Ldef/bpe;->setBoolean(IZ)V

    goto :goto_1

    .line 334
    :cond_9
    instance-of p3, p2, Ljava/lang/String;

    if-eqz p3, :cond_a

    check-cast p2, Ljava/lang/String;

    goto :goto_0

    .line 335
    :cond_a
    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    .line 336
    :goto_0
    invoke-virtual {p0, p1, p2}, Ldef/bpe;->setString(ILjava/lang/String;)V

    :cond_b
    :goto_1
    return-void

    :cond_c
    :goto_2
    const/4 p2, 0x0

    .line 290
    invoke-virtual {p0, p1, p2}, Ldef/bpe;->setNull(II)V

    return-void

    nop

    :pswitch_data_0
    .packed-switch -0x6
        :pswitch_4
        :pswitch_3
    .end packed-switch

    :pswitch_data_1
    .packed-switch -0x3
        :pswitch_5
        :pswitch_5
    .end packed-switch

    :pswitch_data_2
    .packed-switch 0x3
        :pswitch_2
        :pswitch_1
        :pswitch_1
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method

.method public setObject(ILjava/lang/Object;II)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 367
    new-instance p1, Ljava/sql/SQLFeatureNotSupportedException;

    invoke-direct {p1}, Ljava/sql/SQLFeatureNotSupportedException;-><init>()V

    throw p1
.end method

.method public setRef(ILjava/sql/Ref;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 372
    new-instance p1, Ljava/sql/SQLFeatureNotSupportedException;

    invoke-direct {p1}, Ljava/sql/SQLFeatureNotSupportedException;-><init>()V

    throw p1
.end method

.method public setRowId(ILjava/sql/RowId;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 435
    new-instance p1, Ljava/sql/SQLFeatureNotSupportedException;

    invoke-direct {p1}, Ljava/sql/SQLFeatureNotSupportedException;-><init>()V

    throw p1
.end method

.method public setSQLXML(ILjava/sql/SQLXML;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 470
    new-instance p1, Ljava/sql/SQLFeatureNotSupportedException;

    invoke-direct {p1}, Ljava/sql/SQLFeatureNotSupportedException;-><init>()V

    throw p1
.end method

.method public setShort(IS)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    int-to-long v0, p2

    .line 377
    invoke-virtual {p0, p1, v0, v1}, Ldef/bpe;->bindLong(IJ)V

    return-void
.end method

.method public setString(ILjava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 382
    invoke-virtual {p0, p1, p2}, Ldef/bpe;->k(ILjava/lang/Object;)V

    return-void
.end method

.method public setTime(ILjava/sql/Time;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    if-nez p2, :cond_0

    const/4 p2, 0x0

    .line 388
    invoke-virtual {p0, p1, p2}, Ldef/bpe;->k(ILjava/lang/Object;)V

    goto :goto_0

    .line 390
    :cond_0
    invoke-virtual {p2}, Ljava/sql/Time;->getTime()J

    move-result-wide v0

    invoke-virtual {p0, p1, v0, v1}, Ldef/bpe;->bindLong(IJ)V

    :goto_0
    return-void
.end method

.method public setTime(ILjava/sql/Time;Ljava/util/Calendar;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    if-nez p2, :cond_0

    const/4 p2, 0x0

    .line 397
    invoke-virtual {p0, p1, p2}, Ldef/bpe;->k(ILjava/lang/Object;)V

    goto :goto_0

    .line 399
    :cond_0
    invoke-virtual {p2}, Ljava/sql/Time;->getTime()J

    move-result-wide p2

    invoke-virtual {p0, p1, p2, p3}, Ldef/bpe;->bindLong(IJ)V

    :goto_0
    return-void
.end method

.method public setTimestamp(ILjava/sql/Timestamp;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    if-nez p2, :cond_0

    const/4 p2, 0x0

    .line 406
    invoke-virtual {p0, p1, p2}, Ldef/bpe;->k(ILjava/lang/Object;)V

    goto :goto_0

    .line 408
    :cond_0
    invoke-virtual {p2}, Ljava/sql/Timestamp;->getTime()J

    move-result-wide v0

    invoke-virtual {p0, p1, v0, v1}, Ldef/bpe;->bindLong(IJ)V

    :goto_0
    return-void
.end method

.method public setTimestamp(ILjava/sql/Timestamp;Ljava/util/Calendar;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    if-nez p2, :cond_0

    const/4 p2, 0x0

    .line 416
    invoke-virtual {p0, p1, p2}, Ldef/bpe;->k(ILjava/lang/Object;)V

    goto :goto_0

    .line 418
    :cond_0
    invoke-virtual {p2}, Ljava/sql/Timestamp;->getTime()J

    move-result-wide p2

    invoke-virtual {p0, p1, p2, p3}, Ldef/bpe;->bindLong(IJ)V

    :goto_0
    return-void
.end method

.method public setURL(ILjava/net/URL;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 430
    invoke-virtual {p0, p1, p2}, Ldef/bpe;->k(ILjava/lang/Object;)V

    return-void
.end method

.method public setUnicodeStream(ILjava/io/InputStream;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 425
    new-instance p1, Ljava/sql/SQLFeatureNotSupportedException;

    invoke-direct {p1}, Ljava/sql/SQLFeatureNotSupportedException;-><init>()V

    throw p1
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .line 527
    iget-object v0, p0, Ldef/bpe;->sql:Ljava/lang/String;

    return-object v0
.end method
