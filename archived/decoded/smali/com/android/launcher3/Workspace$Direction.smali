.class public final enum Lcom/android/launcher3/Workspace$Direction;
.super Ljava/lang/Enum;
.source "Workspace.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/launcher3/Workspace;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "Direction"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/android/launcher3/Workspace$Direction;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic MD:[Lcom/android/launcher3/Workspace$Direction;

.field public static final enum X:Lcom/android/launcher3/Workspace$Direction;

.field public static final enum Y:Lcom/android/launcher3/Workspace$Direction;


# instance fields
.field private final viewProperty:Landroid/util/Property;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/Property<",
            "Landroid/view/View;",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .line 258
    new-instance v0, Lcom/android/launcher3/Workspace$Direction;

    const-string v1, "X"

    sget-object v2, Landroid/view/View;->TRANSLATION_X:Landroid/util/Property;

    const/4 v3, 0x0

    invoke-direct {v0, v1, v3, v2}, Lcom/android/launcher3/Workspace$Direction;-><init>(Ljava/lang/String;ILandroid/util/Property;)V

    sput-object v0, Lcom/android/launcher3/Workspace$Direction;->X:Lcom/android/launcher3/Workspace$Direction;

    .line 259
    new-instance v0, Lcom/android/launcher3/Workspace$Direction;

    const-string v1, "Y"

    sget-object v2, Landroid/view/View;->TRANSLATION_Y:Landroid/util/Property;

    const/4 v4, 0x1

    invoke-direct {v0, v1, v4, v2}, Lcom/android/launcher3/Workspace$Direction;-><init>(Ljava/lang/String;ILandroid/util/Property;)V

    sput-object v0, Lcom/android/launcher3/Workspace$Direction;->Y:Lcom/android/launcher3/Workspace$Direction;

    const/4 v0, 0x2

    .line 257
    new-array v0, v0, [Lcom/android/launcher3/Workspace$Direction;

    sget-object v1, Lcom/android/launcher3/Workspace$Direction;->X:Lcom/android/launcher3/Workspace$Direction;

    aput-object v1, v0, v3

    sget-object v1, Lcom/android/launcher3/Workspace$Direction;->Y:Lcom/android/launcher3/Workspace$Direction;

    aput-object v1, v0, v4

    sput-object v0, Lcom/android/launcher3/Workspace$Direction;->MD:[Lcom/android/launcher3/Workspace$Direction;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;ILandroid/util/Property;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/util/Property<",
            "Landroid/view/View;",
            "Ljava/lang/Float;",
            ">;)V"
        }
    .end annotation

    .line 263
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 264
    iput-object p3, p0, Lcom/android/launcher3/Workspace$Direction;->viewProperty:Landroid/util/Property;

    return-void
.end method

.method static synthetic access$100(Lcom/android/launcher3/Workspace$Direction;)Landroid/util/Property;
    .locals 0

    .line 257
    iget-object p0, p0, Lcom/android/launcher3/Workspace$Direction;->viewProperty:Landroid/util/Property;

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/android/launcher3/Workspace$Direction;
    .locals 1

    .line 257
    const-class v0, Lcom/android/launcher3/Workspace$Direction;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/android/launcher3/Workspace$Direction;

    return-object p0
.end method

.method public static values()[Lcom/android/launcher3/Workspace$Direction;
    .locals 1

    .line 257
    sget-object v0, Lcom/android/launcher3/Workspace$Direction;->MD:[Lcom/android/launcher3/Workspace$Direction;

    invoke-virtual {v0}, [Lcom/android/launcher3/Workspace$Direction;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/android/launcher3/Workspace$Direction;

    return-object v0
.end method
