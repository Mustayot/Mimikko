.class public final synthetic Lcom/mimikko/servant/function/myservant/-$$Lambda$b$4CelNnmEEzlqRzMQjCkcOwA98i4;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/util/Comparator;


# static fields
.field public static final synthetic INSTANCE:Lcom/mimikko/servant/function/myservant/-$$Lambda$b$4CelNnmEEzlqRzMQjCkcOwA98i4;


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/mimikko/servant/function/myservant/-$$Lambda$b$4CelNnmEEzlqRzMQjCkcOwA98i4;

    invoke-direct {v0}, Lcom/mimikko/servant/function/myservant/-$$Lambda$b$4CelNnmEEzlqRzMQjCkcOwA98i4;-><init>()V

    sput-object v0, Lcom/mimikko/servant/function/myservant/-$$Lambda$b$4CelNnmEEzlqRzMQjCkcOwA98i4;->INSTANCE:Lcom/mimikko/servant/function/myservant/-$$Lambda$b$4CelNnmEEzlqRzMQjCkcOwA98i4;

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

    check-cast p1, Lcom/mimikko/common/config/enums/Language;

    check-cast p2, Lcom/mimikko/common/config/enums/Language;

    invoke-static {p1, p2}, Lcom/mimikko/servant/function/myservant/b;->lambda$4CelNnmEEzlqRzMQjCkcOwA98i4(Lcom/mimikko/common/config/enums/Language;Lcom/mimikko/common/config/enums/Language;)I

    move-result p1

    return p1
.end method
