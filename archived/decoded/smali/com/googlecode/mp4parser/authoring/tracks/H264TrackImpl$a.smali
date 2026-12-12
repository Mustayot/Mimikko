.class Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl$a;
.super Ljava/lang/Object;
.source "H264TrackImpl.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl;->c(Lcom/googlecode/mp4parser/authoring/tracks/c$a;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "a"
.end annotation


# instance fields
.field bdS:I

.field bdT:I

.field bdU:Z

.field bdV:Z

.field bdW:I

.field bdX:I

.field bdY:I

.field bdZ:I

.field bea:I

.field beb:I

.field bec:Z

.field bed:I

.field final synthetic bee:Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl;


# direct methods
.method public constructor <init>(Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl;Ljava/nio/ByteBuffer;II)V
    .locals 4

    .line 218
    iput-object p1, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl$a;->bee:Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 219
    new-instance v0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl$b;

    invoke-direct {v0, p1, p2}, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl$b;-><init>(Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl;Ljava/nio/ByteBuffer;)V

    invoke-static {v0}, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl;->p(Ljava/io/InputStream;)Ljava/io/InputStream;

    move-result-object p2

    .line 220
    new-instance v0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl$SliceHeader;

    iget-object v1, p1, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl;->bdF:Ljava/util/Map;

    iget-object v2, p1, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl;->bdH:Ljava/util/Map;

    const/4 v3, 0x5

    if-ne p4, v3, :cond_0

    const/4 p4, 0x1

    goto :goto_0

    :cond_0
    const/4 p4, 0x0

    :goto_0
    invoke-direct {v0, p2, v1, v2, p4}, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl$SliceHeader;-><init>(Ljava/io/InputStream;Ljava/util/Map;Ljava/util/Map;Z)V

    .line 221
    iget p2, v0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl$SliceHeader;->bdS:I

    iput p2, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl$a;->bdS:I

    .line 222
    iget p2, v0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl$SliceHeader;->bdT:I

    iput p2, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl$a;->bdT:I

    .line 223
    iget-boolean p2, v0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl$SliceHeader;->bdU:Z

    iput-boolean p2, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl$a;->bdU:Z

    .line 224
    iget-boolean p2, v0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl$SliceHeader;->bdV:Z

    iput-boolean p2, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl$a;->bdV:Z

    .line 225
    iput p3, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl$a;->bdW:I

    .line 226
    iget-object p2, p1, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl;->bdF:Ljava/util/Map;

    iget-object p1, p1, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl;->bdH:Ljava/util/Map;

    iget p3, v0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl$SliceHeader;->bdT:I

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    invoke-interface {p1, p3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ldef/agj;

    iget p1, p1, Ldef/agj;->bmQ:I

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {p2, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ldef/agm;

    iget p1, p1, Ldef/agm;->bdX:I

    iput p1, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl$a;->bdX:I

    .line 227
    iget p1, v0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl$SliceHeader;->bdY:I

    iput p1, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl$a;->bdY:I

    .line 228
    iget p1, v0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl$SliceHeader;->bdZ:I

    iput p1, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl$a;->bdZ:I

    .line 229
    iget p1, v0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl$SliceHeader;->bea:I

    iput p1, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl$a;->bea:I

    .line 230
    iget p1, v0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl$SliceHeader;->beb:I

    iput p1, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl$a;->beb:I

    .line 231
    iget p1, v0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl$SliceHeader;->bed:I

    iput p1, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl$a;->bed:I

    return-void
.end method


# virtual methods
.method a(Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl$a;)Z
    .locals 3

    .line 248
    iget v0, p1, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl$a;->bdS:I

    iget v1, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl$a;->bdS:I

    const/4 v2, 0x1

    if-eq v0, v1, :cond_0

    return v2

    .line 251
    :cond_0
    iget v0, p1, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl$a;->bdT:I

    iget v1, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl$a;->bdT:I

    if-eq v0, v1, :cond_1

    return v2

    .line 254
    :cond_1
    iget-boolean v0, p1, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl$a;->bdU:Z

    iget-boolean v1, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl$a;->bdU:Z

    if-eq v0, v1, :cond_2

    return v2

    .line 257
    :cond_2
    iget-boolean v0, p1, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl$a;->bdU:Z

    if-eqz v0, :cond_3

    .line 258
    iget-boolean v0, p1, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl$a;->bdV:Z

    iget-boolean v1, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl$a;->bdV:Z

    if-eq v0, v1, :cond_3

    return v2

    .line 262
    :cond_3
    iget v0, p1, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl$a;->bdW:I

    iget v1, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl$a;->bdW:I

    if-eq v0, v1, :cond_4

    return v2

    .line 265
    :cond_4
    iget v0, p1, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl$a;->bdX:I

    if-nez v0, :cond_6

    iget v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl$a;->bdX:I

    if-nez v0, :cond_6

    .line 266
    iget v0, p1, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl$a;->bdZ:I

    iget v1, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl$a;->bdZ:I

    if-eq v0, v1, :cond_5

    return v2

    .line 269
    :cond_5
    iget v0, p1, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl$a;->bdY:I

    iget v1, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl$a;->bdY:I

    if-eq v0, v1, :cond_6

    return v2

    .line 273
    :cond_6
    iget v0, p1, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl$a;->bdX:I

    if-ne v0, v2, :cond_8

    iget v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl$a;->bdX:I

    if-ne v0, v2, :cond_8

    .line 274
    iget v0, p1, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl$a;->bea:I

    iget v1, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl$a;->bea:I

    if-eq v0, v1, :cond_7

    return v2

    .line 277
    :cond_7
    iget v0, p1, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl$a;->beb:I

    iget v1, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl$a;->beb:I

    if-eq v0, v1, :cond_8

    return v2

    .line 281
    :cond_8
    iget-boolean v0, p1, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl$a;->bec:Z

    iget-boolean v1, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl$a;->bec:Z

    if-eq v0, v1, :cond_9

    return v2

    .line 284
    :cond_9
    iget-boolean v0, p1, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl$a;->bec:Z

    if-eqz v0, :cond_a

    iget-boolean v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl$a;->bec:Z

    if-eqz v0, :cond_a

    .line 285
    iget p1, p1, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl$a;->bed:I

    iget v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl$a;->bed:I

    if-eq p1, v0, :cond_a

    return v2

    :cond_a
    const/4 p1, 0x0

    return p1
.end method
