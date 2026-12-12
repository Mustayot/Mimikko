.class Lokhttp3/ae$1;
.super Lokhttp3/ae;
.source "ResponseBody.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lokhttp3/ae;->create(Lokhttp3/x;JLdef/cdh;)Lokhttp3/ae;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic dXZ:Lokhttp3/x;

.field final synthetic dYi:J

.field final synthetic dYj:Ldef/cdh;


# direct methods
.method constructor <init>(Lokhttp3/x;JLdef/cdh;)V
    .locals 0

    .line 224
    iput-object p1, p0, Lokhttp3/ae$1;->dXZ:Lokhttp3/x;

    iput-wide p2, p0, Lokhttp3/ae$1;->dYi:J

    iput-object p4, p0, Lokhttp3/ae$1;->dYj:Ldef/cdh;

    invoke-direct {p0}, Lokhttp3/ae;-><init>()V

    return-void
.end method


# virtual methods
.method public contentLength()J
    .locals 2

    .line 230
    iget-wide v0, p0, Lokhttp3/ae$1;->dYi:J

    return-wide v0
.end method

.method public contentType()Lokhttp3/x;
    .locals 1
    .annotation runtime Ljavax/annotation/Nullable;
    .end annotation

    .line 226
    iget-object v0, p0, Lokhttp3/ae$1;->dXZ:Lokhttp3/x;

    return-object v0
.end method

.method public source()Ldef/cdh;
    .locals 1

    .line 234
    iget-object v0, p0, Lokhttp3/ae$1;->dYj:Ldef/cdh;

    return-object v0
.end method
