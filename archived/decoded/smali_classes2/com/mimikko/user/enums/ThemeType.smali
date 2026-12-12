.class public final enum Lcom/mimikko/user/enums/ThemeType;
.super Ljava/lang/Enum;
.source "ThemeType.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/mimikko/user/enums/ThemeType;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum CUSTOM:Lcom/mimikko/user/enums/ThemeType;

.field public static final enum DEFAULT:Lcom/mimikko/user/enums/ThemeType;

.field private static final synthetic dlR:[Lcom/mimikko/user/enums/ThemeType;


# instance fields
.field public final id:I

.field public final nameResId:I

.field public final suffix:Ljava/lang/String;
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation
.end field

.field public final themeType:I


# direct methods
.method static constructor <clinit>()V
    .locals 15

    .line 15
    new-instance v7, Lcom/mimikko/user/enums/ThemeType;

    const-string v1, "DEFAULT"

    sget v4, Lcom/mimikko/user/b$q;->theme_type_default:I

    const-string v6, ""

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v5, 0x3

    move-object v0, v7

    invoke-direct/range {v0 .. v6}, Lcom/mimikko/user/enums/ThemeType;-><init>(Ljava/lang/String;IIIILjava/lang/String;)V

    sput-object v7, Lcom/mimikko/user/enums/ThemeType;->DEFAULT:Lcom/mimikko/user/enums/ThemeType;

    .line 17
    new-instance v0, Lcom/mimikko/user/enums/ThemeType;

    const-string v9, "CUSTOM"

    sget v12, Lcom/mimikko/user/b$q;->theme_type_custom:I

    const-string v14, "custom"

    const/4 v10, 0x1

    const/4 v11, 0x2

    const/4 v13, 0x5

    move-object v8, v0

    invoke-direct/range {v8 .. v14}, Lcom/mimikko/user/enums/ThemeType;-><init>(Ljava/lang/String;IIIILjava/lang/String;)V

    sput-object v0, Lcom/mimikko/user/enums/ThemeType;->CUSTOM:Lcom/mimikko/user/enums/ThemeType;

    const/4 v0, 0x2

    .line 14
    new-array v0, v0, [Lcom/mimikko/user/enums/ThemeType;

    sget-object v1, Lcom/mimikko/user/enums/ThemeType;->DEFAULT:Lcom/mimikko/user/enums/ThemeType;

    aput-object v1, v0, v2

    sget-object v1, Lcom/mimikko/user/enums/ThemeType;->CUSTOM:Lcom/mimikko/user/enums/ThemeType;

    const/4 v2, 0x1

    aput-object v1, v0, v2

    sput-object v0, Lcom/mimikko/user/enums/ThemeType;->dlR:[Lcom/mimikko/user/enums/ThemeType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;IIIILjava/lang/String;)V
    .locals 0
    .param p6    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(III",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 26
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 27
    iput p3, p0, Lcom/mimikko/user/enums/ThemeType;->id:I

    .line 28
    iput p4, p0, Lcom/mimikko/user/enums/ThemeType;->nameResId:I

    .line 29
    iput p5, p0, Lcom/mimikko/user/enums/ThemeType;->themeType:I

    .line 30
    iput-object p6, p0, Lcom/mimikko/user/enums/ThemeType;->suffix:Ljava/lang/String;

    return-void
.end method

.method public static fromId(I)Lcom/mimikko/user/enums/ThemeType;
    .locals 5

    .line 34
    invoke-static {}, Lcom/mimikko/user/enums/ThemeType;->values()[Lcom/mimikko/user/enums/ThemeType;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    .line 35
    iget v4, v3, Lcom/mimikko/user/enums/ThemeType;->id:I

    if-ne v4, p0, :cond_0

    return-object v3

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 39
    :cond_1
    sget-object p0, Lcom/mimikko/user/enums/ThemeType;->DEFAULT:Lcom/mimikko/user/enums/ThemeType;

    return-object p0
.end method

.method public static fromType(I)Lcom/mimikko/user/enums/ThemeType;
    .locals 5

    .line 43
    invoke-static {}, Lcom/mimikko/user/enums/ThemeType;->values()[Lcom/mimikko/user/enums/ThemeType;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    .line 44
    iget v4, v3, Lcom/mimikko/user/enums/ThemeType;->themeType:I

    if-ne v4, p0, :cond_0

    return-object v3

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/mimikko/user/enums/ThemeType;
    .locals 1

    .line 14
    const-class v0, Lcom/mimikko/user/enums/ThemeType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/mimikko/user/enums/ThemeType;

    return-object p0
.end method

.method public static values()[Lcom/mimikko/user/enums/ThemeType;
    .locals 1

    .line 14
    sget-object v0, Lcom/mimikko/user/enums/ThemeType;->dlR:[Lcom/mimikko/user/enums/ThemeType;

    invoke-virtual {v0}, [Lcom/mimikko/user/enums/ThemeType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/mimikko/user/enums/ThemeType;

    return-object v0
.end method
