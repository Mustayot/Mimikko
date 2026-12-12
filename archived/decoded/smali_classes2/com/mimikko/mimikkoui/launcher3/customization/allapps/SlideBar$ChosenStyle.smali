.class public final enum Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar$ChosenStyle;
.super Ljava/lang/Enum;
.source "SlideBar.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "ChosenStyle"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar$ChosenStyle;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum CIRCLE:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar$ChosenStyle;

.field public static final enum DEFAULT:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar$ChosenStyle;

.field public static final enum NONE:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar$ChosenStyle;

.field public static final enum STRETCH:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar$ChosenStyle;

.field private static final synthetic cmP:[Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar$ChosenStyle;


# instance fields
.field mValue:I


# direct methods
.method static constructor <clinit>()V
    .locals 6

    .line 373
    new-instance v0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar$ChosenStyle;

    const-string v1, "DEFAULT"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar$ChosenStyle;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar$ChosenStyle;->DEFAULT:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar$ChosenStyle;

    .line 377
    new-instance v0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar$ChosenStyle;

    const-string v1, "NONE"

    const/4 v3, 0x1

    invoke-direct {v0, v1, v3, v3}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar$ChosenStyle;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar$ChosenStyle;->NONE:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar$ChosenStyle;

    .line 381
    new-instance v0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar$ChosenStyle;

    const-string v1, "CIRCLE"

    const/4 v4, 0x2

    invoke-direct {v0, v1, v4, v4}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar$ChosenStyle;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar$ChosenStyle;->CIRCLE:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar$ChosenStyle;

    .line 385
    new-instance v0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar$ChosenStyle;

    const-string v1, "STRETCH"

    const/4 v5, 0x3

    invoke-direct {v0, v1, v5, v5}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar$ChosenStyle;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar$ChosenStyle;->STRETCH:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar$ChosenStyle;

    const/4 v0, 0x4

    .line 369
    new-array v0, v0, [Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar$ChosenStyle;

    sget-object v1, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar$ChosenStyle;->DEFAULT:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar$ChosenStyle;

    aput-object v1, v0, v2

    sget-object v1, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar$ChosenStyle;->NONE:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar$ChosenStyle;

    aput-object v1, v0, v3

    sget-object v1, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar$ChosenStyle;->CIRCLE:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar$ChosenStyle;

    aput-object v1, v0, v4

    sget-object v1, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar$ChosenStyle;->STRETCH:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar$ChosenStyle;

    aput-object v1, v0, v5

    sput-object v0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar$ChosenStyle;->cmP:[Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar$ChosenStyle;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)V"
        }
    .end annotation

    .line 389
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 390
    iput p3, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar$ChosenStyle;->mValue:I

    return-void
.end method

.method static synthetic access$000(I)Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar$ChosenStyle;
    .locals 0

    .line 369
    invoke-static {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar$ChosenStyle;->ln(I)Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar$ChosenStyle;

    move-result-object p0

    return-object p0
.end method

.method private static ln(I)Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar$ChosenStyle;
    .locals 5

    .line 395
    invoke-static {}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar$ChosenStyle;->values()[Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar$ChosenStyle;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    .line 396
    iget v4, v3, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar$ChosenStyle;->mValue:I

    if-ne v4, p0, :cond_0

    return-object v3

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 401
    :cond_1
    sget-object p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar$ChosenStyle;->DEFAULT:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar$ChosenStyle;

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar$ChosenStyle;
    .locals 1

    .line 369
    const-class v0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar$ChosenStyle;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar$ChosenStyle;

    return-object p0
.end method

.method public static values()[Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar$ChosenStyle;
    .locals 1

    .line 369
    sget-object v0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar$ChosenStyle;->cmP:[Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar$ChosenStyle;

    invoke-virtual {v0}, [Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar$ChosenStyle;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar$ChosenStyle;

    return-object v0
.end method
