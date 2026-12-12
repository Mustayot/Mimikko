.class public Lcom/mimikko/servant/function/debug/a;
.super Ljava/lang/Object;
.source "FileLoadUtils.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimikko/servant/function/debug/a$a;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "FileLoadUtils"

.field public static final dgs:Ljava/lang/String; = ".zip"

.field public static final dgt:Ljava/lang/String; = ".model.json"

.field public static final dgu:Ljava/lang/String; = "meta.json"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static a(Ljava/io/File;Ljava/util/List;Ljava/lang/String;)Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;"
        }
    .end annotation

    if-nez p1, :cond_0

    .line 63
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 65
    :cond_0
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p0

    if-eqz p0, :cond_5

    .line 66
    array-length v0, p0

    if-gtz v0, :cond_1

    goto :goto_2

    .line 69
    :cond_1
    array-length v0, p0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_4

    aget-object v2, p0, v1

    .line 70
    invoke-virtual {v2}, Ljava/io/File;->isDirectory()Z

    move-result v3

    if-eqz v3, :cond_2

    .line 71
    invoke-static {v2, p1, p2}, Lcom/mimikko/servant/function/debug/a;->a(Ljava/io/File;Ljava/util/List;Ljava/lang/String;)Ljava/util/List;

    goto :goto_1

    .line 72
    :cond_2
    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3, p2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 73
    invoke-interface {p1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_3
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_4
    return-object p1

    :cond_5
    :goto_2
    return-object p1
.end method

.method private static synthetic a(Landroid/content/Context;Ldef/bgg;)V
    .locals 2

    .line 95
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u5bfc\u5165"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean p1, p1, Ldef/bgg;->value:Z

    if-eqz p1, :cond_0

    const-string p1, "\u6210\u529f"

    goto :goto_0

    :cond_0
    const-string p1, "\u5931\u8d25"

    :goto_0
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Ldef/bht;->a(Landroid/content/Context;Ljava/lang/CharSequence;)V

    return-void
.end method

.method private static synthetic a(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)V
    .locals 4

    const-string v0, "temp"

    .line 83
    invoke-static {p0, v0}, Ldef/bgw;->t(Landroid/content/Context;Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    .line 84
    invoke-static {v0}, Ldef/bgw;->deleteFile(Ljava/io/File;)Z

    .line 85
    invoke-virtual {v0}, Ljava/io/File;->mkdir()Z

    .line 86
    new-instance v1, Ldef/bgg;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Ldef/bgg;-><init>(Z)V

    .line 87
    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    invoke-static {p1, v3}, Lcom/mimikko/servant/function/debug/a;->n(Ljava/io/File;Ljava/lang/String;)Z

    move-result p1

    iput-boolean p1, v1, Ldef/bgg;->value:Z

    .line 88
    iget-boolean p1, v1, Ldef/bgg;->value:Z

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    const-string v3, ".model.json"

    .line 89
    invoke-static {v0, p1, v3}, Lcom/mimikko/servant/function/debug/a;->a(Ljava/io/File;Ljava/util/List;Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    .line 90
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_0

    .line 91
    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/io/File;

    invoke-static {v3}, Lcom/mimikko/servant/function/debug/a;->ad(Ljava/io/File;)Z

    move-result v3

    .line 92
    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/io/File;

    xor-int/lit8 v2, v3, 0x1

    invoke-static {v0, p2, p3, p1, v2}, Lcom/mimikko/servant/function/debug/a;->a(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;Ljava/io/File;Z)Z

    move-result p1

    iput-boolean p1, v1, Ldef/bgg;->value:Z

    .line 95
    :cond_0
    new-instance p1, Lcom/mimikko/servant/function/debug/-$$Lambda$a$oSMyeM0CDeoVR4wY1UIFQvU0G1w;

    invoke-direct {p1, p0, v1}, Lcom/mimikko/servant/function/debug/-$$Lambda$a$oSMyeM0CDeoVR4wY1UIFQvU0G1w;-><init>(Landroid/content/Context;Ldef/bgg;)V

    invoke-static {p1}, Ldef/bhp;->F(Ljava/lang/Runnable;)V

    return-void
.end method

.method static a(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;Ljava/io/File;Z)Z
    .locals 8

    .line 142
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    const/4 v4, 0x1

    if-ge v3, v1, :cond_1

    aget-object v5, v0, v3

    .line 143
    invoke-virtual {v5}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v6

    const-string v7, "skins"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_0

    .line 144
    invoke-virtual {v5}, Ljava/io/File;->isDirectory()Z

    move-result v5

    if-eqz v5, :cond_0

    const/4 v0, 0x1

    goto :goto_1

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    .line 150
    :goto_1
    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    if-eqz v0, :cond_2

    .line 152
    invoke-static {p2}, Lcom/mimikko/servant/utils/g;->ki(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto :goto_2

    .line 154
    :cond_2
    invoke-virtual {p3}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    .line 155
    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    .line 154
    invoke-static {v0, v3}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v3, 0x3

    const/4 v5, 0x2

    if-eqz v0, :cond_3

    const/4 p3, 0x4

    .line 156
    new-array p3, p3, [Ljava/lang/String;

    .line 157
    invoke-static {p2}, Lcom/mimikko/servant/utils/g;->ki(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    aput-object p2, p3, v2

    const-string p2, "skins"

    aput-object p2, p3, v4

    aput-object p1, p3, v5

    aput-object p1, p3, v3

    .line 156
    invoke-static {p3}, Ldef/bgw;->e([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto :goto_2

    .line 159
    :cond_3
    new-array v0, v3, [Ljava/lang/String;

    .line 160
    invoke-static {p2}, Lcom/mimikko/servant/utils/g;->ki(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    aput-object p2, v0, v2

    const-string p2, "skins"

    aput-object p2, v0, v4

    aput-object p1, v0, v5

    .line 159
    invoke-static {v0}, Ldef/bgw;->e([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 161
    invoke-virtual {p3}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object p2

    invoke-virtual {p2}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object p2

    invoke-virtual {p2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p2

    .line 162
    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    .line 161
    invoke-static {p2, v0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p2

    if-nez p2, :cond_4

    .line 163
    invoke-virtual {p3}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object p2

    invoke-virtual {p2}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object p2

    invoke-virtual {p2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    :cond_4
    :goto_2
    const-string p2, "FileLoadUtils"

    .line 167
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "copyFiles: src="

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", target="

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {p2, p3}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 169
    :try_start_0
    invoke-static {v1, p1, p4}, Lcom/mimikko/servant/function/debug/a;->f(Ljava/lang/String;Ljava/lang/String;Z)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 174
    invoke-static {p0}, Ldef/bgw;->deleteFile(Ljava/io/File;)Z

    return v4

    :catchall_0
    move-exception p1

    goto :goto_3

    :catch_0
    move-exception p1

    :try_start_1
    const-string p2, "FileLoadUtils"

    const-string p3, "copyFiles: "

    .line 171
    invoke-static {p2, p3, p1}, Ldef/bgl;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 174
    invoke-static {p0}, Ldef/bgw;->deleteFile(Ljava/io/File;)Z

    return v2

    :goto_3
    invoke-static {p0}, Ldef/bgw;->deleteFile(Ljava/io/File;)Z

    .line 175
    throw p1
.end method

.method static ac(Ljava/io/File;)Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            ")",
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;"
        }
    .end annotation

    const-string v0, ".zip"

    const/4 v1, 0x0

    .line 58
    invoke-static {p0, v1, v0}, Lcom/mimikko/servant/function/debug/a;->a(Ljava/io/File;Ljava/util/List;Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method static ad(Ljava/io/File;)Z
    .locals 2

    .line 180
    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p0

    const-class v0, Lcom/mimikko/servant/function/debug/a$a;

    const/4 v1, 0x1

    invoke-static {p0, v0, v1}, Lcom/mimikko/common/utils/g;->b(Ljava/lang/String;Ljava/lang/Class;Z)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/mimikko/servant/function/debug/a$a;

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public static ak(Landroid/content/Context;Ljava/lang/String;)Ljava/util/List;
    .locals 8
    .param p0    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lcom/mimikko/servant/beans/ServantAppearance;",
            ">;"
        }
    .end annotation

    const/4 p0, 0x2

    .line 247
    new-array p0, p0, [Ljava/lang/String;

    invoke-static {p1}, Lcom/mimikko/servant/utils/g;->ki(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    aput-object v0, p0, v1

    const-string v0, "skins"

    const/4 v2, 0x1

    aput-object v0, p0, v2

    invoke-static {p0}, Ldef/bgw;->e([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "FileLoadUtils"

    .line 248
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, " getServantSkinList servantId = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " servantSkins path = "

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 249
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 250
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 251
    invoke-static {v0}, Ldef/bgw;->W(Ljava/io/File;)Z

    move-result p0

    if-nez p0, :cond_0

    return-object p1

    .line 255
    :cond_0
    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p0

    const/4 v0, 0x0

    .line 257
    :goto_0
    array-length v3, p0

    if-ge v0, v3, :cond_4

    .line 258
    aget-object v3, p0, v0

    .line 259
    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v4

    .line 260
    invoke-static {v3}, Ldef/bgw;->W(Ljava/io/File;)Z

    move-result v5

    if-nez v5, :cond_1

    goto/16 :goto_2

    .line 263
    :cond_1
    invoke-virtual {v3}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v3

    const/4 v5, 0x0

    .line 264
    :goto_1
    array-length v6, v3

    if-ge v5, v6, :cond_3

    .line 265
    aget-object v6, v3, v5

    .line 266
    invoke-static {v6}, Ldef/bgw;->W(Ljava/io/File;)Z

    move-result v7

    if-nez v7, :cond_2

    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    .line 269
    :cond_2
    invoke-virtual {v6}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    .line 270
    new-instance v5, Ljava/io/File;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v6, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, ".model.json"

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v5, v6}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 272
    invoke-virtual {v5}, Ljava/io/File;->exists()Z

    move-result v6

    if-eqz v6, :cond_3

    invoke-virtual {v5}, Ljava/io/File;->isFile()Z

    move-result v6

    if-eqz v6, :cond_3

    .line 274
    invoke-virtual {v5}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v5

    const-class v6, Lcom/mimikko/servant/function/debug/c;

    invoke-static {v5, v6, v2}, Lcom/mimikko/common/utils/g;->b(Ljava/lang/String;Ljava/lang/Class;Z)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/mimikko/servant/function/debug/c;

    .line 275
    new-instance v6, Lcom/mimikko/servant/beans/ServantAppearance;

    invoke-direct {v6}, Lcom/mimikko/servant/beans/ServantAppearance;-><init>()V

    .line 276
    invoke-virtual {v6, v4}, Lcom/mimikko/servant/beans/ServantAppearance;->setId(Ljava/lang/String;)V

    .line 277
    invoke-virtual {v5}, Lcom/mimikko/servant/function/debug/c;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v6, v4}, Lcom/mimikko/servant/beans/ServantAppearance;->setDisplayName(Ljava/lang/String;)V

    .line 278
    invoke-virtual {v5}, Lcom/mimikko/servant/function/debug/c;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v6, v4}, Lcom/mimikko/servant/beans/ServantAppearance;->setName(Ljava/lang/String;)V

    .line 279
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 280
    new-instance v7, Lcom/mimikko/servant/beans/ServantColor;

    invoke-direct {v7}, Lcom/mimikko/servant/beans/ServantColor;-><init>()V

    .line 281
    invoke-virtual {v7, v3}, Lcom/mimikko/servant/beans/ServantColor;->setId(Ljava/lang/String;)V

    .line 282
    invoke-virtual {v5}, Lcom/mimikko/servant/function/debug/c;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v7, v3}, Lcom/mimikko/servant/beans/ServantColor;->setDisplayName(Ljava/lang/String;)V

    .line 283
    invoke-interface {v4, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 284
    invoke-virtual {v6, v4}, Lcom/mimikko/servant/beans/ServantAppearance;->setColors(Ljava/util/List;)V

    .line 285
    invoke-interface {p1, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_3
    :goto_2
    add-int/lit8 v0, v0, 0x1

    goto/16 :goto_0

    :cond_4
    return-object p1
.end method

.method static axA()Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;"
        }
    .end annotation

    .line 50
    invoke-static {}, Lcom/mimikko/servant/utils/c;->ayK()Ljava/io/File;

    move-result-object v0

    .line 51
    invoke-static {v0}, Lcom/mimikko/servant/function/debug/a;->ac(Ljava/io/File;)Ljava/util/List;

    move-result-object v0

    .line 52
    new-instance v1, Ljava/io/File;

    invoke-static {}, Ldef/bgw;->asm()Ljava/lang/String;

    move-result-object v2

    const-string v3, "tencent/QQfile_recv"

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v1}, Lcom/mimikko/servant/function/debug/a;->ac(Ljava/io/File;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 53
    new-instance v1, Ljava/io/File;

    invoke-static {}, Ldef/bgw;->asm()Ljava/lang/String;

    move-result-object v2

    const-string v3, "tencent/TIMfile_recv"

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v1}, Lcom/mimikko/servant/function/debug/a;->ac(Ljava/io/File;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    return-object v0
.end method

.method static e(Landroid/content/Context;Ljava/io/File;)V
    .locals 3

    .line 80
    invoke-static {p0}, Lcom/mimikko/mimikkoui/servant_library/utils/b;->fy(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    .line 81
    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ldef/bgw;->hw(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 82
    new-instance v2, Lcom/mimikko/servant/function/debug/-$$Lambda$a$AwkDrIaHyfh6gCv0G_8HKUQDZ6E;

    invoke-direct {v2, p0, p1, v1, v0}, Lcom/mimikko/servant/function/debug/-$$Lambda$a$AwkDrIaHyfh6gCv0G_8HKUQDZ6E;-><init>(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v2}, Ldef/bhp;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method public static f(Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 187
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 188
    new-instance p0, Ljava/io/File;

    invoke-direct {p0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 189
    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 190
    invoke-virtual {p0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object p1

    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result p1

    if-nez p1, :cond_0

    .line 191
    invoke-virtual {p0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object p1

    invoke-static {p1}, Ldef/bgw;->Z(Ljava/io/File;)Z

    .line 193
    :cond_0
    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    .line 194
    new-instance p1, Ljava/io/FileInputStream;

    invoke-direct {p1, v0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 195
    new-instance v0, Ljava/io/FileOutputStream;

    invoke-direct {v0, p0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    if-eqz p2, :cond_1

    .line 197
    invoke-static {p1, v0}, Lcom/mimikko/common/utils/a;->b(Ljava/io/InputStream;Ljava/io/OutputStream;)V

    goto :goto_0

    .line 199
    :cond_1
    invoke-static {p1, v0}, Lcom/mimikko/common/utils/a;->d(Ljava/io/InputStream;Ljava/io/OutputStream;)V

    .line 201
    :goto_0
    invoke-static {p1}, Ldef/bgy;->b(Ljava/io/Closeable;)V

    .line 202
    invoke-static {v0}, Ldef/bgy;->b(Ljava/io/Closeable;)V

    goto :goto_2

    .line 203
    :cond_2
    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result v1

    if-eqz v1, :cond_4

    .line 204
    invoke-static {p0}, Ldef/bgw;->Z(Ljava/io/File;)Z

    .line 205
    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_1
    if-ge v2, v1, :cond_4

    aget-object v3, v0, v2

    .line 206
    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v4

    .line 207
    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v5

    const-string v6, ".model.json"

    invoke-virtual {v5, v6}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_3

    .line 208
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, ".model.json"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 210
    :cond_3
    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    new-instance v5, Ljava/io/File;

    invoke-direct {v5, p1, v4}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 211
    invoke-virtual {v5}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v4

    .line 210
    invoke-static {v3, v4, p2}, Lcom/mimikko/servant/function/debug/a;->f(Ljava/lang/String;Ljava/lang/String;Z)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_4
    :goto_2
    return-void
.end method

.method public static jo(Ljava/lang/String;)Ljava/lang/String;
    .locals 7

    const-string v0, "FileLoadUtils"

    .line 217
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " zip path = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 222
    :try_start_0
    new-instance v1, Ljava/io/FileInputStream;

    invoke-direct {v1, p0}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_0} :catch_5
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_4
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 223
    :try_start_1
    new-instance p0, Ljava/util/zip/ZipInputStream;

    invoke-direct {p0, v1}, Ljava/util/zip/ZipInputStream;-><init>(Ljava/io/InputStream;)V
    :try_end_1
    .catch Ljava/io/FileNotFoundException; {:try_start_1 .. :try_end_1} :catch_3
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_2
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 225
    :cond_0
    :try_start_2
    invoke-virtual {p0}, Ljava/util/zip/ZipInputStream;->getNextEntry()Ljava/util/zip/ZipEntry;

    move-result-object v2

    if-eqz v2, :cond_1

    .line 226
    invoke-virtual {v2}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v2

    const-string v3, "meta.json"

    .line 227
    invoke-static {v2, v3}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 228
    invoke-static {p0}, Lcom/mimikko/common/utils/a;->u(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "FileLoadUtils"

    .line 229
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, " parseMetaJson json = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 230
    const-class v3, Lcom/mimikko/servant/models/ServantEntity;

    invoke-static {v2, v3}, Lcom/mimikko/common/utils/g;->e(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/mimikko/servant/models/ServantEntity;

    .line 231
    invoke-virtual {v2}, Lcom/mimikko/servant/models/ServantEntity;->getId()Ljava/lang/String;

    move-result-object v2
    :try_end_2
    .catch Ljava/io/FileNotFoundException; {:try_start_2 .. :try_end_2} :catch_1
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 239
    invoke-static {v1}, Ldef/bgy;->b(Ljava/io/Closeable;)V

    .line 240
    invoke-static {p0}, Ldef/bgy;->b(Ljava/io/Closeable;)V

    return-object v2

    :catch_0
    move-exception v2

    goto :goto_0

    :catch_1
    move-exception v2

    goto :goto_1

    :catchall_0
    move-exception p0

    move-object v6, v0

    move-object v0, p0

    move-object p0, v6

    goto :goto_3

    :catch_2
    move-exception v2

    move-object p0, v0

    goto :goto_0

    :catch_3
    move-exception v2

    move-object p0, v0

    goto :goto_1

    :catchall_1
    move-exception p0

    move-object v1, v0

    move-object v0, p0

    move-object p0, v1

    goto :goto_3

    :catch_4
    move-exception v2

    move-object p0, v0

    move-object v1, p0

    goto :goto_0

    :catch_5
    move-exception v2

    move-object p0, v0

    move-object v1, p0

    goto :goto_1

    .line 237
    :goto_0
    :try_start_3
    invoke-virtual {v2}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_2

    .line 235
    :goto_1
    invoke-virtual {v2}, Ljava/io/FileNotFoundException;->printStackTrace()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 239
    :cond_1
    :goto_2
    invoke-static {v1}, Ldef/bgy;->b(Ljava/io/Closeable;)V

    .line 240
    invoke-static {p0}, Ldef/bgy;->b(Ljava/io/Closeable;)V

    return-object v0

    :catchall_2
    move-exception v0

    .line 239
    :goto_3
    invoke-static {v1}, Ldef/bgy;->b(Ljava/io/Closeable;)V

    .line 240
    invoke-static {p0}, Ldef/bgy;->b(Ljava/io/Closeable;)V

    .line 241
    throw v0
.end method

.method public static synthetic lambda$AwkDrIaHyfh6gCv0G_8HKUQDZ6E(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/mimikko/servant/function/debug/a;->a(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic lambda$oSMyeM0CDeoVR4wY1UIFQvU0G1w(Landroid/content/Context;Ldef/bgg;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/mimikko/servant/function/debug/a;->a(Landroid/content/Context;Ldef/bgg;)V

    return-void
.end method

.method private static n(Ljava/io/File;Ljava/lang/String;)Z
    .locals 7

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 105
    :try_start_0
    new-instance v2, Ljava/util/zip/ZipInputStream;

    new-instance v3, Ljava/io/FileInputStream;

    invoke-direct {v3, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v2, v3}, Ljava/util/zip/ZipInputStream;-><init>(Ljava/io/InputStream;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 109
    :goto_0
    :try_start_1
    invoke-virtual {v2}, Ljava/util/zip/ZipInputStream;->getNextEntry()Ljava/util/zip/ZipEntry;

    move-result-object p0

    const/4 v1, 0x1

    if-eqz p0, :cond_2

    .line 110
    invoke-virtual {p0}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v3

    const-string v4, "FileLoadUtils"

    .line 111
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "loadSkinZip: szName="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 112
    invoke-virtual {p0}, Ljava/util/zip/ZipEntry;->isDirectory()Z

    move-result p0

    if-eqz p0, :cond_0

    .line 113
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result p0

    sub-int/2addr p0, v1

    invoke-virtual {v3, v0, p0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    .line 114
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, p1, p0}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 115
    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    goto :goto_1

    .line 117
    :cond_0
    new-instance p0, Ljava/io/File;

    invoke-direct {p0, p1, v3}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "FileLoadUtils"

    .line 118
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "loadSkinZip: file path="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 119
    invoke-virtual {p0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_1

    .line 120
    invoke-virtual {p0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    .line 122
    :cond_1
    invoke-virtual {p0}, Ljava/io/File;->createNewFile()Z

    .line 123
    new-instance v1, Ljava/io/FileOutputStream;

    invoke-direct {v1, p0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 124
    invoke-static {v2, v1}, Lcom/mimikko/common/utils/a;->d(Ljava/io/InputStream;Ljava/io/OutputStream;)V

    .line 125
    invoke-static {v1}, Ldef/bgy;->b(Ljava/io/Closeable;)V

    .line 127
    :goto_1
    invoke-virtual {v2}, Ljava/util/zip/ZipInputStream;->closeEntry()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 133
    :cond_2
    invoke-static {v2}, Ldef/bgy;->b(Ljava/io/Closeable;)V

    return v1

    :catchall_0
    move-exception p0

    goto :goto_3

    :catch_0
    move-exception p0

    move-object v1, v2

    goto :goto_2

    :catchall_1
    move-exception p0

    move-object v2, v1

    goto :goto_3

    :catch_1
    move-exception p0

    :goto_2
    :try_start_2
    const-string p1, "FileLoadUtils"

    const-string v2, "unZip: "

    .line 131
    invoke-static {p1, v2, p0}, Ldef/bgl;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 133
    invoke-static {v1}, Ldef/bgy;->b(Ljava/io/Closeable;)V

    return v0

    :goto_3
    invoke-static {v2}, Ldef/bgy;->b(Ljava/io/Closeable;)V

    .line 134
    throw p0
.end method
