.class public final enum Lcom/mimikko/mimikkoui/note/model/enums/FontStyle;
.super Ljava/lang/Enum;
.source "FontStyle.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/mimikko/mimikkoui/note/model/enums/FontStyle;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum BOLD:Lcom/mimikko/mimikkoui/note/model/enums/FontStyle;

.field public static final enum ITALIC:Lcom/mimikko/mimikkoui/note/model/enums/FontStyle;

.field public static final enum JUSTIFYCENTER:Lcom/mimikko/mimikkoui/note/model/enums/FontStyle;

.field public static final enum JUSTIFYRIGHT:Lcom/mimikko/mimikkoui/note/model/enums/FontStyle;

.field public static final enum JUSTUFYLEFT:Lcom/mimikko/mimikkoui/note/model/enums/FontStyle;

.field public static final enum STRIKETHROUGH:Lcom/mimikko/mimikkoui/note/model/enums/FontStyle;

.field public static final enum UNDERLINE:Lcom/mimikko/mimikkoui/note/model/enums/FontStyle;

.field private static final synthetic czT:[Lcom/mimikko/mimikkoui/note/model/enums/FontStyle;


# direct methods
.method static constructor <clinit>()V
    .locals 9

    .line 7
    new-instance v0, Lcom/mimikko/mimikkoui/note/model/enums/FontStyle;

    const-string v1, "BOLD"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/mimikko/mimikkoui/note/model/enums/FontStyle;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/mimikko/mimikkoui/note/model/enums/FontStyle;->BOLD:Lcom/mimikko/mimikkoui/note/model/enums/FontStyle;

    .line 8
    new-instance v0, Lcom/mimikko/mimikkoui/note/model/enums/FontStyle;

    const-string v1, "ITALIC"

    const/4 v3, 0x1

    invoke-direct {v0, v1, v3}, Lcom/mimikko/mimikkoui/note/model/enums/FontStyle;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/mimikko/mimikkoui/note/model/enums/FontStyle;->ITALIC:Lcom/mimikko/mimikkoui/note/model/enums/FontStyle;

    .line 11
    new-instance v0, Lcom/mimikko/mimikkoui/note/model/enums/FontStyle;

    const-string v1, "STRIKETHROUGH"

    const/4 v4, 0x2

    invoke-direct {v0, v1, v4}, Lcom/mimikko/mimikkoui/note/model/enums/FontStyle;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/mimikko/mimikkoui/note/model/enums/FontStyle;->STRIKETHROUGH:Lcom/mimikko/mimikkoui/note/model/enums/FontStyle;

    .line 12
    new-instance v0, Lcom/mimikko/mimikkoui/note/model/enums/FontStyle;

    const-string v1, "UNDERLINE"

    const/4 v5, 0x3

    invoke-direct {v0, v1, v5}, Lcom/mimikko/mimikkoui/note/model/enums/FontStyle;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/mimikko/mimikkoui/note/model/enums/FontStyle;->UNDERLINE:Lcom/mimikko/mimikkoui/note/model/enums/FontStyle;

    .line 13
    new-instance v0, Lcom/mimikko/mimikkoui/note/model/enums/FontStyle;

    const-string v1, "JUSTIFYCENTER"

    const/4 v6, 0x4

    invoke-direct {v0, v1, v6}, Lcom/mimikko/mimikkoui/note/model/enums/FontStyle;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/mimikko/mimikkoui/note/model/enums/FontStyle;->JUSTIFYCENTER:Lcom/mimikko/mimikkoui/note/model/enums/FontStyle;

    .line 14
    new-instance v0, Lcom/mimikko/mimikkoui/note/model/enums/FontStyle;

    const-string v1, "JUSTUFYLEFT"

    const/4 v7, 0x5

    invoke-direct {v0, v1, v7}, Lcom/mimikko/mimikkoui/note/model/enums/FontStyle;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/mimikko/mimikkoui/note/model/enums/FontStyle;->JUSTUFYLEFT:Lcom/mimikko/mimikkoui/note/model/enums/FontStyle;

    .line 15
    new-instance v0, Lcom/mimikko/mimikkoui/note/model/enums/FontStyle;

    const-string v1, "JUSTIFYRIGHT"

    const/4 v8, 0x6

    invoke-direct {v0, v1, v8}, Lcom/mimikko/mimikkoui/note/model/enums/FontStyle;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/mimikko/mimikkoui/note/model/enums/FontStyle;->JUSTIFYRIGHT:Lcom/mimikko/mimikkoui/note/model/enums/FontStyle;

    const/4 v0, 0x7

    .line 6
    new-array v0, v0, [Lcom/mimikko/mimikkoui/note/model/enums/FontStyle;

    sget-object v1, Lcom/mimikko/mimikkoui/note/model/enums/FontStyle;->BOLD:Lcom/mimikko/mimikkoui/note/model/enums/FontStyle;

    aput-object v1, v0, v2

    sget-object v1, Lcom/mimikko/mimikkoui/note/model/enums/FontStyle;->ITALIC:Lcom/mimikko/mimikkoui/note/model/enums/FontStyle;

    aput-object v1, v0, v3

    sget-object v1, Lcom/mimikko/mimikkoui/note/model/enums/FontStyle;->STRIKETHROUGH:Lcom/mimikko/mimikkoui/note/model/enums/FontStyle;

    aput-object v1, v0, v4

    sget-object v1, Lcom/mimikko/mimikkoui/note/model/enums/FontStyle;->UNDERLINE:Lcom/mimikko/mimikkoui/note/model/enums/FontStyle;

    aput-object v1, v0, v5

    sget-object v1, Lcom/mimikko/mimikkoui/note/model/enums/FontStyle;->JUSTIFYCENTER:Lcom/mimikko/mimikkoui/note/model/enums/FontStyle;

    aput-object v1, v0, v6

    sget-object v1, Lcom/mimikko/mimikkoui/note/model/enums/FontStyle;->JUSTUFYLEFT:Lcom/mimikko/mimikkoui/note/model/enums/FontStyle;

    aput-object v1, v0, v7

    sget-object v1, Lcom/mimikko/mimikkoui/note/model/enums/FontStyle;->JUSTIFYRIGHT:Lcom/mimikko/mimikkoui/note/model/enums/FontStyle;

    aput-object v1, v0, v8

    sput-object v0, Lcom/mimikko/mimikkoui/note/model/enums/FontStyle;->czT:[Lcom/mimikko/mimikkoui/note/model/enums/FontStyle;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 6
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/mimikko/mimikkoui/note/model/enums/FontStyle;
    .locals 1

    .line 6
    const-class v0, Lcom/mimikko/mimikkoui/note/model/enums/FontStyle;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/mimikko/mimikkoui/note/model/enums/FontStyle;

    return-object p0
.end method

.method public static values()[Lcom/mimikko/mimikkoui/note/model/enums/FontStyle;
    .locals 1

    .line 6
    sget-object v0, Lcom/mimikko/mimikkoui/note/model/enums/FontStyle;->czT:[Lcom/mimikko/mimikkoui/note/model/enums/FontStyle;

    invoke-virtual {v0}, [Lcom/mimikko/mimikkoui/note/model/enums/FontStyle;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/mimikko/mimikkoui/note/model/enums/FontStyle;

    return-object v0
.end method
