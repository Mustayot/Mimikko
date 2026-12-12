.class final enum Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity$ResultState;
.super Ljava/lang/Enum;
.source "WebShopActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x401a
    name = "ResultState"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity$ResultState;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum cancel:Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity$ResultState;

.field private static final synthetic cfg:[Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity$ResultState;

.field public static final enum fail:Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity$ResultState;

.field public static final enum invalid:Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity$ResultState;

.field public static final enum success:Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity$ResultState;

.field public static final enum unknown:Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity$ResultState;


# instance fields
.field private type:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 8

    .line 58
    new-instance v0, Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity$ResultState;

    const-string v1, "success"

    const-string v2, "success"

    const/4 v3, 0x0

    invoke-direct {v0, v1, v3, v2}, Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity$ResultState;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity$ResultState;->success:Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity$ResultState;

    new-instance v0, Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity$ResultState;

    const-string v1, "fail"

    const-string v2, "fail"

    const/4 v4, 0x1

    invoke-direct {v0, v1, v4, v2}, Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity$ResultState;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity$ResultState;->fail:Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity$ResultState;

    new-instance v0, Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity$ResultState;

    const-string v1, "cancel"

    const-string v2, "cancel"

    const/4 v5, 0x2

    invoke-direct {v0, v1, v5, v2}, Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity$ResultState;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity$ResultState;->cancel:Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity$ResultState;

    new-instance v0, Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity$ResultState;

    const-string v1, "invalid"

    const-string v2, "invalid"

    const/4 v6, 0x3

    invoke-direct {v0, v1, v6, v2}, Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity$ResultState;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity$ResultState;->invalid:Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity$ResultState;

    new-instance v0, Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity$ResultState;

    const-string v1, "unknown"

    const-string v2, "unknown"

    const/4 v7, 0x4

    invoke-direct {v0, v1, v7, v2}, Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity$ResultState;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity$ResultState;->unknown:Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity$ResultState;

    const/4 v0, 0x5

    .line 57
    new-array v0, v0, [Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity$ResultState;

    sget-object v1, Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity$ResultState;->success:Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity$ResultState;

    aput-object v1, v0, v3

    sget-object v1, Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity$ResultState;->fail:Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity$ResultState;

    aput-object v1, v0, v4

    sget-object v1, Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity$ResultState;->cancel:Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity$ResultState;

    aput-object v1, v0, v5

    sget-object v1, Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity$ResultState;->invalid:Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity$ResultState;

    aput-object v1, v0, v6

    sget-object v1, Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity$ResultState;->unknown:Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity$ResultState;

    aput-object v1, v0, v7

    sput-object v0, Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity$ResultState;->cfg:[Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity$ResultState;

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

    .line 61
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 62
    iput-object p3, p0, Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity$ResultState;->type:Ljava/lang/String;

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity$ResultState;
    .locals 1

    .line 57
    const-class v0, Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity$ResultState;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity$ResultState;

    return-object p0
.end method

.method public static values()[Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity$ResultState;
    .locals 1

    .line 57
    sget-object v0, Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity$ResultState;->cfg:[Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity$ResultState;

    invoke-virtual {v0}, [Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity$ResultState;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity$ResultState;

    return-object v0
.end method


# virtual methods
.method public getType()Ljava/lang/String;
    .locals 1

    .line 66
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_store/ui/WebShopActivity$ResultState;->type:Ljava/lang/String;

    return-object v0
.end method
