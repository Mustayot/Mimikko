.class public Lcom/mimikko/servant/utils/c;
.super Ljava/lang/Object;
.source "FileHelper.java"


# static fields
.field public static final djU:Ljava/lang/String; = "mimikko"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static ayJ()Ljava/lang/String;
    .locals 3

    const/4 v0, 0x2

    .line 12
    new-array v0, v0, [Ljava/lang/String;

    invoke-static {}, Ldef/bgw;->asm()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const-string v1, "mimikko/download"

    const/4 v2, 0x1

    aput-object v1, v0, v2

    invoke-static {v0}, Ldef/bgw;->e([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static ayK()Ljava/io/File;
    .locals 4

    .line 17
    new-instance v0, Ljava/io/File;

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/String;

    invoke-static {}, Ldef/bgw;->asm()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const-string v2, "mimikko"

    const/4 v3, 0x1

    aput-object v2, v1, v3

    invoke-static {v1}, Ldef/bgw;->e([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 18
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_0

    .line 19
    invoke-virtual {v0}, Ljava/io/File;->mkdir()Z

    :cond_0
    return-object v0
.end method
