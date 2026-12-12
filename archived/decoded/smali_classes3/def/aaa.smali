.class public abstract Ldef/aaa;
.super Ldef/aah;
.source "ExtendableMessageNano.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<M:",
        "Ldef/aaa<",
        "TM;>;>",
        "Ldef/aah;"
    }
.end annotation


# instance fields
.field protected aZr:Ldef/aac;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 39
    invoke-direct {p0}, Ldef/aah;-><init>()V

    return-void
.end method


# virtual methods
.method public Jq()Ldef/aaa;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TM;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/CloneNotSupportedException;
        }
    .end annotation

    .line 165
    invoke-super {p0}, Ldef/aah;->Jr()Ldef/aah;

    move-result-object v0

    check-cast v0, Ldef/aaa;

    .line 166
    invoke-static {p0, v0}, Ldef/aae;->a(Ldef/aaa;Ldef/aaa;)V

    return-object v0
.end method

.method public synthetic Jr()Ldef/aah;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/CloneNotSupportedException;
        }
    .end annotation

    .line 39
    invoke-virtual {p0}, Ldef/aaa;->Jq()Ldef/aaa;

    move-result-object v0

    return-object v0
.end method

.method public final a(Ldef/aab;Ljava/lang/Object;)Ldef/aaa;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ldef/aab<",
            "TM;TT;>;TT;)TM;"
        }
    .end annotation

    .line 97
    iget v0, p1, Ldef/aab;->tag:I

    invoke-static {v0}, Ldef/aak;->fv(I)I

    move-result v0

    const/4 v1, 0x0

    if-nez p2, :cond_0

    .line 99
    iget-object p1, p0, Ldef/aaa;->aZr:Ldef/aac;

    if-eqz p1, :cond_3

    .line 100
    iget-object p1, p0, Ldef/aaa;->aZr:Ldef/aac;

    invoke-virtual {p1, v0}, Ldef/aac;->remove(I)V

    .line 101
    iget-object p1, p0, Ldef/aaa;->aZr:Ldef/aac;

    invoke-virtual {p1}, Ldef/aac;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_3

    .line 102
    iput-object v1, p0, Ldef/aaa;->aZr:Ldef/aac;

    goto :goto_1

    .line 107
    :cond_0
    iget-object v2, p0, Ldef/aaa;->aZr:Ldef/aac;

    if-nez v2, :cond_1

    .line 108
    new-instance v2, Ldef/aac;

    invoke-direct {v2}, Ldef/aac;-><init>()V

    iput-object v2, p0, Ldef/aaa;->aZr:Ldef/aac;

    goto :goto_0

    .line 110
    :cond_1
    iget-object v1, p0, Ldef/aaa;->aZr:Ldef/aac;

    invoke-virtual {v1, v0}, Ldef/aac;->fp(I)Ldef/aad;

    move-result-object v1

    :goto_0
    if-nez v1, :cond_2

    .line 113
    iget-object v1, p0, Ldef/aaa;->aZr:Ldef/aac;

    new-instance v2, Ldef/aad;

    invoke-direct {v2, p1, p2}, Ldef/aad;-><init>(Ldef/aab;Ljava/lang/Object;)V

    invoke-virtual {v1, v0, v2}, Ldef/aac;->a(ILdef/aad;)V

    goto :goto_1

    .line 115
    :cond_2
    invoke-virtual {v1, p1, p2}, Ldef/aad;->b(Ldef/aab;Ljava/lang/Object;)V

    :cond_3
    :goto_1
    return-object p0
.end method

.method public a(Ldef/zz;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 61
    iget-object v0, p0, Ldef/aaa;->aZr:Ldef/aac;

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 64
    :goto_0
    iget-object v1, p0, Ldef/aaa;->aZr:Ldef/aac;

    invoke-virtual {v1}, Ldef/aac;->size()I

    move-result v1

    if-ge v0, v1, :cond_1

    .line 65
    iget-object v1, p0, Ldef/aaa;->aZr:Ldef/aac;

    invoke-virtual {v1, v0}, Ldef/aac;->fq(I)Ldef/aad;

    move-result-object v1

    .line 66
    invoke-virtual {v1, p1}, Ldef/aad;->a(Ldef/zz;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public final a(Ldef/aab;)Z
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/aab<",
            "TM;*>;)Z"
        }
    .end annotation

    .line 75
    iget-object v0, p0, Ldef/aaa;->aZr:Ldef/aac;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 78
    :cond_0
    iget-object v0, p0, Ldef/aaa;->aZr:Ldef/aac;

    iget p1, p1, Ldef/aab;->tag:I

    invoke-static {p1}, Ldef/aak;->fv(I)I

    move-result p1

    invoke-virtual {v0, p1}, Ldef/aac;->fp(I)Ldef/aad;

    move-result-object p1

    if-eqz p1, :cond_1

    const/4 v1, 0x1

    :cond_1
    return v1
.end method

.method protected final a(Ldef/zy;I)Z
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 140
    invoke-virtual {p1}, Ldef/zy;->getPosition()I

    move-result v0

    .line 141
    invoke-virtual {p1, p2}, Ldef/zy;->eN(I)Z

    move-result v1

    if-nez v1, :cond_0

    const/4 p1, 0x0

    return p1

    .line 144
    :cond_0
    invoke-static {p2}, Ldef/aak;->fv(I)I

    move-result v1

    .line 145
    invoke-virtual {p1}, Ldef/zy;->getPosition()I

    move-result v2

    sub-int/2addr v2, v0

    .line 146
    invoke-virtual {p1, v0, v2}, Ldef/zy;->aC(II)[B

    move-result-object p1

    .line 147
    new-instance v0, Ldef/aaj;

    invoke-direct {v0, p2, p1}, Ldef/aaj;-><init>(I[B)V

    const/4 p1, 0x0

    .line 150
    iget-object p2, p0, Ldef/aaa;->aZr:Ldef/aac;

    if-nez p2, :cond_1

    .line 151
    new-instance p2, Ldef/aac;

    invoke-direct {p2}, Ldef/aac;-><init>()V

    iput-object p2, p0, Ldef/aaa;->aZr:Ldef/aac;

    goto :goto_0

    .line 153
    :cond_1
    iget-object p1, p0, Ldef/aaa;->aZr:Ldef/aac;

    invoke-virtual {p1, v1}, Ldef/aac;->fp(I)Ldef/aad;

    move-result-object p1

    :goto_0
    if-nez p1, :cond_2

    .line 156
    new-instance p1, Ldef/aad;

    invoke-direct {p1}, Ldef/aad;-><init>()V

    .line 157
    iget-object p2, p0, Ldef/aaa;->aZr:Ldef/aac;

    invoke-virtual {p2, v1, p1}, Ldef/aac;->a(ILdef/aad;)V

    .line 159
    :cond_2
    invoke-virtual {p1, v0}, Ldef/aad;->a(Ldef/aaj;)V

    const/4 p1, 0x1

    return p1
.end method

.method public final b(Ldef/aab;)Ljava/lang/Object;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ldef/aab<",
            "TM;TT;>;)TT;"
        }
    .end annotation

    .line 86
    iget-object v0, p0, Ldef/aaa;->aZr:Ldef/aac;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 89
    :cond_0
    iget-object v0, p0, Ldef/aaa;->aZr:Ldef/aac;

    iget v2, p1, Ldef/aab;->tag:I

    invoke-static {v2}, Ldef/aak;->fv(I)I

    move-result v2

    invoke-virtual {v0, v2}, Ldef/aac;->fp(I)Ldef/aad;

    move-result-object v0

    if-nez v0, :cond_1

    goto :goto_0

    .line 90
    :cond_1
    invoke-virtual {v0, p1}, Ldef/aad;->c(Ldef/aab;)Ljava/lang/Object;

    move-result-object v1

    :goto_0
    return-object v1
.end method

.method public synthetic clone()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/CloneNotSupportedException;
        }
    .end annotation

    .line 39
    invoke-virtual {p0}, Ldef/aaa;->Jq()Ldef/aaa;

    move-result-object v0

    return-object v0
.end method

.method protected rK()I
    .locals 3

    .line 50
    iget-object v0, p0, Ldef/aaa;->aZr:Ldef/aac;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 51
    :goto_0
    iget-object v2, p0, Ldef/aaa;->aZr:Ldef/aac;

    invoke-virtual {v2}, Ldef/aac;->size()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 52
    iget-object v2, p0, Ldef/aaa;->aZr:Ldef/aac;

    invoke-virtual {v2, v1}, Ldef/aac;->fq(I)Ldef/aad;

    move-result-object v2

    .line 53
    invoke-virtual {v2}, Ldef/aad;->rK()I

    move-result v2

    add-int/2addr v0, v2

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :cond_1
    return v0
.end method
