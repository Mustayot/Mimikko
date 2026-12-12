.class public final enum Lcom/mimikko/common/config/enums/LoginType;
.super Ljava/lang/Enum;
.source "LoginType.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/mimikko/common/config/enums/LoginType;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum ACCOUNT:Lcom/mimikko/common/config/enums/LoginType;

.field public static final enum EMAIL:Lcom/mimikko/common/config/enums/LoginType;

.field public static final enum MOBILE_PHONE:Lcom/mimikko/common/config/enums/LoginType;

.field public static final enum QQ:Lcom/mimikko/common/config/enums/LoginType;

.field public static final enum WEIXIN:Lcom/mimikko/common/config/enums/LoginType;

.field private static final synthetic bJJ:[Lcom/mimikko/common/config/enums/LoginType;


# direct methods
.method static constructor <clinit>()V
    .locals 7

    .line 8
    new-instance v0, Lcom/mimikko/common/config/enums/LoginType;

    const-string v1, "ACCOUNT"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/mimikko/common/config/enums/LoginType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/mimikko/common/config/enums/LoginType;->ACCOUNT:Lcom/mimikko/common/config/enums/LoginType;

    .line 9
    new-instance v0, Lcom/mimikko/common/config/enums/LoginType;

    const-string v1, "MOBILE_PHONE"

    const/4 v3, 0x1

    invoke-direct {v0, v1, v3}, Lcom/mimikko/common/config/enums/LoginType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/mimikko/common/config/enums/LoginType;->MOBILE_PHONE:Lcom/mimikko/common/config/enums/LoginType;

    .line 10
    new-instance v0, Lcom/mimikko/common/config/enums/LoginType;

    const-string v1, "EMAIL"

    const/4 v4, 0x2

    invoke-direct {v0, v1, v4}, Lcom/mimikko/common/config/enums/LoginType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/mimikko/common/config/enums/LoginType;->EMAIL:Lcom/mimikko/common/config/enums/LoginType;

    .line 11
    new-instance v0, Lcom/mimikko/common/config/enums/LoginType;

    const-string v1, "QQ"

    const/4 v5, 0x3

    invoke-direct {v0, v1, v5}, Lcom/mimikko/common/config/enums/LoginType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/mimikko/common/config/enums/LoginType;->QQ:Lcom/mimikko/common/config/enums/LoginType;

    .line 12
    new-instance v0, Lcom/mimikko/common/config/enums/LoginType;

    const-string v1, "WEIXIN"

    const/4 v6, 0x4

    invoke-direct {v0, v1, v6}, Lcom/mimikko/common/config/enums/LoginType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/mimikko/common/config/enums/LoginType;->WEIXIN:Lcom/mimikko/common/config/enums/LoginType;

    const/4 v0, 0x5

    .line 7
    new-array v0, v0, [Lcom/mimikko/common/config/enums/LoginType;

    sget-object v1, Lcom/mimikko/common/config/enums/LoginType;->ACCOUNT:Lcom/mimikko/common/config/enums/LoginType;

    aput-object v1, v0, v2

    sget-object v1, Lcom/mimikko/common/config/enums/LoginType;->MOBILE_PHONE:Lcom/mimikko/common/config/enums/LoginType;

    aput-object v1, v0, v3

    sget-object v1, Lcom/mimikko/common/config/enums/LoginType;->EMAIL:Lcom/mimikko/common/config/enums/LoginType;

    aput-object v1, v0, v4

    sget-object v1, Lcom/mimikko/common/config/enums/LoginType;->QQ:Lcom/mimikko/common/config/enums/LoginType;

    aput-object v1, v0, v5

    sget-object v1, Lcom/mimikko/common/config/enums/LoginType;->WEIXIN:Lcom/mimikko/common/config/enums/LoginType;

    aput-object v1, v0, v6

    sput-object v0, Lcom/mimikko/common/config/enums/LoginType;->bJJ:[Lcom/mimikko/common/config/enums/LoginType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 7
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/mimikko/common/config/enums/LoginType;
    .locals 1

    .line 7
    const-class v0, Lcom/mimikko/common/config/enums/LoginType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/mimikko/common/config/enums/LoginType;

    return-object p0
.end method

.method public static values()[Lcom/mimikko/common/config/enums/LoginType;
    .locals 1

    .line 7
    sget-object v0, Lcom/mimikko/common/config/enums/LoginType;->bJJ:[Lcom/mimikko/common/config/enums/LoginType;

    invoke-virtual {v0}, [Lcom/mimikko/common/config/enums/LoginType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/mimikko/common/config/enums/LoginType;

    return-object v0
.end method
