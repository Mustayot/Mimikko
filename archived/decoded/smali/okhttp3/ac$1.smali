.class Lokhttp3/ac$1;
.super Lokhttp3/ac;
.source "RequestBody.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lokhttp3/ac;->create(Lokhttp3/x;Ldef/cdi;)Lokhttp3/ac;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic dXZ:Lokhttp3/x;

.field final synthetic dYa:Ldef/cdi;


# direct methods
.method constructor <init>(Lokhttp3/x;Ldef/cdi;)V
    .locals 0

    .line 63
    iput-object p1, p0, Lokhttp3/ac$1;->dXZ:Lokhttp3/x;

    iput-object p2, p0, Lokhttp3/ac$1;->dYa:Ldef/cdi;

    invoke-direct {p0}, Lokhttp3/ac;-><init>()V

    return-void
.end method


# virtual methods
.method public contentLength()J
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 69
    iget-object v0, p0, Lokhttp3/ac$1;->dYa:Ldef/cdi;

    invoke-virtual {v0}, Ldef/cdi;->size()I

    move-result v0

    int-to-long v0, v0

    return-wide v0
.end method

.method public contentType()Lokhttp3/x;
    .locals 1
    .annotation runtime Ljavax/annotation/Nullable;
    .end annotation

    .line 65
    iget-object v0, p0, Lokhttp3/ac$1;->dXZ:Lokhttp3/x;

    return-object v0
.end method

.method public writeTo(Ldef/cdg;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 73
    iget-object v0, p0, Lokhttp3/ac$1;->dYa:Ldef/cdi;

    invoke-interface {p1, v0}, Ldef/cdg;->d(Ldef/cdi;)Ldef/cdg;

    return-void
.end method
