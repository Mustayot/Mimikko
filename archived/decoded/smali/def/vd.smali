.class public Ldef/vd;
.super Ldef/aam;
.source "UserDataBox.java"


# static fields
.field public static final TYPE:Ljava/lang/String; = "udta"


# direct methods
.method public constructor <init>()V
    .locals 1

    const-string v0, "udta"

    .line 38
    invoke-direct {p0, v0}, Ldef/aam;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public a(Ldef/aap;Ljava/nio/ByteBuffer;JLdef/si;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 43
    invoke-super/range {p0 .. p5}, Ldef/aam;->a(Ldef/aap;Ljava/nio/ByteBuffer;JLdef/si;)V

    return-void
.end method

.method public a(Ljava/nio/channels/WritableByteChannel;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 48
    invoke-super {p0, p1}, Ldef/aam;->a(Ljava/nio/channels/WritableByteChannel;)V

    return-void
.end method
