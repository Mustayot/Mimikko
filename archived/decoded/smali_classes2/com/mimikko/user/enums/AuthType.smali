.class public final enum Lcom/mimikko/user/enums/AuthType;
.super Ljava/lang/Enum;
.source "AuthType.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/mimikko/user/enums/AuthType;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum QQ:Lcom/mimikko/user/enums/AuthType;

.field public static final enum WEIBO:Lcom/mimikko/user/enums/AuthType;

.field public static final enum WEIXIN:Lcom/mimikko/user/enums/AuthType;

.field private static final synthetic dlQ:[Lcom/mimikko/user/enums/AuthType;


# instance fields
.field private typeName:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 6

    .line 8
    new-instance v0, Lcom/mimikko/user/enums/AuthType;

    const-string v1, "QQ"

    const-string v2, "TypeOfQQ"

    const/4 v3, 0x0

    invoke-direct {v0, v1, v3, v2}, Lcom/mimikko/user/enums/AuthType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/mimikko/user/enums/AuthType;->QQ:Lcom/mimikko/user/enums/AuthType;

    .line 9
    new-instance v0, Lcom/mimikko/user/enums/AuthType;

    const-string v1, "WEIXIN"

    const-string v2, "TypeOfWeChat"

    const/4 v4, 0x1

    invoke-direct {v0, v1, v4, v2}, Lcom/mimikko/user/enums/AuthType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/mimikko/user/enums/AuthType;->WEIXIN:Lcom/mimikko/user/enums/AuthType;

    .line 10
    new-instance v0, Lcom/mimikko/user/enums/AuthType;

    const-string v1, "WEIBO"

    const-string v2, "TypeOfWeibo"

    const/4 v5, 0x2

    invoke-direct {v0, v1, v5, v2}, Lcom/mimikko/user/enums/AuthType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/mimikko/user/enums/AuthType;->WEIBO:Lcom/mimikko/user/enums/AuthType;

    const/4 v0, 0x3

    .line 7
    new-array v0, v0, [Lcom/mimikko/user/enums/AuthType;

    sget-object v1, Lcom/mimikko/user/enums/AuthType;->QQ:Lcom/mimikko/user/enums/AuthType;

    aput-object v1, v0, v3

    sget-object v1, Lcom/mimikko/user/enums/AuthType;->WEIXIN:Lcom/mimikko/user/enums/AuthType;

    aput-object v1, v0, v4

    sget-object v1, Lcom/mimikko/user/enums/AuthType;->WEIBO:Lcom/mimikko/user/enums/AuthType;

    aput-object v1, v0, v5

    sput-object v0, Lcom/mimikko/user/enums/AuthType;->dlQ:[Lcom/mimikko/user/enums/AuthType;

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

    .line 14
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 15
    iput-object p3, p0, Lcom/mimikko/user/enums/AuthType;->typeName:Ljava/lang/String;

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/mimikko/user/enums/AuthType;
    .locals 1

    .line 7
    const-class v0, Lcom/mimikko/user/enums/AuthType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/mimikko/user/enums/AuthType;

    return-object p0
.end method

.method public static values()[Lcom/mimikko/user/enums/AuthType;
    .locals 1

    .line 7
    sget-object v0, Lcom/mimikko/user/enums/AuthType;->dlQ:[Lcom/mimikko/user/enums/AuthType;

    invoke-virtual {v0}, [Lcom/mimikko/user/enums/AuthType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/mimikko/user/enums/AuthType;

    return-object v0
.end method


# virtual methods
.method public getTypeName()Ljava/lang/String;
    .locals 1

    .line 19
    iget-object v0, p0, Lcom/mimikko/user/enums/AuthType;->typeName:Ljava/lang/String;

    return-object v0
.end method
