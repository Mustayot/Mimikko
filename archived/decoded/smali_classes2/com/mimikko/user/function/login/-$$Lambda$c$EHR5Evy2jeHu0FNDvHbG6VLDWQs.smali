.class public final synthetic Lcom/mimikko/user/function/login/-$$Lambda$c$EHR5Evy2jeHu0FNDvHbG6VLDWQs;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/util/Comparator;


# static fields
.field public static final synthetic INSTANCE:Lcom/mimikko/user/function/login/-$$Lambda$c$EHR5Evy2jeHu0FNDvHbG6VLDWQs;


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/mimikko/user/function/login/-$$Lambda$c$EHR5Evy2jeHu0FNDvHbG6VLDWQs;

    invoke-direct {v0}, Lcom/mimikko/user/function/login/-$$Lambda$c$EHR5Evy2jeHu0FNDvHbG6VLDWQs;-><init>()V

    sput-object v0, Lcom/mimikko/user/function/login/-$$Lambda$c$EHR5Evy2jeHu0FNDvHbG6VLDWQs;->INSTANCE:Lcom/mimikko/user/function/login/-$$Lambda$c$EHR5Evy2jeHu0FNDvHbG6VLDWQs;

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

    check-cast p1, Ljava/util/Map$Entry;

    check-cast p2, Ljava/util/Map$Entry;

    invoke-static {p1, p2}, Lcom/mimikko/user/function/login/c;->lambda$EHR5Evy2jeHu0FNDvHbG6VLDWQs(Ljava/util/Map$Entry;Ljava/util/Map$Entry;)I

    move-result p1

    return p1
.end method
