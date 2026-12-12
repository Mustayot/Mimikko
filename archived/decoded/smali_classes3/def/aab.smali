.class public Ldef/aab;
.super Ljava/lang/Object;
.source "Extension.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldef/aab$a;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<M:",
        "Ldef/aaa<",
        "TM;>;T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# static fields
.field public static final TYPE_FLOAT:I = 0x2

.field public static final TYPE_STRING:I = 0x9

.field public static final aZA:I = 0xc

.field public static final aZB:I = 0xd

.field public static final aZC:I = 0xe

.field public static final aZD:I = 0xf

.field public static final aZE:I = 0x10

.field public static final aZF:I = 0x11

.field public static final aZG:I = 0x12

.field public static final aZs:I = 0x3

.field public static final aZt:I = 0x4

.field public static final aZu:I = 0x5

.field public static final aZv:I = 0x6

.field public static final aZw:I = 0x7

.field public static final aZx:I = 0x8

.field public static final aZy:I = 0xa

.field public static final aZz:I = 0xb

.field public static final cy:I = 0x1


# instance fields
.field protected final aZH:Z

.field protected final clazz:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "TT;>;"
        }
    .end annotation
.end field

.field public final tag:I

.field protected final type:I


# direct methods
.method private constructor <init>(ILjava/lang/Class;IZ)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/lang/Class<",
            "TT;>;IZ)V"
        }
    .end annotation

    .line 167
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 168
    iput p1, p0, Ldef/aab;->type:I

    .line 169
    iput-object p2, p0, Ldef/aab;->clazz:Ljava/lang/Class;

    .line 170
    iput p3, p0, Ldef/aab;->tag:I

    .line 171
    iput-boolean p4, p0, Ldef/aab;->aZH:Z

    return-void
.end method

.method synthetic constructor <init>(ILjava/lang/Class;IZLdef/aab$1;)V
    .locals 0

    .line 46
    invoke-direct {p0, p1, p2, p3, p4}, Ldef/aab;-><init>(ILjava/lang/Class;IZ)V

    return-void
.end method

.method private M(Ljava/util/List;)Ljava/lang/Object;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ldef/aaj;",
            ">;)TT;"
        }
    .end annotation

    .line 191
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 192
    :goto_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_1

    .line 193
    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ldef/aaj;

    .line 194
    iget-object v4, v3, Ldef/aaj;->aFR:[B

    array-length v4, v4

    if-eqz v4, :cond_0

    .line 195
    invoke-virtual {p0, v3, v0}, Ldef/aab;->a(Ldef/aaj;Ljava/util/List;)V

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 199
    :cond_1
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result p1

    if-nez p1, :cond_2

    const/4 p1, 0x0

    return-object p1

    .line 203
    :cond_2
    iget-object v2, p0, Ldef/aab;->clazz:Ljava/lang/Class;

    iget-object v3, p0, Ldef/aab;->clazz:Ljava/lang/Class;

    invoke-virtual {v3}, Ljava/lang/Class;->getComponentType()Ljava/lang/Class;

    move-result-object v3

    invoke-static {v3, p1}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;I)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/Class;->cast(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    :goto_1
    if-ge v1, p1, :cond_3

    .line 205
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    invoke-static {v2, v1, v3}, Ljava/lang/reflect/Array;->set(Ljava/lang/Object;ILjava/lang/Object;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_3
    return-object v2
.end method

.method private N(Ljava/util/List;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ldef/aaj;",
            ">;)TT;"
        }
    .end annotation

    .line 213
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p1, 0x0

    return-object p1

    .line 216
    :cond_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ldef/aaj;

    .line 217
    iget-object v0, p0, Ldef/aab;->clazz:Ljava/lang/Class;

    iget-object p1, p1, Ldef/aaj;->aFR:[B

    invoke-static {p1}, Ldef/zy;->E([B)Ldef/zy;

    move-result-object p1

    invoke-virtual {p0, p1}, Ldef/aab;->p(Ldef/zy;)Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/Class;->cast(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public static a(ILjava/lang/Class;I)Ldef/aab;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<M:",
            "Ldef/aaa<",
            "TM;>;T:",
            "Ldef/aah;",
            ">(I",
            "Ljava/lang/Class<",
            "TT;>;I)",
            "Ldef/aab<",
            "TM;TT;>;"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 87
    new-instance v0, Ldef/aab;

    const/4 v1, 0x0

    invoke-direct {v0, p0, p1, p2, v1}, Ldef/aab;-><init>(ILjava/lang/Class;IZ)V

    return-object v0
.end method

.method public static a(ILjava/lang/Class;J)Ldef/aab;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<M:",
            "Ldef/aaa<",
            "TM;>;T:",
            "Ldef/aah;",
            ">(I",
            "Ljava/lang/Class<",
            "TT;>;J)",
            "Ldef/aab<",
            "TM;TT;>;"
        }
    .end annotation

    .line 103
    new-instance v0, Ldef/aab;

    long-to-int p2, p2

    const/4 p3, 0x0

    invoke-direct {v0, p0, p1, p2, p3}, Ldef/aab;-><init>(ILjava/lang/Class;IZ)V

    return-object v0
.end method

.method public static a(ILjava/lang/Class;JJJ)Ldef/aab;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<M:",
            "Ldef/aaa<",
            "TM;>;T:",
            "Ljava/lang/Object;",
            ">(I",
            "Ljava/lang/Class<",
            "TT;>;JJJ)",
            "Ldef/aab<",
            "TM;TT;>;"
        }
    .end annotation

    .line 139
    new-instance v7, Ldef/aab$a;

    long-to-int v3, p2

    long-to-int v5, p4

    long-to-int v6, p6

    const/4 v4, 0x1

    move-object v0, v7

    move v1, p0

    move-object v2, p1

    invoke-direct/range {v0 .. v6}, Ldef/aab$a;-><init>(ILjava/lang/Class;IZII)V

    return-object v7
.end method

.method public static b(ILjava/lang/Class;J)Ldef/aab;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<M:",
            "Ldef/aaa<",
            "TM;>;T:",
            "Ldef/aah;",
            ">(I",
            "Ljava/lang/Class<",
            "[TT;>;J)",
            "Ldef/aab<",
            "TM;[TT;>;"
        }
    .end annotation

    .line 114
    new-instance v0, Ldef/aab;

    long-to-int p2, p2

    const/4 p3, 0x1

    invoke-direct {v0, p0, p1, p2, p3}, Ldef/aab;-><init>(ILjava/lang/Class;IZ)V

    return-object v0
.end method

.method public static c(ILjava/lang/Class;J)Ldef/aab;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<M:",
            "Ldef/aaa<",
            "TM;>;T:",
            "Ljava/lang/Object;",
            ">(I",
            "Ljava/lang/Class<",
            "TT;>;J)",
            "Ldef/aab<",
            "TM;TT;>;"
        }
    .end annotation

    .line 126
    new-instance v7, Ldef/aab$a;

    long-to-int v3, p2

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v0, v7

    move v1, p0

    move-object v2, p1

    invoke-direct/range {v0 .. v6}, Ldef/aab$a;-><init>(ILjava/lang/Class;IZII)V

    return-object v7
.end method


# virtual methods
.method final L(Ljava/util/List;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ldef/aaj;",
            ">;)TT;"
        }
    .end annotation

    if-nez p1, :cond_0

    const/4 p1, 0x0

    return-object p1

    .line 186
    :cond_0
    iget-boolean v0, p0, Ldef/aab;->aZH:Z

    if-eqz v0, :cond_1

    invoke-direct {p0, p1}, Ldef/aab;->M(Ljava/util/List;)Ljava/lang/Object;

    move-result-object p1

    goto :goto_0

    :cond_1
    invoke-direct {p0, p1}, Ldef/aab;->N(Ljava/util/List;)Ljava/lang/Object;

    move-result-object p1

    :goto_0
    return-object p1
.end method

.method protected a(Ldef/aaj;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/aaj;",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    .line 249
    iget-object p1, p1, Ldef/aaj;->aFR:[B

    invoke-static {p1}, Ldef/zy;->E([B)Ldef/zy;

    move-result-object p1

    invoke-virtual {p0, p1}, Ldef/aab;->p(Ldef/zy;)Ljava/lang/Object;

    move-result-object p1

    invoke-interface {p2, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method a(Ljava/lang/Object;Ldef/zz;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 253
    iget-boolean v0, p0, Ldef/aab;->aZH:Z

    if-eqz v0, :cond_0

    .line 254
    invoke-virtual {p0, p1, p2}, Ldef/aab;->c(Ljava/lang/Object;Ldef/zz;)V

    goto :goto_0

    .line 256
    :cond_0
    invoke-virtual {p0, p1, p2}, Ldef/aab;->b(Ljava/lang/Object;Ldef/zz;)V

    :goto_0
    return-void
.end method

.method ab(Ljava/lang/Object;)I
    .locals 1

    .line 297
    iget-boolean v0, p0, Ldef/aab;->aZH:Z

    if-eqz v0, :cond_0

    .line 298
    invoke-virtual {p0, p1}, Ldef/aab;->ac(Ljava/lang/Object;)I

    move-result p1

    return p1

    .line 300
    :cond_0
    invoke-virtual {p0, p1}, Ldef/aab;->ad(Ljava/lang/Object;)I

    move-result p1

    return p1
.end method

.method protected ac(Ljava/lang/Object;)I
    .locals 4

    .line 307
    invoke-static {p1}, Ljava/lang/reflect/Array;->getLength(Ljava/lang/Object;)I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    .line 309
    invoke-static {p1, v1}, Ljava/lang/reflect/Array;->get(Ljava/lang/Object;I)Ljava/lang/Object;

    move-result-object v3

    if-eqz v3, :cond_0

    .line 311
    invoke-static {p1, v1}, Ljava/lang/reflect/Array;->get(Ljava/lang/Object;I)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {p0, v3}, Ldef/aab;->ad(Ljava/lang/Object;)I

    move-result v3

    add-int/2addr v2, v3

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return v2
.end method

.method protected ad(Ljava/lang/Object;)I
    .locals 2

    .line 319
    iget v0, p0, Ldef/aab;->tag:I

    invoke-static {v0}, Ldef/aak;->fv(I)I

    move-result v0

    .line 320
    iget v1, p0, Ldef/aab;->type:I

    packed-switch v1, :pswitch_data_0

    .line 328
    new-instance p1, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Unknown type "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Ldef/aab;->type:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 325
    :pswitch_0
    check-cast p1, Ldef/aah;

    .line 326
    invoke-static {v0, p1}, Ldef/zz;->d(ILdef/aah;)I

    move-result p1

    return p1

    .line 322
    :pswitch_1
    check-cast p1, Ldef/aah;

    .line 323
    invoke-static {v0, p1}, Ldef/zz;->c(ILdef/aah;)I

    move-result p1

    return p1

    :pswitch_data_0
    .packed-switch 0xa
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method protected b(Ljava/lang/Object;Ldef/zz;)V
    .locals 1

    .line 263
    :try_start_0
    iget v0, p0, Ldef/aab;->tag:I

    invoke-virtual {p2, v0}, Ldef/zz;->fl(I)V

    .line 264
    iget v0, p0, Ldef/aab;->type:I

    packed-switch v0, :pswitch_data_0

    .line 277
    new-instance p1, Ljava/lang/IllegalArgumentException;

    goto :goto_1

    .line 273
    :pswitch_0
    check-cast p1, Ldef/aah;

    .line 274
    invoke-virtual {p2, p1}, Ldef/zz;->c(Ldef/aah;)V

    goto :goto_0

    .line 266
    :pswitch_1
    check-cast p1, Ldef/aah;

    .line 267
    iget v0, p0, Ldef/aab;->tag:I

    invoke-static {v0}, Ldef/aak;->fv(I)I

    move-result v0

    .line 268
    invoke-virtual {p2, p1}, Ldef/zz;->b(Ldef/aah;)V

    const/4 p1, 0x4

    .line 270
    invoke-virtual {p2, v0, p1}, Ldef/zz;->aP(II)V

    :goto_0
    return-void

    .line 277
    :goto_1
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Unknown type "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Ldef/aab;->type:I

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    move-exception p1

    .line 281
    new-instance p2, Ljava/lang/IllegalStateException;

    invoke-direct {p2, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/Throwable;)V

    throw p2

    nop

    :pswitch_data_0
    .packed-switch 0xa
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method protected c(Ljava/lang/Object;Ldef/zz;)V
    .locals 3

    .line 287
    invoke-static {p1}, Ljava/lang/reflect/Array;->getLength(Ljava/lang/Object;)I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    .line 289
    invoke-static {p1, v1}, Ljava/lang/reflect/Array;->get(Ljava/lang/Object;I)Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 291
    invoke-virtual {p0, v2, p2}, Ldef/aab;->b(Ljava/lang/Object;Ldef/zz;)V

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method protected p(Ldef/zy;)Ljava/lang/Object;
    .locals 4

    .line 222
    iget-boolean v0, p0, Ldef/aab;->aZH:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Ldef/aab;->clazz:Ljava/lang/Class;

    invoke-virtual {v0}, Ljava/lang/Class;->getComponentType()Ljava/lang/Class;

    move-result-object v0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Ldef/aab;->clazz:Ljava/lang/Class;

    .line 224
    :goto_0
    :try_start_0
    iget v1, p0, Ldef/aab;->type:I

    packed-switch v1, :pswitch_data_0

    .line 234
    new-instance p1, Ljava/lang/IllegalArgumentException;

    goto :goto_1

    .line 230
    :pswitch_0
    invoke-virtual {v0}, Ljava/lang/Class;->newInstance()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldef/aah;

    .line 231
    invoke-virtual {p1, v1}, Ldef/zy;->a(Ldef/aah;)V

    return-object v1

    .line 226
    :pswitch_1
    invoke-virtual {v0}, Ljava/lang/Class;->newInstance()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldef/aah;

    .line 227
    iget v2, p0, Ldef/aab;->tag:I

    invoke-static {v2}, Ldef/aak;->fv(I)I

    move-result v2

    invoke-virtual {p1, v1, v2}, Ldef/zy;->a(Ldef/aah;I)V

    return-object v1

    .line 234
    :goto_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Unknown type "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Ldef/aab;->type:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p1, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_0
    .catch Ljava/lang/InstantiationException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/IllegalAccessException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    move-exception p1

    .line 243
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Error reading extension field"

    invoke-direct {v0, v1, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0

    :catch_1
    move-exception p1

    .line 240
    new-instance v1, Ljava/lang/IllegalArgumentException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Error creating instance of class "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1

    :catch_2
    move-exception p1

    .line 237
    new-instance v1, Ljava/lang/IllegalArgumentException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Error creating instance of class "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1

    nop

    :pswitch_data_0
    .packed-switch 0xa
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
