.class public Ldef/ts$b;
.super Ljava/lang/Object;
.source "ItemLocationBox.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/ts;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "b"
.end annotation


# instance fields
.field final synthetic aLk:Ldef/ts;

.field public aLl:I

.field public aLm:I

.field public aLn:J

.field public aLo:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ldef/ts$a;",
            ">;"
        }
    .end annotation
.end field

.field public itemId:I


# direct methods
.method public constructor <init>(Ldef/ts;IIIJLjava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(IIIJ",
            "Ljava/util/List<",
            "Ldef/ts$a;",
            ">;)V"
        }
    .end annotation

    .line 197
    iput-object p1, p0, Ldef/ts$b;->aLk:Ldef/ts;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 173
    new-instance p1, Ljava/util/LinkedList;

    invoke-direct {p1}, Ljava/util/LinkedList;-><init>()V

    iput-object p1, p0, Ldef/ts$b;->aLo:Ljava/util/List;

    .line 198
    iput p2, p0, Ldef/ts$b;->itemId:I

    .line 199
    iput p3, p0, Ldef/ts$b;->aLl:I

    .line 200
    iput p4, p0, Ldef/ts$b;->aLm:I

    .line 201
    iput-wide p5, p0, Ldef/ts$b;->aLn:J

    .line 202
    iput-object p7, p0, Ldef/ts$b;->aLo:Ljava/util/List;

    return-void
.end method

.method public constructor <init>(Ldef/ts;Ljava/nio/ByteBuffer;)V
    .locals 4

    .line 175
    iput-object p1, p0, Ldef/ts$b;->aLk:Ldef/ts;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 173
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Ldef/ts$b;->aLo:Ljava/util/List;

    .line 176
    invoke-static {p2}, Ldef/sm;->p(Ljava/nio/ByteBuffer;)I

    move-result v0

    iput v0, p0, Ldef/ts$b;->itemId:I

    .line 178
    invoke-virtual {p1}, Ldef/ts;->getVersion()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    .line 179
    invoke-static {p2}, Ldef/sm;->p(Ljava/nio/ByteBuffer;)I

    move-result v0

    and-int/lit8 v0, v0, 0xf

    .line 180
    iput v0, p0, Ldef/ts$b;->aLl:I

    .line 183
    :cond_0
    invoke-static {p2}, Ldef/sm;->p(Ljava/nio/ByteBuffer;)I

    move-result v0

    iput v0, p0, Ldef/ts$b;->aLm:I

    .line 184
    iget v0, p1, Ldef/ts;->aLd:I

    if-lez v0, :cond_1

    .line 185
    iget v0, p1, Ldef/ts;->aLd:I

    invoke-static {p2, v0}, Ldef/sn;->b(Ljava/nio/ByteBuffer;I)J

    move-result-wide v0

    iput-wide v0, p0, Ldef/ts$b;->aLn:J

    goto :goto_0

    :cond_1
    const-wide/16 v0, 0x0

    .line 187
    iput-wide v0, p0, Ldef/ts$b;->aLn:J

    .line 189
    :goto_0
    invoke-static {p2}, Ldef/sm;->p(Ljava/nio/ByteBuffer;)I

    move-result v0

    const/4 v1, 0x0

    :goto_1
    if-lt v1, v0, :cond_2

    return-void

    .line 193
    :cond_2
    iget-object v2, p0, Ldef/ts$b;->aLo:Ljava/util/List;

    new-instance v3, Ldef/ts$a;

    invoke-direct {v3, p1, p2}, Ldef/ts$a;-><init>(Ldef/ts;Ljava/nio/ByteBuffer;)V

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_1
.end method


# virtual methods
.method public B(Ljava/nio/ByteBuffer;)V
    .locals 3

    .line 228
    iget v0, p0, Ldef/ts$b;->itemId:I

    invoke-static {p1, v0}, Ldef/so;->d(Ljava/nio/ByteBuffer;I)V

    .line 230
    iget-object v0, p0, Ldef/ts$b;->aLk:Ldef/ts;

    invoke-virtual {v0}, Ldef/ts;->getVersion()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    .line 231
    iget v0, p0, Ldef/ts$b;->aLl:I

    invoke-static {p1, v0}, Ldef/so;->d(Ljava/nio/ByteBuffer;I)V

    .line 235
    :cond_0
    iget v0, p0, Ldef/ts$b;->aLm:I

    invoke-static {p1, v0}, Ldef/so;->d(Ljava/nio/ByteBuffer;I)V

    .line 236
    iget-object v0, p0, Ldef/ts$b;->aLk:Ldef/ts;

    iget v0, v0, Ldef/ts;->aLd:I

    if-lez v0, :cond_1

    .line 237
    iget-wide v0, p0, Ldef/ts$b;->aLn:J

    iget-object v2, p0, Ldef/ts$b;->aLk:Ldef/ts;

    iget v2, v2, Ldef/ts;->aLd:I

    invoke-static {v0, v1, p1, v2}, Ldef/sp;->a(JLjava/nio/ByteBuffer;I)V

    .line 239
    :cond_1
    iget-object v0, p0, Ldef/ts$b;->aLo:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    invoke-static {p1, v0}, Ldef/so;->d(Ljava/nio/ByteBuffer;I)V

    .line 241
    iget-object v0, p0, Ldef/ts$b;->aLo:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_2

    return-void

    :cond_2
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldef/ts$a;

    .line 242
    invoke-virtual {v1, p1}, Ldef/ts$a;->B(Ljava/nio/ByteBuffer;)V

    goto :goto_0
.end method

.method public ah(J)V
    .locals 0

    .line 224
    iput-wide p1, p0, Ldef/ts$b;->aLn:J

    return-void
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 7

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x0

    if-eqz p1, :cond_8

    .line 249
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-eq v2, v3, :cond_1

    goto :goto_1

    .line 251
    :cond_1
    check-cast p1, Ldef/ts$b;

    .line 253
    iget-wide v2, p0, Ldef/ts$b;->aLn:J

    iget-wide v4, p1, Ldef/ts$b;->aLn:J

    cmp-long v6, v2, v4

    if-eqz v6, :cond_2

    return v1

    .line 254
    :cond_2
    iget v2, p0, Ldef/ts$b;->aLl:I

    iget v3, p1, Ldef/ts$b;->aLl:I

    if-eq v2, v3, :cond_3

    return v1

    .line 255
    :cond_3
    iget v2, p0, Ldef/ts$b;->aLm:I

    iget v3, p1, Ldef/ts$b;->aLm:I

    if-eq v2, v3, :cond_4

    return v1

    .line 256
    :cond_4
    iget v2, p0, Ldef/ts$b;->itemId:I

    iget v3, p1, Ldef/ts$b;->itemId:I

    if-eq v2, v3, :cond_5

    return v1

    .line 257
    :cond_5
    iget-object v2, p0, Ldef/ts$b;->aLo:Ljava/util/List;

    if-eqz v2, :cond_6

    iget-object v2, p0, Ldef/ts$b;->aLo:Ljava/util/List;

    iget-object p1, p1, Ldef/ts$b;->aLo:Ljava/util/List;

    invoke-interface {v2, p1}, Ljava/util/List;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_7

    goto :goto_0

    :cond_6
    iget-object p1, p1, Ldef/ts$b;->aLo:Ljava/util/List;

    if-eqz p1, :cond_7

    :goto_0
    return v1

    :cond_7
    return v0

    :cond_8
    :goto_1
    return v1
.end method

.method public getSize()I
    .locals 3

    .line 208
    iget-object v0, p0, Ldef/ts$b;->aLk:Ldef/ts;

    invoke-virtual {v0}, Ldef/ts;->getVersion()I

    move-result v0

    const/4 v1, 0x2

    const/4 v2, 0x1

    if-ne v0, v2, :cond_0

    const/4 v0, 0x4

    goto :goto_0

    :cond_0
    const/4 v0, 0x2

    :goto_0
    add-int/2addr v0, v1

    .line 213
    iget-object v2, p0, Ldef/ts$b;->aLk:Ldef/ts;

    iget v2, v2, Ldef/ts;->aLd:I

    add-int/2addr v0, v2

    add-int/2addr v0, v1

    .line 217
    iget-object v1, p0, Ldef/ts$b;->aLo:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_1

    return v0

    :cond_1
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ldef/ts$a;

    .line 218
    invoke-virtual {v2}, Ldef/ts$a;->getSize()I

    move-result v2

    add-int/2addr v0, v2

    goto :goto_1
.end method

.method public hashCode()I
    .locals 6

    .line 264
    iget v0, p0, Ldef/ts$b;->itemId:I

    mul-int/lit8 v0, v0, 0x1f

    .line 265
    iget v1, p0, Ldef/ts$b;->aLl:I

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 266
    iget v1, p0, Ldef/ts$b;->aLm:I

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 267
    iget-wide v1, p0, Ldef/ts$b;->aLn:J

    iget-wide v3, p0, Ldef/ts$b;->aLn:J

    const/16 v5, 0x20

    ushr-long/2addr v3, v5

    xor-long/2addr v1, v3

    long-to-int v1, v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 268
    iget-object v1, p0, Ldef/ts$b;->aLo:Ljava/util/List;

    if-eqz v1, :cond_0

    iget-object v1, p0, Ldef/ts$b;->aLo:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->hashCode()I

    move-result v1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    add-int/2addr v0, v1

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 274
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Item{baseOffset="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 275
    iget-wide v1, p0, Ldef/ts$b;->aLn:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", itemId="

    .line 276
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Ldef/ts$b;->itemId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", constructionMethod="

    .line 277
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Ldef/ts$b;->aLl:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", dataReferenceIndex="

    .line 278
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Ldef/ts$b;->aLm:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", extents="

    .line 279
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Ldef/ts$b;->aLo:Ljava/util/List;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    .line 280
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 274
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
