.class public final enum Lcom/mimikko/common/config/enums/Career;
.super Ljava/lang/Enum;
.source "Career.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/mimikko/common/config/enums/Career;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum OFFICE:Lcom/mimikko/common/config/enums/Career;

.field public static final enum SOHO:Lcom/mimikko/common/config/enums/Career;

.field public static final enum STUDENT:Lcom/mimikko/common/config/enums/Career;

.field private static final synthetic bJG:[Lcom/mimikko/common/config/enums/Career;


# instance fields
.field private textResId:I
    .annotation build Landroid/support/annotation/StringRes;
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 6

    .line 16
    new-instance v0, Lcom/mimikko/common/config/enums/Career;

    const-string v1, "STUDENT"

    sget v2, Lcom/mimikko/common/c$m;->career_student:I

    const/4 v3, 0x0

    invoke-direct {v0, v1, v3, v2}, Lcom/mimikko/common/config/enums/Career;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/mimikko/common/config/enums/Career;->STUDENT:Lcom/mimikko/common/config/enums/Career;

    .line 17
    new-instance v0, Lcom/mimikko/common/config/enums/Career;

    const-string v1, "OFFICE"

    sget v2, Lcom/mimikko/common/c$m;->career_office:I

    const/4 v4, 0x1

    invoke-direct {v0, v1, v4, v2}, Lcom/mimikko/common/config/enums/Career;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/mimikko/common/config/enums/Career;->OFFICE:Lcom/mimikko/common/config/enums/Career;

    .line 18
    new-instance v0, Lcom/mimikko/common/config/enums/Career;

    const-string v1, "SOHO"

    sget v2, Lcom/mimikko/common/c$m;->career_soho:I

    const/4 v5, 0x2

    invoke-direct {v0, v1, v5, v2}, Lcom/mimikko/common/config/enums/Career;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/mimikko/common/config/enums/Career;->SOHO:Lcom/mimikko/common/config/enums/Career;

    const/4 v0, 0x3

    .line 15
    new-array v0, v0, [Lcom/mimikko/common/config/enums/Career;

    sget-object v1, Lcom/mimikko/common/config/enums/Career;->STUDENT:Lcom/mimikko/common/config/enums/Career;

    aput-object v1, v0, v3

    sget-object v1, Lcom/mimikko/common/config/enums/Career;->OFFICE:Lcom/mimikko/common/config/enums/Career;

    aput-object v1, v0, v4

    sget-object v1, Lcom/mimikko/common/config/enums/Career;->SOHO:Lcom/mimikko/common/config/enums/Career;

    aput-object v1, v0, v5

    sput-object v0, Lcom/mimikko/common/config/enums/Career;->bJG:[Lcom/mimikko/common/config/enums/Career;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)V"
        }
    .end annotation

    .line 23
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 24
    iput p3, p0, Lcom/mimikko/common/config/enums/Career;->textResId:I

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/mimikko/common/config/enums/Career;
    .locals 1

    .line 15
    const-class v0, Lcom/mimikko/common/config/enums/Career;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/mimikko/common/config/enums/Career;

    return-object p0
.end method

.method public static values()[Lcom/mimikko/common/config/enums/Career;
    .locals 1

    .line 15
    sget-object v0, Lcom/mimikko/common/config/enums/Career;->bJG:[Lcom/mimikko/common/config/enums/Career;

    invoke-virtual {v0}, [Lcom/mimikko/common/config/enums/Career;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/mimikko/common/config/enums/Career;

    return-object v0
.end method


# virtual methods
.method public getText(Landroid/content/res/Resources;)Ljava/lang/String;
    .locals 1

    .line 36
    iget v0, p0, Lcom/mimikko/common/config/enums/Career;->textResId:I

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getTextResId()I
    .locals 1

    .line 28
    iget v0, p0, Lcom/mimikko/common/config/enums/Career;->textResId:I

    return v0
.end method

.method public setTextResId(I)V
    .locals 0

    .line 32
    iput p1, p0, Lcom/mimikko/common/config/enums/Career;->textResId:I

    return-void
.end method
