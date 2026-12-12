.class public final enum Lcom/mimikko/user/enums/VerifyType;
.super Ljava/lang/Enum;
.source "VerifyType.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/mimikko/user/enums/VerifyType;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum EMAIL:Lcom/mimikko/user/enums/VerifyType;

.field public static final enum PHONE:Lcom/mimikko/user/enums/VerifyType;

.field private static final synthetic dlS:[Lcom/mimikko/user/enums/VerifyType;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 8
    new-instance v0, Lcom/mimikko/user/enums/VerifyType;

    const-string v1, "PHONE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/mimikko/user/enums/VerifyType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/mimikko/user/enums/VerifyType;->PHONE:Lcom/mimikko/user/enums/VerifyType;

    new-instance v0, Lcom/mimikko/user/enums/VerifyType;

    const-string v1, "EMAIL"

    const/4 v3, 0x1

    invoke-direct {v0, v1, v3}, Lcom/mimikko/user/enums/VerifyType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/mimikko/user/enums/VerifyType;->EMAIL:Lcom/mimikko/user/enums/VerifyType;

    const/4 v0, 0x2

    .line 7
    new-array v0, v0, [Lcom/mimikko/user/enums/VerifyType;

    sget-object v1, Lcom/mimikko/user/enums/VerifyType;->PHONE:Lcom/mimikko/user/enums/VerifyType;

    aput-object v1, v0, v2

    sget-object v1, Lcom/mimikko/user/enums/VerifyType;->EMAIL:Lcom/mimikko/user/enums/VerifyType;

    aput-object v1, v0, v3

    sput-object v0, Lcom/mimikko/user/enums/VerifyType;->dlS:[Lcom/mimikko/user/enums/VerifyType;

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

.method public static valueOf(Ljava/lang/String;)Lcom/mimikko/user/enums/VerifyType;
    .locals 1

    .line 7
    const-class v0, Lcom/mimikko/user/enums/VerifyType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/mimikko/user/enums/VerifyType;

    return-object p0
.end method

.method public static values()[Lcom/mimikko/user/enums/VerifyType;
    .locals 1

    .line 7
    sget-object v0, Lcom/mimikko/user/enums/VerifyType;->dlS:[Lcom/mimikko/user/enums/VerifyType;

    invoke-virtual {v0}, [Lcom/mimikko/user/enums/VerifyType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/mimikko/user/enums/VerifyType;

    return-object v0
.end method
