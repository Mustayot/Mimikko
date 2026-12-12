.class final enum Lcom/mimikko/mimikkoui/servant_library/utils/PullXmlUtils$TypeEnum;
.super Ljava/lang/Enum;
.source "PullXmlUtils.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/mimikkoui/servant_library/utils/PullXmlUtils;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4018
    name = "TypeEnum"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/mimikko/mimikkoui/servant_library/utils/PullXmlUtils$TypeEnum;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum BOOLEAN:Lcom/mimikko/mimikkoui/servant_library/utils/PullXmlUtils$TypeEnum;

.field public static final enum BYTE:Lcom/mimikko/mimikkoui/servant_library/utils/PullXmlUtils$TypeEnum;

.field public static final enum CHAR:Lcom/mimikko/mimikkoui/servant_library/utils/PullXmlUtils$TypeEnum;

.field public static final enum DOUBLE:Lcom/mimikko/mimikkoui/servant_library/utils/PullXmlUtils$TypeEnum;

.field public static final enum EMPTY:Lcom/mimikko/mimikkoui/servant_library/utils/PullXmlUtils$TypeEnum;

.field public static final enum FLOAT:Lcom/mimikko/mimikkoui/servant_library/utils/PullXmlUtils$TypeEnum;

.field public static final enum INT:Lcom/mimikko/mimikkoui/servant_library/utils/PullXmlUtils$TypeEnum;

.field public static final enum LONG:Lcom/mimikko/mimikkoui/servant_library/utils/PullXmlUtils$TypeEnum;

.field public static final enum SHORT:Lcom/mimikko/mimikkoui/servant_library/utils/PullXmlUtils$TypeEnum;

.field public static final enum STRING:Lcom/mimikko/mimikkoui/servant_library/utils/PullXmlUtils$TypeEnum;

.field private static final synthetic cOv:[Lcom/mimikko/mimikkoui/servant_library/utils/PullXmlUtils$TypeEnum;


# instance fields
.field private cls:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 13

    .line 47
    new-instance v0, Lcom/mimikko/mimikkoui/servant_library/utils/PullXmlUtils$TypeEnum;

    const-string v1, "BOOLEAN"

    const-string v2, "boolean"

    const/4 v3, 0x0

    invoke-direct {v0, v1, v3, v2}, Lcom/mimikko/mimikkoui/servant_library/utils/PullXmlUtils$TypeEnum;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/mimikko/mimikkoui/servant_library/utils/PullXmlUtils$TypeEnum;->BOOLEAN:Lcom/mimikko/mimikkoui/servant_library/utils/PullXmlUtils$TypeEnum;

    .line 48
    new-instance v0, Lcom/mimikko/mimikkoui/servant_library/utils/PullXmlUtils$TypeEnum;

    const-string v1, "BYTE"

    const-string v2, "Byte"

    const/4 v4, 0x1

    invoke-direct {v0, v1, v4, v2}, Lcom/mimikko/mimikkoui/servant_library/utils/PullXmlUtils$TypeEnum;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/mimikko/mimikkoui/servant_library/utils/PullXmlUtils$TypeEnum;->BYTE:Lcom/mimikko/mimikkoui/servant_library/utils/PullXmlUtils$TypeEnum;

    .line 49
    new-instance v0, Lcom/mimikko/mimikkoui/servant_library/utils/PullXmlUtils$TypeEnum;

    const-string v1, "CHAR"

    const-string v2, "char"

    const/4 v5, 0x2

    invoke-direct {v0, v1, v5, v2}, Lcom/mimikko/mimikkoui/servant_library/utils/PullXmlUtils$TypeEnum;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/mimikko/mimikkoui/servant_library/utils/PullXmlUtils$TypeEnum;->CHAR:Lcom/mimikko/mimikkoui/servant_library/utils/PullXmlUtils$TypeEnum;

    .line 50
    new-instance v0, Lcom/mimikko/mimikkoui/servant_library/utils/PullXmlUtils$TypeEnum;

    const-string v1, "DOUBLE"

    const-string v2, "double"

    const/4 v6, 0x3

    invoke-direct {v0, v1, v6, v2}, Lcom/mimikko/mimikkoui/servant_library/utils/PullXmlUtils$TypeEnum;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/mimikko/mimikkoui/servant_library/utils/PullXmlUtils$TypeEnum;->DOUBLE:Lcom/mimikko/mimikkoui/servant_library/utils/PullXmlUtils$TypeEnum;

    .line 51
    new-instance v0, Lcom/mimikko/mimikkoui/servant_library/utils/PullXmlUtils$TypeEnum;

    const-string v1, "SHORT"

    const-string v2, "short"

    const/4 v7, 0x4

    invoke-direct {v0, v1, v7, v2}, Lcom/mimikko/mimikkoui/servant_library/utils/PullXmlUtils$TypeEnum;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/mimikko/mimikkoui/servant_library/utils/PullXmlUtils$TypeEnum;->SHORT:Lcom/mimikko/mimikkoui/servant_library/utils/PullXmlUtils$TypeEnum;

    .line 52
    new-instance v0, Lcom/mimikko/mimikkoui/servant_library/utils/PullXmlUtils$TypeEnum;

    const-string v1, "FLOAT"

    const-string v2, "float"

    const/4 v8, 0x5

    invoke-direct {v0, v1, v8, v2}, Lcom/mimikko/mimikkoui/servant_library/utils/PullXmlUtils$TypeEnum;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/mimikko/mimikkoui/servant_library/utils/PullXmlUtils$TypeEnum;->FLOAT:Lcom/mimikko/mimikkoui/servant_library/utils/PullXmlUtils$TypeEnum;

    .line 53
    new-instance v0, Lcom/mimikko/mimikkoui/servant_library/utils/PullXmlUtils$TypeEnum;

    const-string v1, "INT"

    const-string v2, "int"

    const/4 v9, 0x6

    invoke-direct {v0, v1, v9, v2}, Lcom/mimikko/mimikkoui/servant_library/utils/PullXmlUtils$TypeEnum;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/mimikko/mimikkoui/servant_library/utils/PullXmlUtils$TypeEnum;->INT:Lcom/mimikko/mimikkoui/servant_library/utils/PullXmlUtils$TypeEnum;

    .line 54
    new-instance v0, Lcom/mimikko/mimikkoui/servant_library/utils/PullXmlUtils$TypeEnum;

    const-string v1, "LONG"

    const-string v2, "long"

    const/4 v10, 0x7

    invoke-direct {v0, v1, v10, v2}, Lcom/mimikko/mimikkoui/servant_library/utils/PullXmlUtils$TypeEnum;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/mimikko/mimikkoui/servant_library/utils/PullXmlUtils$TypeEnum;->LONG:Lcom/mimikko/mimikkoui/servant_library/utils/PullXmlUtils$TypeEnum;

    .line 55
    new-instance v0, Lcom/mimikko/mimikkoui/servant_library/utils/PullXmlUtils$TypeEnum;

    const-string v1, "STRING"

    const-string v2, "String"

    const/16 v11, 0x8

    invoke-direct {v0, v1, v11, v2}, Lcom/mimikko/mimikkoui/servant_library/utils/PullXmlUtils$TypeEnum;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/mimikko/mimikkoui/servant_library/utils/PullXmlUtils$TypeEnum;->STRING:Lcom/mimikko/mimikkoui/servant_library/utils/PullXmlUtils$TypeEnum;

    .line 56
    new-instance v0, Lcom/mimikko/mimikkoui/servant_library/utils/PullXmlUtils$TypeEnum;

    const-string v1, "EMPTY"

    const-string v2, "Object"

    const/16 v12, 0x9

    invoke-direct {v0, v1, v12, v2}, Lcom/mimikko/mimikkoui/servant_library/utils/PullXmlUtils$TypeEnum;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/mimikko/mimikkoui/servant_library/utils/PullXmlUtils$TypeEnum;->EMPTY:Lcom/mimikko/mimikkoui/servant_library/utils/PullXmlUtils$TypeEnum;

    const/16 v0, 0xa

    .line 46
    new-array v0, v0, [Lcom/mimikko/mimikkoui/servant_library/utils/PullXmlUtils$TypeEnum;

    sget-object v1, Lcom/mimikko/mimikkoui/servant_library/utils/PullXmlUtils$TypeEnum;->BOOLEAN:Lcom/mimikko/mimikkoui/servant_library/utils/PullXmlUtils$TypeEnum;

    aput-object v1, v0, v3

    sget-object v1, Lcom/mimikko/mimikkoui/servant_library/utils/PullXmlUtils$TypeEnum;->BYTE:Lcom/mimikko/mimikkoui/servant_library/utils/PullXmlUtils$TypeEnum;

    aput-object v1, v0, v4

    sget-object v1, Lcom/mimikko/mimikkoui/servant_library/utils/PullXmlUtils$TypeEnum;->CHAR:Lcom/mimikko/mimikkoui/servant_library/utils/PullXmlUtils$TypeEnum;

    aput-object v1, v0, v5

    sget-object v1, Lcom/mimikko/mimikkoui/servant_library/utils/PullXmlUtils$TypeEnum;->DOUBLE:Lcom/mimikko/mimikkoui/servant_library/utils/PullXmlUtils$TypeEnum;

    aput-object v1, v0, v6

    sget-object v1, Lcom/mimikko/mimikkoui/servant_library/utils/PullXmlUtils$TypeEnum;->SHORT:Lcom/mimikko/mimikkoui/servant_library/utils/PullXmlUtils$TypeEnum;

    aput-object v1, v0, v7

    sget-object v1, Lcom/mimikko/mimikkoui/servant_library/utils/PullXmlUtils$TypeEnum;->FLOAT:Lcom/mimikko/mimikkoui/servant_library/utils/PullXmlUtils$TypeEnum;

    aput-object v1, v0, v8

    sget-object v1, Lcom/mimikko/mimikkoui/servant_library/utils/PullXmlUtils$TypeEnum;->INT:Lcom/mimikko/mimikkoui/servant_library/utils/PullXmlUtils$TypeEnum;

    aput-object v1, v0, v9

    sget-object v1, Lcom/mimikko/mimikkoui/servant_library/utils/PullXmlUtils$TypeEnum;->LONG:Lcom/mimikko/mimikkoui/servant_library/utils/PullXmlUtils$TypeEnum;

    aput-object v1, v0, v10

    sget-object v1, Lcom/mimikko/mimikkoui/servant_library/utils/PullXmlUtils$TypeEnum;->STRING:Lcom/mimikko/mimikkoui/servant_library/utils/PullXmlUtils$TypeEnum;

    aput-object v1, v0, v11

    sget-object v1, Lcom/mimikko/mimikkoui/servant_library/utils/PullXmlUtils$TypeEnum;->EMPTY:Lcom/mimikko/mimikkoui/servant_library/utils/PullXmlUtils$TypeEnum;

    aput-object v1, v0, v12

    sput-object v0, Lcom/mimikko/mimikkoui/servant_library/utils/PullXmlUtils$TypeEnum;->cOv:[Lcom/mimikko/mimikkoui/servant_library/utils/PullXmlUtils$TypeEnum;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;ILjava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 60
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 61
    iput-object p3, p0, Lcom/mimikko/mimikkoui/servant_library/utils/PullXmlUtils$TypeEnum;->cls:Ljava/lang/String;

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/mimikko/mimikkoui/servant_library/utils/PullXmlUtils$TypeEnum;
    .locals 1

    .line 46
    const-class v0, Lcom/mimikko/mimikkoui/servant_library/utils/PullXmlUtils$TypeEnum;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/mimikko/mimikkoui/servant_library/utils/PullXmlUtils$TypeEnum;

    return-object p0
.end method

.method public static valueOfTE(Ljava/lang/String;)Lcom/mimikko/mimikkoui/servant_library/utils/PullXmlUtils$TypeEnum;
    .locals 5

    .line 65
    invoke-static {}, Lcom/mimikko/mimikkoui/servant_library/utils/PullXmlUtils$TypeEnum;->values()[Lcom/mimikko/mimikkoui/servant_library/utils/PullXmlUtils$TypeEnum;

    move-result-object v0

    .line 66
    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    .line 67
    invoke-virtual {v3}, Lcom/mimikko/mimikkoui/servant_library/utils/PullXmlUtils$TypeEnum;->getCls()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    return-object v3

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 71
    :cond_1
    sget-object p0, Lcom/mimikko/mimikkoui/servant_library/utils/PullXmlUtils$TypeEnum;->EMPTY:Lcom/mimikko/mimikkoui/servant_library/utils/PullXmlUtils$TypeEnum;

    return-object p0
.end method

.method public static values()[Lcom/mimikko/mimikkoui/servant_library/utils/PullXmlUtils$TypeEnum;
    .locals 1

    .line 46
    sget-object v0, Lcom/mimikko/mimikkoui/servant_library/utils/PullXmlUtils$TypeEnum;->cOv:[Lcom/mimikko/mimikkoui/servant_library/utils/PullXmlUtils$TypeEnum;

    invoke-virtual {v0}, [Lcom/mimikko/mimikkoui/servant_library/utils/PullXmlUtils$TypeEnum;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/mimikko/mimikkoui/servant_library/utils/PullXmlUtils$TypeEnum;

    return-object v0
.end method


# virtual methods
.method public getCls()Ljava/lang/String;
    .locals 1

    .line 75
    iget-object v0, p0, Lcom/mimikko/mimikkoui/servant_library/utils/PullXmlUtils$TypeEnum;->cls:Ljava/lang/String;

    return-object v0
.end method

.method public setCls(Ljava/lang/String;)V
    .locals 0

    .line 79
    iput-object p1, p0, Lcom/mimikko/mimikkoui/servant_library/utils/PullXmlUtils$TypeEnum;->cls:Ljava/lang/String;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .line 84
    iget-object v0, p0, Lcom/mimikko/mimikkoui/servant_library/utils/PullXmlUtils$TypeEnum;->cls:Ljava/lang/String;

    return-object v0
.end method
