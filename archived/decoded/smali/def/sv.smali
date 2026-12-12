.class public interface abstract Ldef/sv;
.super Ljava/lang/Object;
.source "Box.java"


# virtual methods
.method public abstract BV()Ldef/tb;
.end method

.method public abstract BW()J
.end method

.method public abstract a(Ldef/aap;Ljava/nio/ByteBuffer;JLdef/si;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract a(Ldef/tb;)V
.end method

.method public abstract a(Ljava/nio/channels/WritableByteChannel;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract getSize()J
.end method

.method public abstract getType()Ljava/lang/String;
.end method
