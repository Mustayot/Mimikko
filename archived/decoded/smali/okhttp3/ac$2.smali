.class Lokhttp3/ac$2;
.super Lokhttp3/ac;
.source "RequestBody.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lokhttp3/ac;->create(Lokhttp3/x;[BII)Lokhttp3/ac;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic dXZ:Lokhttp3/x;

.field final synthetic dYb:[B

.field final synthetic dYc:I

.field final synthetic val$byteCount:I


# direct methods
.method constructor <init>(Lokhttp3/x;I[BI)V
    .locals 0

    .line 88
    iput-object p1, p0, Lokhttp3/ac$2;->dXZ:Lokhttp3/x;

    iput p2, p0, Lokhttp3/ac$2;->val$byteCount:I

    iput-object p3, p0, Lokhttp3/ac$2;->dYb:[B

    iput p4, p0, Lokhttp3/ac$2;->dYc:I

    invoke-direct {p0}, Lokhttp3/ac;-><init>()V

    return-void
.end method


# virtual methods
.method public contentLength()J
    .locals 2

    .line 94
    iget v0, p0, Lokhttp3/ac$2;->val$byteCount:I

    int-to-long v0, v0

    return-wide v0
.end method

.method public contentType()Lokhttp3/x;
    .locals 1
    .annotation runtime Ljavax/annotation/Nullable;
    .end annotation

    .line 90
    iget-object v0, p0, Lokhttp3/ac$2;->dXZ:Lokhttp3/x;

    return-object v0
.end method

.method public writeTo(Ldef/cdg;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 98
    iget-object v0, p0, Lokhttp3/ac$2;->dYb:[B

    iget v1, p0, Lokhttp3/ac$2;->dYc:I

    iget v2, p0, Lokhttp3/ac$2;->val$byteCount:I

    invoke-interface {p1, v0, v1, v2}, Ldef/cdg;->m([BII)Ldef/cdg;

    return-void
.end method
