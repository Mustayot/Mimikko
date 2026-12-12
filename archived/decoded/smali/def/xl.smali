.class public Ldef/xl;
.super Ljava/lang/Object;
.source "HttpUrlSource.java"

# interfaces
.implements Ldef/xu;


# static fields
.field private static final aQc:Ldef/ckk;

.field private static final aQr:I = 0x5


# instance fields
.field private final aPR:Ldef/yk;

.field private final aPS:Ldef/yh;

.field private aQs:Ldef/xv;

.field private aQt:Ljava/net/HttpURLConnection;

.field private inputStream:Ljava/io/InputStream;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const-string v0, "HttpUrlSource"

    .line 36
    invoke-static {v0}, Ldef/ckl;->pG(Ljava/lang/String;)Ldef/ckk;

    move-result-object v0

    sput-object v0, Ldef/xl;->aQc:Ldef/ckk;

    return-void
.end method

.method public constructor <init>(Ldef/xl;)V
    .locals 1

    .line 61
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 62
    iget-object v0, p1, Ldef/xl;->aQs:Ldef/xv;

    iput-object v0, p0, Ldef/xl;->aQs:Ldef/xv;

    .line 63
    iget-object v0, p1, Ldef/xl;->aPR:Ldef/yk;

    iput-object v0, p0, Ldef/xl;->aPR:Ldef/yk;

    .line 64
    iget-object p1, p1, Ldef/xl;->aPS:Ldef/yh;

    iput-object p1, p0, Ldef/xl;->aPS:Ldef/yh;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 1

    .line 46
    invoke-static {}, Ldef/yl;->GB()Ldef/yk;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Ldef/xl;-><init>(Ljava/lang/String;Ldef/yk;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ldef/yk;)V
    .locals 1

    .line 50
    new-instance v0, Ldef/yg;

    invoke-direct {v0}, Ldef/yg;-><init>()V

    invoke-direct {p0, p1, p2, v0}, Ldef/xl;-><init>(Ljava/lang/String;Ldef/yk;Ldef/yh;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ldef/yk;Ldef/yh;)V
    .locals 2

    .line 53
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 54
    invoke-static {p2}, Ldef/xp;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldef/yk;

    iput-object v0, p0, Ldef/xl;->aPR:Ldef/yk;

    .line 55
    invoke-static {p3}, Ldef/xp;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ldef/yh;

    iput-object p3, p0, Ldef/xl;->aPS:Ldef/yh;

    .line 56
    invoke-interface {p2, p1}, Ldef/yk;->bW(Ljava/lang/String;)Ldef/xv;

    move-result-object p2

    if-eqz p2, :cond_0

    goto :goto_0

    .line 57
    :cond_0
    new-instance p2, Ldef/xv;

    const-wide/32 v0, -0x80000000

    .line 58
    invoke-static {p1}, Ldef/xs;->bR(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    invoke-direct {p2, p1, v0, v1, p3}, Ldef/xv;-><init>(Ljava/lang/String;JLjava/lang/String;)V

    :goto_0
    iput-object p2, p0, Ldef/xl;->aQs:Ldef/xv;

    return-void
.end method

.method private Gp()V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ldef/xr;
        }
    .end annotation

    .line 134
    sget-object v0, Ldef/xl;->aQc:Ldef/ckk;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Read content info from "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Ldef/xl;->aQs:Ldef/xv;

    iget-object v2, v2, Ldef/xv;->url:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ldef/ckk;->debug(Ljava/lang/String;)V

    const-wide/16 v0, 0x0

    const/16 v2, 0x2710

    const/4 v3, 0x0

    .line 138
    :try_start_0
    invoke-direct {p0, v0, v1, v2}, Ldef/xl;->g(JI)Ljava/net/HttpURLConnection;

    move-result-object v0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_2
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 139
    :try_start_1
    invoke-direct {p0, v0}, Ldef/xl;->d(Ljava/net/HttpURLConnection;)J

    move-result-wide v1

    .line 140
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getContentType()Ljava/lang/String;

    move-result-object v4

    .line 141
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v5
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 142
    :try_start_2
    new-instance v3, Ldef/xv;

    iget-object v6, p0, Ldef/xl;->aQs:Ldef/xv;

    iget-object v6, v6, Ldef/xv;->url:Ljava/lang/String;

    invoke-direct {v3, v6, v1, v2, v4}, Ldef/xv;-><init>(Ljava/lang/String;JLjava/lang/String;)V

    iput-object v3, p0, Ldef/xl;->aQs:Ldef/xv;

    .line 143
    iget-object v1, p0, Ldef/xl;->aPR:Ldef/yk;

    iget-object v2, p0, Ldef/xl;->aQs:Ldef/xv;

    iget-object v2, v2, Ldef/xv;->url:Ljava/lang/String;

    iget-object v3, p0, Ldef/xl;->aQs:Ldef/xv;

    invoke-interface {v1, v2, v3}, Ldef/yk;->a(Ljava/lang/String;Ldef/xv;)V

    .line 144
    sget-object v1, Ldef/xl;->aQc:Ldef/ckk;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Source info fetched: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Ldef/xl;->aQs:Ldef/xv;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Ldef/ckk;->debug(Ljava/lang/String;)V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 148
    invoke-static {v5}, Ldef/xs;->c(Ljava/io/Closeable;)V

    if-eqz v0, :cond_0

    goto :goto_1

    :catchall_0
    move-exception v1

    goto :goto_2

    :catch_0
    move-exception v1

    move-object v3, v5

    goto :goto_0

    :catchall_1
    move-exception v1

    move-object v5, v3

    goto :goto_2

    :catch_1
    move-exception v1

    goto :goto_0

    :catchall_2
    move-exception v1

    move-object v0, v3

    move-object v5, v0

    goto :goto_2

    :catch_2
    move-exception v1

    move-object v0, v3

    .line 146
    :goto_0
    :try_start_3
    sget-object v2, Ldef/xl;->aQc:Ldef/ckk;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Error fetching info from "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, p0, Ldef/xl;->aQs:Ldef/xv;

    iget-object v5, v5, Ldef/xv;->url:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v2, v4, v1}, Ldef/ckk;->error(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 148
    invoke-static {v3}, Ldef/xs;->c(Ljava/io/Closeable;)V

    if-eqz v0, :cond_0

    .line 150
    :goto_1
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_0
    return-void

    .line 148
    :goto_2
    invoke-static {v5}, Ldef/xs;->c(Ljava/io/Closeable;)V

    if-eqz v0, :cond_1

    .line 150
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 152
    :cond_1
    throw v1
.end method

.method private a(Ljava/net/HttpURLConnection;JI)J
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 90
    invoke-direct {p0, p1}, Ldef/xl;->d(Ljava/net/HttpURLConnection;)J

    move-result-wide v0

    const/16 p1, 0xc8

    if-ne p4, p1, :cond_0

    goto :goto_0

    :cond_0
    const/16 p1, 0xce

    if-ne p4, p1, :cond_1

    add-long/2addr v0, p2

    goto :goto_0

    .line 91
    :cond_1
    iget-object p1, p0, Ldef/xl;->aQs:Ldef/xv;

    iget-wide v0, p1, Ldef/xv;->aQP:J

    :goto_0
    return-wide v0
.end method

.method private a(Ljava/net/HttpURLConnection;Ljava/lang/String;)V
    .locals 2

    .line 186
    iget-object v0, p0, Ldef/xl;->aPS:Ldef/yh;

    invoke-interface {v0, p2}, Ldef/yh;->bV(Ljava/lang/String;)Ljava/util/Map;

    move-result-object p2

    .line 187
    invoke-interface {p2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 188
    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {p1, v1, v0}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method private d(Ljava/net/HttpURLConnection;)J
    .locals 2

    const-string v0, "Content-Length"

    .line 96
    invoke-virtual {p1, v0}, Ljava/net/HttpURLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_0

    const-wide/16 v0, -0x1

    goto :goto_0

    .line 97
    :cond_0
    invoke-static {p1}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v0

    :goto_0
    return-wide v0
.end method

.method private g(JI)Ljava/net/HttpURLConnection;
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ldef/xr;
        }
    .end annotation

    .line 159
    iget-object v0, p0, Ldef/xl;->aQs:Ldef/xv;

    iget-object v0, v0, Ldef/xv;->url:Ljava/lang/String;

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 161
    :cond_0
    sget-object v3, Ldef/xl;->aQc:Ldef/ckk;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Open connection "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide/16 v5, 0x0

    cmp-long v7, p1, v5

    if-lez v7, :cond_1

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, " with offset "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    goto :goto_0

    :cond_1
    const-string v7, ""

    :goto_0
    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, " to "

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v3, v4}, Ldef/ckk;->debug(Ljava/lang/String;)V

    .line 162
    new-instance v3, Ljava/net/URL;

    invoke-direct {v3, v0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v3

    check-cast v3, Ljava/net/HttpURLConnection;

    .line 163
    invoke-direct {p0, v3, v0}, Ldef/xl;->a(Ljava/net/HttpURLConnection;Ljava/lang/String;)V

    cmp-long v4, p1, v5

    if-lez v4, :cond_2

    const-string v4, "Range"

    .line 165
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "bytes="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v6, "-"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    if-lez p3, :cond_3

    .line 168
    invoke-virtual {v3, p3}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 169
    invoke-virtual {v3, p3}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 171
    :cond_3
    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v4

    const/16 v5, 0x12d

    if-eq v4, v5, :cond_5

    const/16 v5, 0x12e

    if-eq v4, v5, :cond_5

    const/16 v5, 0x12f

    if-ne v4, v5, :cond_4

    goto :goto_1

    :cond_4
    const/4 v4, 0x0

    goto :goto_2

    :cond_5
    :goto_1
    const/4 v4, 0x1

    :goto_2
    if-eqz v4, :cond_6

    const-string v0, "Location"

    .line 174
    invoke-virtual {v3, v0}, Ljava/net/HttpURLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    add-int/lit8 v2, v2, 0x1

    .line 176
    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_6
    const/4 v5, 0x5

    if-gt v2, v5, :cond_7

    if-nez v4, :cond_0

    return-object v3

    .line 179
    :cond_7
    new-instance p1, Ldef/xr;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "Too many redirects: "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ldef/xr;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method public declared-synchronized Gq()Ljava/lang/String;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ldef/xr;
        }
    .end annotation

    monitor-enter p0

    .line 193
    :try_start_0
    iget-object v0, p0, Ldef/xl;->aQs:Ldef/xv;

    iget-object v0, v0, Ldef/xv;->aQQ:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 194
    invoke-direct {p0}, Ldef/xl;->Gp()V

    .line 196
    :cond_0
    iget-object v0, p0, Ldef/xl;->aQs:Ldef/xv;

    iget-object v0, v0, Ldef/xv;->aQQ:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception v0

    .line 192
    monitor-exit p0

    throw v0
.end method

.method public aP(J)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ldef/xr;
        }
    .end annotation

    const/4 v0, -0x1

    .line 78
    :try_start_0
    invoke-direct {p0, p1, p2, v0}, Ldef/xl;->g(JI)Ljava/net/HttpURLConnection;

    move-result-object v0

    iput-object v0, p0, Ldef/xl;->aQt:Ljava/net/HttpURLConnection;

    .line 79
    iget-object v0, p0, Ldef/xl;->aQt:Ljava/net/HttpURLConnection;

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getContentType()Ljava/lang/String;

    move-result-object v0

    .line 80
    new-instance v1, Ljava/io/BufferedInputStream;

    iget-object v2, p0, Ldef/xl;->aQt:Ljava/net/HttpURLConnection;

    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v2

    const/16 v3, 0x2000

    invoke-direct {v1, v2, v3}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;I)V

    iput-object v1, p0, Ldef/xl;->inputStream:Ljava/io/InputStream;

    .line 81
    iget-object v1, p0, Ldef/xl;->aQt:Ljava/net/HttpURLConnection;

    iget-object v2, p0, Ldef/xl;->aQt:Ljava/net/HttpURLConnection;

    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v2

    invoke-direct {p0, v1, p1, p2, v2}, Ldef/xl;->a(Ljava/net/HttpURLConnection;JI)J

    move-result-wide v1

    .line 82
    new-instance v3, Ldef/xv;

    iget-object v4, p0, Ldef/xl;->aQs:Ldef/xv;

    iget-object v4, v4, Ldef/xv;->url:Ljava/lang/String;

    invoke-direct {v3, v4, v1, v2, v0}, Ldef/xv;-><init>(Ljava/lang/String;JLjava/lang/String;)V

    iput-object v3, p0, Ldef/xl;->aQs:Ldef/xv;

    .line 83
    iget-object v0, p0, Ldef/xl;->aPR:Ldef/yk;

    iget-object v1, p0, Ldef/xl;->aQs:Ldef/xv;

    iget-object v1, v1, Ldef/xv;->url:Ljava/lang/String;

    iget-object v2, p0, Ldef/xl;->aQs:Ldef/xv;

    invoke-interface {v0, v1, v2}, Ldef/yk;->a(Ljava/lang/String;Ldef/xv;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    .line 85
    new-instance v1, Ldef/xr;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Error opening connection for "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Ldef/xl;->aQs:Ldef/xv;

    iget-object v3, v3, Ldef/xv;->url:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " with offset "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, p1, v0}, Ldef/xr;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
.end method

.method public close()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ldef/xr;
        }
    .end annotation

    .line 102
    iget-object v0, p0, Ldef/xl;->aQt:Ljava/net/HttpURLConnection;

    if-eqz v0, :cond_0

    .line 104
    :try_start_0
    iget-object v0, p0, Ldef/xl;->aQt:Ljava/net/HttpURLConnection;

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_0
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 112
    sget-object v1, Ldef/xl;->aQc:Ldef/ckk;

    const-string v2, "Error closing connection correctly. Should happen only on Android L. If anybody know how to fix it, please visit https://github.com/danikula/AndroidVideoCache/issues/88. Until good solution is not know, just ignore this issue :("

    invoke-interface {v1, v2, v0}, Ldef/ckk;->error(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_0

    :catch_1
    move-exception v0

    .line 110
    new-instance v1, Ljava/lang/RuntimeException;

    const-string v2, "Wait... but why? WTF!? Really shouldn\'t happen any more after fixing https://github.com/danikula/AndroidVideoCache/issues/43. If you read it on your device log, please, notify me danikula@gmail.com or create issue here https://github.com/danikula/AndroidVideoCache/issues."

    invoke-direct {v1, v2, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1

    :cond_0
    :goto_0
    return-void
.end method

.method public getUrl()Ljava/lang/String;
    .locals 1

    .line 200
    iget-object v0, p0, Ldef/xl;->aQs:Ldef/xv;

    iget-object v0, v0, Ldef/xv;->url:Ljava/lang/String;

    return-object v0
.end method

.method public declared-synchronized length()J
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ldef/xr;
        }
    .end annotation

    monitor-enter p0

    .line 69
    :try_start_0
    iget-object v0, p0, Ldef/xl;->aQs:Ldef/xv;

    iget-wide v0, v0, Ldef/xv;->aQP:J

    const-wide/32 v2, -0x80000000

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    .line 70
    invoke-direct {p0}, Ldef/xl;->Gp()V

    .line 72
    :cond_0
    iget-object v0, p0, Ldef/xl;->aQs:Ldef/xv;

    iget-wide v0, v0, Ldef/xv;->aQP:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-wide v0

    :catchall_0
    move-exception v0

    .line 68
    monitor-exit p0

    throw v0
.end method

.method public read([B)I
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ldef/xr;
        }
    .end annotation

    .line 121
    iget-object v0, p0, Ldef/xl;->inputStream:Ljava/io/InputStream;

    if-eqz v0, :cond_0

    .line 125
    :try_start_0
    iget-object v0, p0, Ldef/xl;->inputStream:Ljava/io/InputStream;

    const/4 v1, 0x0

    array-length v2, p1

    invoke-virtual {v0, p1, v1, v2}, Ljava/io/InputStream;->read([BII)I

    move-result p1
    :try_end_0
    .catch Ljava/io/InterruptedIOException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return p1

    :catch_0
    move-exception p1

    .line 129
    new-instance v0, Ldef/xr;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Error reading data from "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Ldef/xl;->aQs:Ldef/xv;

    iget-object v2, v2, Ldef/xv;->url:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1, p1}, Ldef/xr;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0

    :catch_1
    move-exception p1

    .line 127
    new-instance v0, Ldef/xn;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Reading source "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Ldef/xl;->aQs:Ldef/xv;

    iget-object v2, v2, Ldef/xv;->url:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " is interrupted"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1, p1}, Ldef/xn;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0

    .line 122
    :cond_0
    new-instance p1, Ldef/xr;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Error reading data from "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Ldef/xl;->aQs:Ldef/xv;

    iget-object v1, v1, Ldef/xv;->url:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ": connection is absent!"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ldef/xr;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 205
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "HttpUrlSource{sourceInfo=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Ldef/xl;->aQs:Ldef/xv;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, "}"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
