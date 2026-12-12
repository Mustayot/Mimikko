.class public final Lokhttp3/s;
.super Lokhttp3/ac;
.source "FormBody.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lokhttp3/s$a;
    }
.end annotation


# static fields
.field private static final dWP:Lokhttp3/x;


# instance fields
.field private final dWQ:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final dWR:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const-string v0, "application/x-www-form-urlencoded"

    .line 31
    invoke-static {v0}, Lokhttp3/x;->oM(Ljava/lang/String;)Lokhttp3/x;

    move-result-object v0

    sput-object v0, Lokhttp3/s;->dWP:Lokhttp3/x;

    return-void
.end method

.method constructor <init>(Ljava/util/List;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 36
    invoke-direct {p0}, Lokhttp3/ac;-><init>()V

    .line 37
    invoke-static {p1}, Lokhttp3/internal/Util;->immutableList(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lokhttp3/s;->dWQ:Ljava/util/List;

    .line 38
    invoke-static {p2}, Lokhttp3/internal/Util;->immutableList(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lokhttp3/s;->dWR:Ljava/util/List;

    return-void
.end method

.method private a(Ldef/cdg;Z)J
    .locals 3
    .param p1    # Ldef/cdg;
        .annotation runtime Ljavax/annotation/Nullable;
        .end annotation
    .end param

    if-eqz p2, :cond_0

    .line 85
    new-instance p1, Ldef/cdf;

    invoke-direct {p1}, Ldef/cdf;-><init>()V

    goto :goto_0

    .line 87
    :cond_0
    invoke-interface {p1}, Ldef/cdg;->aTW()Ldef/cdf;

    move-result-object p1

    :goto_0
    const/4 v0, 0x0

    .line 90
    iget-object v1, p0, Lokhttp3/s;->dWQ:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    :goto_1
    if-ge v0, v1, :cond_2

    if-lez v0, :cond_1

    const/16 v2, 0x26

    .line 91
    invoke-virtual {p1, v2}, Ldef/cdf;->sr(I)Ldef/cdf;

    .line 92
    :cond_1
    iget-object v2, p0, Lokhttp3/s;->dWQ:Ljava/util/List;

    invoke-interface {v2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {p1, v2}, Ldef/cdf;->oU(Ljava/lang/String;)Ldef/cdf;

    const/16 v2, 0x3d

    .line 93
    invoke-virtual {p1, v2}, Ldef/cdf;->sr(I)Ldef/cdf;

    .line 94
    iget-object v2, p0, Lokhttp3/s;->dWR:Ljava/util/List;

    invoke-interface {v2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {p1, v2}, Ldef/cdf;->oU(Ljava/lang/String;)Ldef/cdf;

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_2
    if-eqz p2, :cond_3

    .line 98
    invoke-virtual {p1}, Ldef/cdf;->size()J

    move-result-wide v0

    .line 99
    invoke-virtual {p1}, Ldef/cdf;->clear()V

    goto :goto_2

    :cond_3
    const-wide/16 v0, 0x0

    :goto_2
    return-wide v0
.end method


# virtual methods
.method public contentLength()J
    .locals 2

    const/4 v0, 0x0

    const/4 v1, 0x1

    .line 67
    invoke-direct {p0, v0, v1}, Lokhttp3/s;->a(Ldef/cdg;Z)J

    move-result-wide v0

    return-wide v0
.end method

.method public contentType()Lokhttp3/x;
    .locals 1

    .line 63
    sget-object v0, Lokhttp3/s;->dWP:Lokhttp3/x;

    return-object v0
.end method

.method public sg(I)Ljava/lang/String;
    .locals 1

    .line 47
    iget-object v0, p0, Lokhttp3/s;->dWQ:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    return-object p1
.end method

.method public sh(I)Ljava/lang/String;
    .locals 1

    .line 51
    invoke-virtual {p0, p1}, Lokhttp3/s;->sg(I)Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lokhttp3/v;->u(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public si(I)Ljava/lang/String;
    .locals 1

    .line 55
    iget-object v0, p0, Lokhttp3/s;->dWR:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    return-object p1
.end method

.method public size()I
    .locals 1

    .line 43
    iget-object v0, p0, Lokhttp3/s;->dWQ:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public sj(I)Ljava/lang/String;
    .locals 1

    .line 59
    invoke-virtual {p0, p1}, Lokhttp3/s;->si(I)Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lokhttp3/v;->u(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public writeTo(Ldef/cdg;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 71
    invoke-direct {p0, p1, v0}, Lokhttp3/s;->a(Ldef/cdg;Z)J

    return-void
.end method
