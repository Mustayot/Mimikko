.class public Ldef/xd;
.super Ljava/lang/Object;
.source "ByteArraySource.java"

# interfaces
.implements Ldef/xu;


# instance fields
.field private aPN:Ljava/io/ByteArrayInputStream;

.field private final data:[B


# direct methods
.method public constructor <init>([B)V
    .locals 0

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 16
    iput-object p1, p0, Ldef/xd;->data:[B

    return-void
.end method


# virtual methods
.method public aP(J)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ldef/xr;
        }
    .end annotation

    .line 31
    new-instance v0, Ljava/io/ByteArrayInputStream;

    iget-object v1, p0, Ldef/xd;->data:[B

    invoke-direct {v0, v1}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    iput-object v0, p0, Ldef/xd;->aPN:Ljava/io/ByteArrayInputStream;

    .line 32
    iget-object v0, p0, Ldef/xd;->aPN:Ljava/io/ByteArrayInputStream;

    invoke-virtual {v0, p1, p2}, Ljava/io/ByteArrayInputStream;->skip(J)J

    return-void
.end method

.method public close()V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ldef/xr;
        }
    .end annotation

    return-void
.end method

.method public length()J
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ldef/xr;
        }
    .end annotation

    .line 26
    iget-object v0, p0, Ldef/xd;->data:[B

    array-length v0, v0

    int-to-long v0, v0

    return-wide v0
.end method

.method public read([B)I
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ldef/xr;
        }
    .end annotation

    .line 21
    iget-object v0, p0, Ldef/xd;->aPN:Ljava/io/ByteArrayInputStream;

    array-length v1, p1

    const/4 v2, 0x0

    invoke-virtual {v0, p1, v2, v1}, Ljava/io/ByteArrayInputStream;->read([BII)I

    move-result p1

    return p1
.end method
