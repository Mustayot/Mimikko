.class public final synthetic Ldef/-$$Lambda$bag$2XaLkJZ8f62W9VHjx_0FTdSymSU;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ldef/is;


# static fields
.field public static final synthetic INSTANCE:Ldef/-$$Lambda$bag$2XaLkJZ8f62W9VHjx_0FTdSymSU;


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 1

    new-instance v0, Ldef/-$$Lambda$bag$2XaLkJZ8f62W9VHjx_0FTdSymSU;

    invoke-direct {v0}, Ldef/-$$Lambda$bag$2XaLkJZ8f62W9VHjx_0FTdSymSU;-><init>()V

    sput-object v0, Ldef/-$$Lambda$bag$2XaLkJZ8f62W9VHjx_0FTdSymSU;->INSTANCE:Ldef/-$$Lambda$bag$2XaLkJZ8f62W9VHjx_0FTdSymSU;

    return-void
.end method

.method private synthetic constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/b;

    invoke-static {p1}, Ldef/bag;->lambda$2XaLkJZ8f62W9VHjx_0FTdSymSU(Lcom/mimikko/mimikkoui/launcher3/customization/apphider/b;)Lcom/android/launcher3/e;

    move-result-object p1

    return-object p1
.end method
