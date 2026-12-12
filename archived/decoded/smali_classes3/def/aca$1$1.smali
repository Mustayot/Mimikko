.class Ldef/aca$1$1;
.super Ljava/lang/Object;
.source "OneJpegPerIframe.java"

# interfaces
.implements Ldef/abd;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/aca$1;->eg(I)Ldef/abd;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field bhg:Ljava/nio/ByteBuffer;

.field final synthetic bhh:Ldef/aca$1;

.field private final synthetic mt:I


# direct methods
.method constructor <init>(Ldef/aca$1;I)V
    .locals 0

    .line 1
    iput-object p1, p0, Ldef/aca$1$1;->bhh:Ldef/aca$1;

    iput p2, p0, Ldef/aca$1$1;->mt:I

    .line 152
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x0

    .line 153
    iput-object p1, p0, Ldef/aca$1$1;->bhg:Ljava/nio/ByteBuffer;

    return-void
.end method


# virtual methods
.method public asByteBuffer()Ljava/nio/ByteBuffer;
    .locals 9

    .line 166
    iget-object v0, p0, Ldef/aca$1$1;->bhg:Ljava/nio/ByteBuffer;

    if-nez v0, :cond_0

    .line 168
    :try_start_0
    new-instance v0, Ljava/io/RandomAccessFile;

    iget-object v1, p0, Ldef/aca$1$1;->bhh:Ldef/aca$1;

    invoke-static {v1}, Ldef/aca$1;->a(Ldef/aca$1;)Ldef/aca;

    move-result-object v1

    iget-object v1, v1, Ldef/aca;->bhe:[Ljava/io/File;

    iget v2, p0, Ldef/aca$1$1;->mt:I

    aget-object v1, v1, v2

    const-string v2, "r"

    invoke-direct {v0, v1, v2}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 169
    invoke-virtual {v0}, Ljava/io/RandomAccessFile;->getChannel()Ljava/nio/channels/FileChannel;

    move-result-object v3

    sget-object v4, Ljava/nio/channels/FileChannel$MapMode;->READ_ONLY:Ljava/nio/channels/FileChannel$MapMode;

    const-wide/16 v5, 0x0

    invoke-virtual {v0}, Ljava/io/RandomAccessFile;->length()J

    move-result-wide v7

    invoke-virtual/range {v3 .. v8}, Ljava/nio/channels/FileChannel;->map(Ljava/nio/channels/FileChannel$MapMode;JJ)Ljava/nio/MappedByteBuffer;

    move-result-object v0

    iput-object v0, p0, Ldef/aca$1$1;->bhg:Ljava/nio/ByteBuffer;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 171
    new-instance v1, Ljava/lang/RuntimeException;

    invoke-direct {v1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v1

    .line 174
    :cond_0
    :goto_0
    iget-object v0, p0, Ldef/aca$1$1;->bhg:Ljava/nio/ByteBuffer;

    return-object v0
.end method

.method public c(Ljava/nio/channels/WritableByteChannel;)V
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 156
    new-instance v0, Ljava/io/RandomAccessFile;

    iget-object v1, p0, Ldef/aca$1$1;->bhh:Ldef/aca$1;

    invoke-static {v1}, Ldef/aca$1;->a(Ldef/aca$1;)Ldef/aca;

    move-result-object v1

    iget-object v1, v1, Ldef/aca;->bhe:[Ljava/io/File;

    iget v2, p0, Ldef/aca$1$1;->mt:I

    aget-object v1, v1, v2

    const-string v2, "r"

    invoke-direct {v0, v1, v2}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 157
    invoke-virtual {v0}, Ljava/io/RandomAccessFile;->getChannel()Ljava/nio/channels/FileChannel;

    move-result-object v3

    invoke-virtual {v0}, Ljava/io/RandomAccessFile;->length()J

    move-result-wide v6

    const-wide/16 v4, 0x0

    move-object v8, p1

    invoke-virtual/range {v3 .. v8}, Ljava/nio/channels/FileChannel;->transferTo(JJLjava/nio/channels/WritableByteChannel;)J

    .line 158
    invoke-virtual {v0}, Ljava/io/RandomAccessFile;->close()V

    return-void
.end method

.method public getSize()J
    .locals 2

    .line 162
    iget-object v0, p0, Ldef/aca$1$1;->bhh:Ldef/aca$1;

    invoke-static {v0}, Ldef/aca$1;->a(Ldef/aca$1;)Ldef/aca;

    move-result-object v0

    iget-object v0, v0, Ldef/aca;->bhe:[Ljava/io/File;

    iget v1, p0, Ldef/aca$1$1;->mt:I

    aget-object v0, v0, v1

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v0

    return-wide v0
.end method
