.class public final synthetic Lcom/mimikko/user/function/login/-$$Lambda$c$hL7wDAbZKchdRNgBIPn3knrhQyY;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ldef/is;


# static fields
.field public static final synthetic INSTANCE:Lcom/mimikko/user/function/login/-$$Lambda$c$hL7wDAbZKchdRNgBIPn3knrhQyY;


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/mimikko/user/function/login/-$$Lambda$c$hL7wDAbZKchdRNgBIPn3knrhQyY;

    invoke-direct {v0}, Lcom/mimikko/user/function/login/-$$Lambda$c$hL7wDAbZKchdRNgBIPn3knrhQyY;-><init>()V

    sput-object v0, Lcom/mimikko/user/function/login/-$$Lambda$c$hL7wDAbZKchdRNgBIPn3knrhQyY;->INSTANCE:Lcom/mimikko/user/function/login/-$$Lambda$c$hL7wDAbZKchdRNgBIPn3knrhQyY;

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

    check-cast p1, Ljava/util/Map$Entry;

    invoke-static {p1}, Lcom/mimikko/user/function/login/c;->lambda$hL7wDAbZKchdRNgBIPn3knrhQyY(Ljava/util/Map$Entry;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method
