.class public final enum Lcom/mimikko/common/config/enums/Language;
.super Ljava/lang/Enum;
.source "Language.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/mimikko/common/config/enums/Language;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum CHINESE:Lcom/mimikko/common/config/enums/Language;

.field public static final enum JAPANESE:Lcom/mimikko/common/config/enums/Language;

.field private static final synthetic bJI:[Lcom/mimikko/common/config/enums/Language;


# instance fields
.field private displayName:Ljava/lang/String;

.field private tag:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 6

    .line 9
    new-instance v0, Lcom/mimikko/common/config/enums/Language;

    const-string v1, "CHINESE"

    const-string v2, "zh-CN"

    const-string v3, "\u4e2d\u6587"

    const/4 v4, 0x0

    invoke-direct {v0, v1, v4, v2, v3}, Lcom/mimikko/common/config/enums/Language;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/mimikko/common/config/enums/Language;->CHINESE:Lcom/mimikko/common/config/enums/Language;

    .line 10
    new-instance v0, Lcom/mimikko/common/config/enums/Language;

    const-string v1, "JAPANESE"

    const-string v2, "ja-JP"

    const-string v3, "\u65e5\u672c\u8bed"

    const/4 v5, 0x1

    invoke-direct {v0, v1, v5, v2, v3}, Lcom/mimikko/common/config/enums/Language;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/mimikko/common/config/enums/Language;->JAPANESE:Lcom/mimikko/common/config/enums/Language;

    const/4 v0, 0x2

    .line 8
    new-array v0, v0, [Lcom/mimikko/common/config/enums/Language;

    sget-object v1, Lcom/mimikko/common/config/enums/Language;->CHINESE:Lcom/mimikko/common/config/enums/Language;

    aput-object v1, v0, v4

    sget-object v1, Lcom/mimikko/common/config/enums/Language;->JAPANESE:Lcom/mimikko/common/config/enums/Language;

    aput-object v1, v0, v5

    sput-object v0, Lcom/mimikko/common/config/enums/Language;->bJI:[Lcom/mimikko/common/config/enums/Language;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 24
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 25
    iput-object p3, p0, Lcom/mimikko/common/config/enums/Language;->tag:Ljava/lang/String;

    .line 26
    iput-object p4, p0, Lcom/mimikko/common/config/enums/Language;->displayName:Ljava/lang/String;

    return-void
.end method

.method public static from(Ljava/lang/String;)Lcom/mimikko/common/config/enums/Language;
    .locals 5

    .line 16
    invoke-static {}, Lcom/mimikko/common/config/enums/Language;->values()[Lcom/mimikko/common/config/enums/Language;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    .line 17
    invoke-virtual {v3}, Lcom/mimikko/common/config/enums/Language;->getTag()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    return-object v3

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public static indexOf(Lcom/mimikko/common/config/enums/Language;)I
    .locals 4
    .param p0    # Lcom/mimikko/common/config/enums/Language;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 38
    invoke-static {}, Lcom/mimikko/common/config/enums/Language;->values()[Lcom/mimikko/common/config/enums/Language;

    move-result-object v0

    .line 39
    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    .line 41
    aget-object v3, v0, v2

    if-ne p0, v3, :cond_0

    return v2

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return v1
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/mimikko/common/config/enums/Language;
    .locals 1

    .line 8
    const-class v0, Lcom/mimikko/common/config/enums/Language;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/mimikko/common/config/enums/Language;

    return-object p0
.end method

.method public static values()[Lcom/mimikko/common/config/enums/Language;
    .locals 1

    .line 8
    sget-object v0, Lcom/mimikko/common/config/enums/Language;->bJI:[Lcom/mimikko/common/config/enums/Language;

    invoke-virtual {v0}, [Lcom/mimikko/common/config/enums/Language;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/mimikko/common/config/enums/Language;

    return-object v0
.end method


# virtual methods
.method public getDisplayName()Ljava/lang/String;
    .locals 1

    .line 34
    iget-object v0, p0, Lcom/mimikko/common/config/enums/Language;->displayName:Ljava/lang/String;

    return-object v0
.end method

.method public getTag()Ljava/lang/String;
    .locals 1

    .line 30
    iget-object v0, p0, Lcom/mimikko/common/config/enums/Language;->tag:Ljava/lang/String;

    return-object v0
.end method
