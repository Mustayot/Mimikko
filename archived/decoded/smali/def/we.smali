.class public abstract Ldef/we;
.super Ldef/aam;
.source "AbstractSampleEntry.java"

# interfaces
.implements Ldef/wj;


# instance fields
.field protected aLm:I


# direct methods
.method protected constructor <init>(Ljava/lang/String;)V
    .locals 0

    .line 40
    invoke-direct {p0, p1}, Ldef/aam;-><init>(Ljava/lang/String;)V

    const/4 p1, 0x1

    .line 37
    iput p1, p0, Ldef/we;->aLm:I

    return-void
.end method


# virtual methods
.method public Fd()I
    .locals 1

    .line 45
    iget v0, p0, Ldef/we;->aLm:I

    return v0
.end method

.method public abstract a(Ldef/aap;Ljava/nio/ByteBuffer;JLdef/si;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract a(Ljava/nio/channels/WritableByteChannel;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public eh(I)V
    .locals 0

    .line 49
    iput p1, p0, Ldef/we;->aLm:I

    return-void
.end method
