.class public final Ldef/bai;
.super Ljava/lang/Object;
.source "Range.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T::",
        "Ljava/lang/Comparable<",
        "-TT;>;>",
        "Ljava/lang/Object;"
    }
.end annotation


# instance fields
.field private final cuB:Ljava/lang/Comparable;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TT;"
        }
    .end annotation
.end field

.field private final cuC:Ljava/lang/Comparable;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TT;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/lang/Comparable;Ljava/lang/Comparable;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;TT;)V"
        }
    .end annotation

    .line 52
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "lower must not be null"

    .line 53
    invoke-static {p1, v0}, Ldef/bai;->checkNotNull(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Comparable;

    iput-object v0, p0, Ldef/bai;->cuB:Ljava/lang/Comparable;

    const-string v0, "upper must not be null"

    .line 54
    invoke-static {p2, v0}, Ldef/bai;->checkNotNull(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Comparable;

    iput-object v0, p0, Ldef/bai;->cuC:Ljava/lang/Comparable;

    .line 56
    invoke-interface {p1, p2}, Ljava/lang/Comparable;->compareTo(Ljava/lang/Object;)I

    move-result p1

    if-gtz p1, :cond_0

    return-void

    .line 57
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "lower must be less than or equal to upper"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public static c(Ljava/lang/Comparable;Ljava/lang/Comparable;)Ldef/bai;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T::",
            "Ljava/lang/Comparable<",
            "-TT;>;>(TT;TT;)",
            "Ldef/bai<",
            "TT;>;"
        }
    .end annotation

    .line 76
    new-instance v0, Ldef/bai;

    invoke-direct {v0, p0, p1}, Ldef/bai;-><init>(Ljava/lang/Comparable;Ljava/lang/Comparable;)V

    return-object v0
.end method

.method public static checkNotNull(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(TT;",
            "Ljava/lang/Object;",
            ")TT;"
        }
    .end annotation

    if-eqz p0, :cond_0

    return-object p0

    .line 360
    :cond_0
    new-instance p0, Ljava/lang/NullPointerException;

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static varargs f([Ljava/lang/Object;)I
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">([TT;)I"
        }
    .end annotation

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 371
    :cond_0
    array-length v1, p0

    const/4 v2, 0x1

    const/4 v2, 0x0

    const/4 v3, 0x1

    :goto_0
    if-ge v2, v1, :cond_2

    aget-object v4, p0, v2

    if-nez v4, :cond_1

    const/4 v4, 0x0

    goto :goto_1

    .line 372
    :cond_1
    invoke-virtual {v4}, Ljava/lang/Object;->hashCode()I

    move-result v4

    :goto_1
    shl-int/lit8 v5, v3, 0x5

    sub-int/2addr v5, v3

    xor-int v3, v5, v4

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    return v3
.end method


# virtual methods
.method public a(Ljava/lang/Comparable;)Ldef/bai;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)",
            "Ldef/bai<",
            "TT;>;"
        }
    .end annotation

    const-string v0, "value must not be null"

    .line 332
    invoke-static {p1, v0}, Ldef/bai;->checkNotNull(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 333
    invoke-virtual {p0, p1, p1}, Ldef/bai;->e(Ljava/lang/Comparable;Ljava/lang/Comparable;)Ldef/bai;

    move-result-object p1

    return-object p1
.end method

.method public a(Ldef/bai;)Z
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/bai<",
            "TT;>;)Z"
        }
    .end annotation

    const-string v0, "value must not be null"

    .line 130
    invoke-static {p1, v0}, Ldef/bai;->checkNotNull(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 132
    iget-object v0, p1, Ldef/bai;->cuB:Ljava/lang/Comparable;

    iget-object v1, p0, Ldef/bai;->cuB:Ljava/lang/Comparable;

    invoke-interface {v0, v1}, Ljava/lang/Comparable;->compareTo(Ljava/lang/Object;)I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-ltz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 133
    :goto_0
    iget-object p1, p1, Ldef/bai;->cuC:Ljava/lang/Comparable;

    iget-object v3, p0, Ldef/bai;->cuC:Ljava/lang/Comparable;

    invoke-interface {p1, v3}, Ljava/lang/Comparable;->compareTo(Ljava/lang/Object;)I

    move-result p1

    if-gtz p1, :cond_1

    const/4 p1, 0x1

    goto :goto_1

    :cond_1
    const/4 p1, 0x0

    :goto_1
    if-eqz v0, :cond_2

    if-eqz p1, :cond_2

    const/4 v1, 0x1

    :cond_2
    return v1
.end method

.method public b(Ldef/bai;)Ldef/bai;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/bai<",
            "TT;>;)",
            "Ldef/bai<",
            "TT;>;"
        }
    .end annotation

    const-string v0, "range must not be null"

    .line 203
    invoke-static {p1, v0}, Ldef/bai;->checkNotNull(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 205
    iget-object v0, p1, Ldef/bai;->cuB:Ljava/lang/Comparable;

    iget-object v1, p0, Ldef/bai;->cuB:Ljava/lang/Comparable;

    invoke-interface {v0, v1}, Ljava/lang/Comparable;->compareTo(Ljava/lang/Object;)I

    move-result v0

    .line 206
    iget-object v1, p1, Ldef/bai;->cuC:Ljava/lang/Comparable;

    iget-object v2, p0, Ldef/bai;->cuC:Ljava/lang/Comparable;

    invoke-interface {v1, v2}, Ljava/lang/Comparable;->compareTo(Ljava/lang/Object;)I

    move-result v1

    if-gtz v0, :cond_0

    if-ltz v1, :cond_0

    return-object p0

    :cond_0
    if-ltz v0, :cond_1

    if-gtz v1, :cond_1

    return-object p1

    :cond_1
    if-gtz v0, :cond_2

    .line 215
    iget-object v0, p0, Ldef/bai;->cuB:Ljava/lang/Comparable;

    goto :goto_0

    :cond_2
    iget-object v0, p1, Ldef/bai;->cuB:Ljava/lang/Comparable;

    :goto_0
    if-ltz v1, :cond_3

    iget-object p1, p0, Ldef/bai;->cuC:Ljava/lang/Comparable;

    goto :goto_1

    :cond_3
    iget-object p1, p1, Ldef/bai;->cuC:Ljava/lang/Comparable;

    :goto_1
    invoke-static {v0, p1}, Ldef/bai;->c(Ljava/lang/Comparable;Ljava/lang/Comparable;)Ldef/bai;

    move-result-object p1

    return-object p1
.end method

.method public c(Ldef/bai;)Ldef/bai;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/bai<",
            "TT;>;)",
            "Ldef/bai<",
            "TT;>;"
        }
    .end annotation

    const-string v0, "range must not be null"

    .line 271
    invoke-static {p1, v0}, Ldef/bai;->checkNotNull(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 273
    iget-object v0, p1, Ldef/bai;->cuB:Ljava/lang/Comparable;

    iget-object v1, p0, Ldef/bai;->cuB:Ljava/lang/Comparable;

    invoke-interface {v0, v1}, Ljava/lang/Comparable;->compareTo(Ljava/lang/Object;)I

    move-result v0

    .line 274
    iget-object v1, p1, Ldef/bai;->cuC:Ljava/lang/Comparable;

    iget-object v2, p0, Ldef/bai;->cuC:Ljava/lang/Comparable;

    invoke-interface {v1, v2}, Ljava/lang/Comparable;->compareTo(Ljava/lang/Object;)I

    move-result v1

    if-gtz v0, :cond_0

    if-ltz v1, :cond_0

    return-object p1

    :cond_0
    if-ltz v0, :cond_1

    if-gtz v1, :cond_1

    return-object p0

    :cond_1
    if-ltz v0, :cond_2

    .line 283
    iget-object v0, p0, Ldef/bai;->cuB:Ljava/lang/Comparable;

    goto :goto_0

    :cond_2
    iget-object v0, p1, Ldef/bai;->cuB:Ljava/lang/Comparable;

    :goto_0
    if-gtz v1, :cond_3

    iget-object p1, p0, Ldef/bai;->cuC:Ljava/lang/Comparable;

    goto :goto_1

    :cond_3
    iget-object p1, p1, Ldef/bai;->cuC:Ljava/lang/Comparable;

    :goto_1
    invoke-static {v0, p1}, Ldef/bai;->c(Ljava/lang/Comparable;Ljava/lang/Comparable;)Ldef/bai;

    move-result-object p1

    return-object p1
.end method

.method public clamp(Ljava/lang/Comparable;)Ljava/lang/Comparable;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)TT;"
        }
    .end annotation

    const-string v0, "value must not be null"

    .line 172
    invoke-static {p1, v0}, Ldef/bai;->checkNotNull(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 174
    iget-object v0, p0, Ldef/bai;->cuB:Ljava/lang/Comparable;

    invoke-interface {p1, v0}, Ljava/lang/Comparable;->compareTo(Ljava/lang/Object;)I

    move-result v0

    if-gez v0, :cond_0

    .line 175
    iget-object p1, p0, Ldef/bai;->cuB:Ljava/lang/Comparable;

    return-object p1

    .line 176
    :cond_0
    iget-object v0, p0, Ldef/bai;->cuC:Ljava/lang/Comparable;

    invoke-interface {p1, v0}, Ljava/lang/Comparable;->compareTo(Ljava/lang/Object;)I

    move-result v0

    if-lez v0, :cond_1

    .line 177
    iget-object p1, p0, Ldef/bai;->cuC:Ljava/lang/Comparable;

    return-object p1

    :cond_1
    return-object p1
.end method

.method public contains(Ljava/lang/Comparable;)Z
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)Z"
        }
    .end annotation

    const-string v0, "value must not be null"

    .line 110
    invoke-static {p1, v0}, Ldef/bai;->checkNotNull(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 112
    iget-object v0, p0, Ldef/bai;->cuB:Ljava/lang/Comparable;

    invoke-interface {p1, v0}, Ljava/lang/Comparable;->compareTo(Ljava/lang/Object;)I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-ltz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 113
    :goto_0
    iget-object v3, p0, Ldef/bai;->cuC:Ljava/lang/Comparable;

    invoke-interface {p1, v3}, Ljava/lang/Comparable;->compareTo(Ljava/lang/Object;)I

    move-result p1

    if-gtz p1, :cond_1

    const/4 p1, 0x1

    goto :goto_1

    :cond_1
    const/4 p1, 0x0

    :goto_1
    if-eqz v0, :cond_2

    if-eqz p1, :cond_2

    const/4 v1, 0x1

    :cond_2
    return v1
.end method

.method public d(Ljava/lang/Comparable;Ljava/lang/Comparable;)Ldef/bai;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;TT;)",
            "Ldef/bai<",
            "TT;>;"
        }
    .end annotation

    const-string v0, "lower must not be null"

    .line 235
    invoke-static {p1, v0}, Ldef/bai;->checkNotNull(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v0, "upper must not be null"

    .line 236
    invoke-static {p2, v0}, Ldef/bai;->checkNotNull(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 238
    iget-object v0, p0, Ldef/bai;->cuB:Ljava/lang/Comparable;

    invoke-interface {p1, v0}, Ljava/lang/Comparable;->compareTo(Ljava/lang/Object;)I

    move-result v0

    .line 239
    iget-object v1, p0, Ldef/bai;->cuC:Ljava/lang/Comparable;

    invoke-interface {p2, v1}, Ljava/lang/Comparable;->compareTo(Ljava/lang/Object;)I

    move-result v1

    if-gtz v0, :cond_0

    if-ltz v1, :cond_0

    return-object p0

    :cond_0
    if-gtz v0, :cond_1

    .line 245
    iget-object p1, p0, Ldef/bai;->cuB:Ljava/lang/Comparable;

    :cond_1
    if-ltz v1, :cond_2

    iget-object p2, p0, Ldef/bai;->cuC:Ljava/lang/Comparable;

    :cond_2
    invoke-static {p1, p2}, Ldef/bai;->c(Ljava/lang/Comparable;Ljava/lang/Comparable;)Ldef/bai;

    move-result-object p1

    return-object p1
.end method

.method public e(Ljava/lang/Comparable;Ljava/lang/Comparable;)Ldef/bai;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;TT;)",
            "Ldef/bai<",
            "TT;>;"
        }
    .end annotation

    const-string v0, "lower must not be null"

    .line 303
    invoke-static {p1, v0}, Ldef/bai;->checkNotNull(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v0, "upper must not be null"

    .line 304
    invoke-static {p2, v0}, Ldef/bai;->checkNotNull(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 306
    iget-object v0, p0, Ldef/bai;->cuB:Ljava/lang/Comparable;

    invoke-interface {p1, v0}, Ljava/lang/Comparable;->compareTo(Ljava/lang/Object;)I

    move-result v0

    .line 307
    iget-object v1, p0, Ldef/bai;->cuC:Ljava/lang/Comparable;

    invoke-interface {p2, v1}, Ljava/lang/Comparable;->compareTo(Ljava/lang/Object;)I

    move-result v1

    if-ltz v0, :cond_0

    if-gtz v1, :cond_0

    return-object p0

    :cond_0
    if-ltz v0, :cond_1

    .line 313
    iget-object p1, p0, Ldef/bai;->cuB:Ljava/lang/Comparable;

    :cond_1
    if-gtz v1, :cond_2

    iget-object p2, p0, Ldef/bai;->cuC:Ljava/lang/Comparable;

    :cond_2
    invoke-static {p1, p2}, Ldef/bai;->c(Ljava/lang/Comparable;Ljava/lang/Comparable;)Ldef/bai;

    move-result-object p1

    return-object p1
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x1

    if-ne p0, p1, :cond_1

    return v1

    .line 152
    :cond_1
    instance-of v2, p1, Ldef/bai;

    if-eqz v2, :cond_3

    .line 154
    check-cast p1, Ldef/bai;

    .line 155
    iget-object v2, p0, Ldef/bai;->cuB:Ljava/lang/Comparable;

    iget-object v3, p1, Ldef/bai;->cuB:Ljava/lang/Comparable;

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    iget-object v2, p0, Ldef/bai;->cuC:Ljava/lang/Comparable;

    iget-object p1, p1, Ldef/bai;->cuC:Ljava/lang/Comparable;

    invoke-virtual {v2, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    const/4 v0, 0x1

    :cond_2
    return v0

    :cond_3
    return v0
.end method

.method public getLower()Ljava/lang/Comparable;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    .line 85
    iget-object v0, p0, Ldef/bai;->cuB:Ljava/lang/Comparable;

    return-object v0
.end method

.method public getUpper()Ljava/lang/Comparable;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    .line 94
    iget-object v0, p0, Ldef/bai;->cuC:Ljava/lang/Comparable;

    return-object v0
.end method

.method public hashCode()I
    .locals 3

    const/4 v0, 0x2

    .line 351
    new-array v0, v0, [Ljava/lang/Comparable;

    iget-object v1, p0, Ldef/bai;->cuB:Ljava/lang/Comparable;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    iget-object v1, p0, Ldef/bai;->cuC:Ljava/lang/Comparable;

    const/4 v2, 0x1

    aput-object v1, v0, v2

    invoke-static {v0}, Ldef/bai;->f([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 4

    const-string v0, "[%s, %s]"

    const/4 v1, 0x2

    .line 343
    new-array v1, v1, [Ljava/lang/Object;

    iget-object v2, p0, Ldef/bai;->cuB:Ljava/lang/Comparable;

    const/4 v3, 0x0

    aput-object v2, v1, v3

    iget-object v2, p0, Ldef/bai;->cuC:Ljava/lang/Comparable;

    const/4 v3, 0x1

    aput-object v2, v1, v3

    invoke-static {v0, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
