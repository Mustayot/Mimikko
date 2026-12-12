.class Landroidx/versionedparcelable/g$b;
.super Ljava/lang/Object;
.source "VersionedParcelStream.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroidx/versionedparcelable/g;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "b"
.end annotation


# instance fields
.field final cO:I

.field final cQ:Ljava/io/DataInputStream;

.field private final mSize:I


# direct methods
.method constructor <init>(IILjava/io/DataInputStream;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 510
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 511
    iput p2, p0, Landroidx/versionedparcelable/g$b;->mSize:I

    .line 512
    iput p1, p0, Landroidx/versionedparcelable/g$b;->cO:I

    .line 513
    iget p1, p0, Landroidx/versionedparcelable/g$b;->mSize:I

    new-array p1, p1, [B

    .line 514
    invoke-virtual {p3, p1}, Ljava/io/DataInputStream;->readFully([B)V

    .line 515
    new-instance p2, Ljava/io/DataInputStream;

    new-instance p3, Ljava/io/ByteArrayInputStream;

    invoke-direct {p3, p1}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    invoke-direct {p2, p3}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V

    iput-object p2, p0, Landroidx/versionedparcelable/g$b;->cQ:Ljava/io/DataInputStream;

    return-void
.end method
