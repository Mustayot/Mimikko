.class public final enum Lcom/mimikko/common/config/enums/Docks;
.super Ljava/lang/Enum;
.source "Docks.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/mimikko/common/config/enums/Docks;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum DOCK_1:Lcom/mimikko/common/config/enums/Docks;

.field public static final enum DOCK_2:Lcom/mimikko/common/config/enums/Docks;

.field public static final enum DOCK_3:Lcom/mimikko/common/config/enums/Docks;

.field public static final enum DOCK_DEF:Lcom/mimikko/common/config/enums/Docks;

.field private static final synthetic bJH:[Lcom/mimikko/common/config/enums/Docks;


# instance fields
.field private resId:I

.field private type:I


# direct methods
.method static constructor <clinit>()V
    .locals 8

    .line 12
    new-instance v0, Lcom/mimikko/common/config/enums/Docks;

    const-string v1, "DOCK_DEF"

    sget v2, Lcom/mimikko/common/c$h;->ic_dock_default:I

    const/4 v3, 0x0

    invoke-direct {v0, v1, v3, v3, v2}, Lcom/mimikko/common/config/enums/Docks;-><init>(Ljava/lang/String;III)V

    sput-object v0, Lcom/mimikko/common/config/enums/Docks;->DOCK_DEF:Lcom/mimikko/common/config/enums/Docks;

    .line 13
    new-instance v0, Lcom/mimikko/common/config/enums/Docks;

    const-string v1, "DOCK_1"

    sget v2, Lcom/mimikko/common/c$h;->ic_dock_1:I

    const/4 v4, 0x1

    invoke-direct {v0, v1, v4, v4, v2}, Lcom/mimikko/common/config/enums/Docks;-><init>(Ljava/lang/String;III)V

    sput-object v0, Lcom/mimikko/common/config/enums/Docks;->DOCK_1:Lcom/mimikko/common/config/enums/Docks;

    .line 14
    new-instance v0, Lcom/mimikko/common/config/enums/Docks;

    const-string v1, "DOCK_2"

    sget v2, Lcom/mimikko/common/c$h;->ic_dock_2:I

    const/4 v5, 0x2

    invoke-direct {v0, v1, v5, v5, v2}, Lcom/mimikko/common/config/enums/Docks;-><init>(Ljava/lang/String;III)V

    sput-object v0, Lcom/mimikko/common/config/enums/Docks;->DOCK_2:Lcom/mimikko/common/config/enums/Docks;

    .line 15
    new-instance v0, Lcom/mimikko/common/config/enums/Docks;

    const-string v1, "DOCK_3"

    sget v2, Lcom/mimikko/common/c$h;->ic_dock_3:I

    const/4 v6, 0x4

    const/4 v7, 0x3

    invoke-direct {v0, v1, v7, v6, v2}, Lcom/mimikko/common/config/enums/Docks;-><init>(Ljava/lang/String;III)V

    sput-object v0, Lcom/mimikko/common/config/enums/Docks;->DOCK_3:Lcom/mimikko/common/config/enums/Docks;

    .line 11
    new-array v0, v6, [Lcom/mimikko/common/config/enums/Docks;

    sget-object v1, Lcom/mimikko/common/config/enums/Docks;->DOCK_DEF:Lcom/mimikko/common/config/enums/Docks;

    aput-object v1, v0, v3

    sget-object v1, Lcom/mimikko/common/config/enums/Docks;->DOCK_1:Lcom/mimikko/common/config/enums/Docks;

    aput-object v1, v0, v4

    sget-object v1, Lcom/mimikko/common/config/enums/Docks;->DOCK_2:Lcom/mimikko/common/config/enums/Docks;

    aput-object v1, v0, v5

    sget-object v1, Lcom/mimikko/common/config/enums/Docks;->DOCK_3:Lcom/mimikko/common/config/enums/Docks;

    aput-object v1, v0, v7

    sput-object v0, Lcom/mimikko/common/config/enums/Docks;->bJH:[Lcom/mimikko/common/config/enums/Docks;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;III)V
    .locals 0
    .param p4    # I
        .annotation build Landroid/support/annotation/DrawableRes;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II)V"
        }
    .end annotation

    .line 17
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 18
    iput p3, p0, Lcom/mimikko/common/config/enums/Docks;->type:I

    .line 19
    iput p4, p0, Lcom/mimikko/common/config/enums/Docks;->resId:I

    return-void
.end method

.method public static from(I)Lcom/mimikko/common/config/enums/Docks;
    .locals 5

    .line 37
    invoke-static {}, Lcom/mimikko/common/config/enums/Docks;->values()[Lcom/mimikko/common/config/enums/Docks;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    .line 38
    invoke-virtual {v3}, Lcom/mimikko/common/config/enums/Docks;->getType()I

    move-result v4

    if-ne v4, p0, :cond_0

    return-object v3

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public static getResId(I)I
    .locals 6

    .line 27
    invoke-static {}, Lcom/mimikko/common/config/enums/Docks;->values()[Lcom/mimikko/common/config/enums/Docks;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_1

    aget-object v4, v0, v3

    .line 28
    invoke-virtual {v4}, Lcom/mimikko/common/config/enums/Docks;->getType()I

    move-result v5

    if-ne v5, p0, :cond_0

    .line 29
    invoke-virtual {v4}, Lcom/mimikko/common/config/enums/Docks;->getResId()I

    move-result p0

    return p0

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    return v2
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/mimikko/common/config/enums/Docks;
    .locals 1

    .line 11
    const-class v0, Lcom/mimikko/common/config/enums/Docks;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/mimikko/common/config/enums/Docks;

    return-object p0
.end method

.method public static values()[Lcom/mimikko/common/config/enums/Docks;
    .locals 1

    .line 11
    sget-object v0, Lcom/mimikko/common/config/enums/Docks;->bJH:[Lcom/mimikko/common/config/enums/Docks;

    invoke-virtual {v0}, [Lcom/mimikko/common/config/enums/Docks;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/mimikko/common/config/enums/Docks;

    return-object v0
.end method


# virtual methods
.method public getResId()I
    .locals 1

    .line 54
    iget v0, p0, Lcom/mimikko/common/config/enums/Docks;->resId:I

    return v0
.end method

.method public getType()I
    .locals 1

    .line 46
    iget v0, p0, Lcom/mimikko/common/config/enums/Docks;->type:I

    return v0
.end method

.method public setResId(I)V
    .locals 0

    .line 58
    iput p1, p0, Lcom/mimikko/common/config/enums/Docks;->resId:I

    return-void
.end method

.method public setType(I)V
    .locals 0

    .line 50
    iput p1, p0, Lcom/mimikko/common/config/enums/Docks;->type:I

    return-void
.end method
