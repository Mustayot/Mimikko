.class public final synthetic Lcom/mimikko/servant/utils/-$$Lambda$a$b3XVAoWeerDFMgqIX4oEE_BVu-0;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/util/Comparator;


# static fields
.field public static final synthetic INSTANCE:Lcom/mimikko/servant/utils/-$$Lambda$a$b3XVAoWeerDFMgqIX4oEE_BVu-0;


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/mimikko/servant/utils/-$$Lambda$a$b3XVAoWeerDFMgqIX4oEE_BVu-0;

    invoke-direct {v0}, Lcom/mimikko/servant/utils/-$$Lambda$a$b3XVAoWeerDFMgqIX4oEE_BVu-0;-><init>()V

    sput-object v0, Lcom/mimikko/servant/utils/-$$Lambda$a$b3XVAoWeerDFMgqIX4oEE_BVu-0;->INSTANCE:Lcom/mimikko/servant/utils/-$$Lambda$a$b3XVAoWeerDFMgqIX4oEE_BVu-0;

    return-void
.end method

.method private synthetic constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    check-cast p1, Lcom/mimikko/servant/models/ActionCategory;

    check-cast p2, Lcom/mimikko/servant/models/ActionCategory;

    invoke-static {p1, p2}, Lcom/mimikko/servant/utils/a;->lambda$b3XVAoWeerDFMgqIX4oEE_BVu-0(Lcom/mimikko/servant/models/ActionCategory;Lcom/mimikko/servant/models/ActionCategory;)I

    move-result p1

    return p1
.end method
