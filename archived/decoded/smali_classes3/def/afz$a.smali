.class public Ldef/afz$a;
.super Ljava/lang/Object;
.source "FontTableBox.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/afz;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field aOs:I

.field bmo:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 64
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(ILjava/lang/String;)V
    .locals 0

    .line 67
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 68
    iput p1, p0, Ldef/afz$a;->aOs:I

    .line 69
    iput-object p2, p0, Ldef/afz$a;->bmo:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public B(Ljava/nio/ByteBuffer;)V
    .locals 1

    .line 79
    iget v0, p0, Ldef/afz$a;->aOs:I

    invoke-static {p1, v0}, Ldef/so;->d(Ljava/nio/ByteBuffer;I)V

    .line 80
    iget-object v0, p0, Ldef/afz$a;->bmo:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    invoke-static {p1, v0}, Ldef/so;->f(Ljava/nio/ByteBuffer;I)V

    .line 81
    iget-object v0, p0, Ldef/afz$a;->bmo:Ljava/lang/String;

    invoke-static {v0}, Ldef/sr;->bi(Ljava/lang/String;)[B

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    return-void
.end method

.method public H(Ljava/nio/ByteBuffer;)V
    .locals 1

    .line 73
    invoke-static {p1}, Ldef/sm;->p(Ljava/nio/ByteBuffer;)I

    move-result v0

    iput v0, p0, Ldef/afz$a;->aOs:I

    .line 74
    invoke-static {p1}, Ldef/sm;->r(Ljava/nio/ByteBuffer;)I

    move-result v0

    .line 75
    invoke-static {p1, v0}, Ldef/sm;->a(Ljava/nio/ByteBuffer;I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Ldef/afz$a;->bmo:Ljava/lang/String;

    return-void
.end method

.method public getSize()I
    .locals 1

    .line 85
    iget-object v0, p0, Ldef/afz$a;->bmo:Ljava/lang/String;

    invoke-static {v0}, Ldef/sr;->bl(Ljava/lang/String;)I

    move-result v0

    add-int/lit8 v0, v0, 0x3

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 90
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "FontRecord{fontId="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 91
    iget v1, p0, Ldef/afz$a;->aOs:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", fontname=\'"

    .line 92
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Ldef/afz$a;->bmo:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x27

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    .line 93
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 90
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
