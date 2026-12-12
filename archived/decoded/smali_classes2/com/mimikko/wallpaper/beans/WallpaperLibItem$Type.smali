.class public final enum Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;
.super Ljava/lang/Enum;
.source "WallpaperLibItem.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/wallpaper/beans/WallpaperLibItem;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "Type"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;

.field public static final enum CATEGORY:Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;

.field public static final enum COLLECTION:Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;

.field public static final enum SPECIAL:Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;

.field public static final enum TITLE:Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;

.field public static final enum WALLPAPER:Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;


# instance fields
.field private span:I


# direct methods
.method static constructor <clinit>()V
    .locals 7

    .line 14
    new-instance v0, Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;

    const-string v1, "TITLE"

    const/4 v2, 0x6

    const/4 v3, 0x0

    invoke-direct {v0, v1, v3, v2}, Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;->TITLE:Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;

    new-instance v0, Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;

    const-string v1, "CATEGORY"

    const/4 v4, 0x1

    const/4 v5, 0x3

    invoke-direct {v0, v1, v4, v5}, Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;->CATEGORY:Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;

    new-instance v0, Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;

    const-string v1, "COLLECTION"

    const/4 v6, 0x2

    invoke-direct {v0, v1, v6, v5}, Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;->COLLECTION:Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;

    new-instance v0, Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;

    const-string v1, "SPECIAL"

    invoke-direct {v0, v1, v5, v2}, Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;->SPECIAL:Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;

    new-instance v0, Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;

    const-string v1, "WALLPAPER"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2, v3}, Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;->WALLPAPER:Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;

    const/4 v0, 0x5

    .line 13
    new-array v0, v0, [Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;

    sget-object v1, Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;->TITLE:Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;

    aput-object v1, v0, v3

    sget-object v1, Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;->CATEGORY:Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;

    aput-object v1, v0, v4

    sget-object v1, Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;->COLLECTION:Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;

    aput-object v1, v0, v6

    sget-object v1, Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;->SPECIAL:Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;

    aput-object v1, v0, v5

    sget-object v1, Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;->WALLPAPER:Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;

    aput-object v1, v0, v2

    sput-object v0, Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;->$VALUES:[Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)V"
        }
    .end annotation

    .line 18
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 19
    iput p3, p0, Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;->span:I

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;
    .locals 1

    .line 13
    const-class v0, Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;

    return-object p0
.end method

.method public static values()[Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;
    .locals 1

    .line 13
    sget-object v0, Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;->$VALUES:[Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;

    invoke-virtual {v0}, [Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;

    return-object v0
.end method


# virtual methods
.method public getSpan()I
    .locals 1

    .line 23
    iget v0, p0, Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;->span:I

    return v0
.end method

.method public getSpan(I)I
    .locals 1

    const/4 v0, 0x2

    if-ge p1, v0, :cond_0

    .line 27
    iget p1, p0, Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;->span:I

    goto :goto_0

    :cond_0
    iget p1, p0, Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;->span:I

    add-int/lit8 p1, p1, -0x1

    :goto_0
    return p1
.end method
