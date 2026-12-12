.class public final synthetic Lcom/mimikko/user/function/feedback/replenish/-$$Lambda$b$JvnSnGqKA11hiSt8Q19B266a5S8;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ldef/is;


# static fields
.field public static final synthetic INSTANCE:Lcom/mimikko/user/function/feedback/replenish/-$$Lambda$b$JvnSnGqKA11hiSt8Q19B266a5S8;


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/mimikko/user/function/feedback/replenish/-$$Lambda$b$JvnSnGqKA11hiSt8Q19B266a5S8;

    invoke-direct {v0}, Lcom/mimikko/user/function/feedback/replenish/-$$Lambda$b$JvnSnGqKA11hiSt8Q19B266a5S8;-><init>()V

    sput-object v0, Lcom/mimikko/user/function/feedback/replenish/-$$Lambda$b$JvnSnGqKA11hiSt8Q19B266a5S8;->INSTANCE:Lcom/mimikko/user/function/feedback/replenish/-$$Lambda$b$JvnSnGqKA11hiSt8Q19B266a5S8;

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

    check-cast p1, Lcom/mimikko/user/function/feedback/edit/c;

    invoke-static {p1}, Lcom/mimikko/user/function/feedback/replenish/b;->lambda$JvnSnGqKA11hiSt8Q19B266a5S8(Lcom/mimikko/user/function/feedback/edit/c;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method
