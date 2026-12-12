.class public Ldef/bgc;
.super Ljava/lang/Object;
.source "PromptDialogThemeConfig.java"


# static fields
.field public static final cSH:Ldef/bgc;


# instance fields
.field public themeColor:I
    .annotation build Landroid/support/annotation/ColorInt;
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 10
    new-instance v0, Ldef/bgc;

    invoke-direct {v0}, Ldef/bgc;-><init>()V

    sput-object v0, Ldef/bgc;->cSH:Ldef/bgc;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static atT()Ldef/bgc;
    .locals 1

    .line 19
    sget-object v0, Ldef/bgc;->cSH:Ldef/bgc;

    return-object v0
.end method


# virtual methods
.method public init(I)V
    .locals 0

    .line 15
    iput p1, p0, Ldef/bgc;->themeColor:I

    return-void
.end method
