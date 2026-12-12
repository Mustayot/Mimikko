.class Lcom/android/launcher3/model/h$11;
.super Ljava/lang/Object;
.source "LoaderResults.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/launcher3/model/h;->n(Ljava/util/ArrayList;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Lcom/android/launcher3/aa;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic aek:Lcom/android/launcher3/model/h;

.field final synthetic aer:I

.field final synthetic aes:I


# direct methods
.method constructor <init>(Lcom/android/launcher3/model/h;II)V
    .locals 0

    .line 278
    iput-object p1, p0, Lcom/android/launcher3/model/h$11;->aek:Lcom/android/launcher3/model/h;

    iput p2, p0, Lcom/android/launcher3/model/h$11;->aer:I

    iput p3, p0, Lcom/android/launcher3/model/h$11;->aes:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lcom/android/launcher3/aa;Lcom/android/launcher3/aa;)I
    .locals 6

    .line 281
    iget-wide v0, p1, Lcom/android/launcher3/aa;->tH:J

    iget-wide v2, p2, Lcom/android/launcher3/aa;->tH:J

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    .line 283
    iget-wide v0, p1, Lcom/android/launcher3/aa;->tH:J

    long-to-int v0, v0

    packed-switch v0, :pswitch_data_0

    const/4 p1, 0x0

    return p1

    .line 285
    :pswitch_0
    iget-wide v0, p1, Lcom/android/launcher3/aa;->tG:J

    iget v2, p0, Lcom/android/launcher3/model/h$11;->aer:I

    int-to-long v2, v2

    mul-long v0, v0, v2

    iget v2, p1, Lcom/android/launcher3/aa;->tO:I

    iget v3, p0, Lcom/android/launcher3/model/h$11;->aes:I

    mul-int v2, v2, v3

    int-to-long v2, v2

    add-long/2addr v0, v2

    iget p1, p1, Lcom/android/launcher3/aa;->tN:I

    int-to-long v2, p1

    add-long/2addr v0, v2

    .line 287
    iget-wide v2, p2, Lcom/android/launcher3/aa;->tG:J

    iget p1, p0, Lcom/android/launcher3/model/h$11;->aer:I

    int-to-long v4, p1

    mul-long v2, v2, v4

    iget p1, p2, Lcom/android/launcher3/aa;->tO:I

    iget v4, p0, Lcom/android/launcher3/model/h$11;->aes:I

    mul-int p1, p1, v4

    int-to-long v4, p1

    add-long/2addr v2, v4

    iget p1, p2, Lcom/android/launcher3/aa;->tN:I

    int-to-long p1, p1

    add-long/2addr v2, p1

    .line 289
    invoke-static {v0, v1, v2, v3}, Lcom/android/launcher3/bf;->d(JJ)I

    move-result p1

    return p1

    .line 293
    :pswitch_1
    iget-wide v0, p1, Lcom/android/launcher3/aa;->tG:J

    iget-wide p1, p2, Lcom/android/launcher3/aa;->tG:J

    invoke-static {v0, v1, p1, p2}, Lcom/android/launcher3/bf;->d(JJ)I

    move-result p1

    return p1

    .line 304
    :cond_0
    iget-wide v0, p1, Lcom/android/launcher3/aa;->tH:J

    iget-wide p1, p2, Lcom/android/launcher3/aa;->tH:J

    invoke-static {v0, v1, p1, p2}, Lcom/android/launcher3/bf;->d(JJ)I

    move-result p1

    return p1

    nop

    :pswitch_data_0
    .packed-switch -0x65
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    .line 278
    check-cast p1, Lcom/android/launcher3/aa;

    check-cast p2, Lcom/android/launcher3/aa;

    invoke-virtual {p0, p1, p2}, Lcom/android/launcher3/model/h$11;->a(Lcom/android/launcher3/aa;Lcom/android/launcher3/aa;)I

    move-result p1

    return p1
.end method
