.class public final synthetic Lcom/mimikko/servant/function/debug/-$$Lambda$p1Z0zFRhfZu7Pk2TauUIli1tSYI;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/functions/Function;


# static fields
.field public static final synthetic INSTANCE:Lcom/mimikko/servant/function/debug/-$$Lambda$p1Z0zFRhfZu7Pk2TauUIli1tSYI;


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/mimikko/servant/function/debug/-$$Lambda$p1Z0zFRhfZu7Pk2TauUIli1tSYI;

    invoke-direct {v0}, Lcom/mimikko/servant/function/debug/-$$Lambda$p1Z0zFRhfZu7Pk2TauUIli1tSYI;-><init>()V

    sput-object v0, Lcom/mimikko/servant/function/debug/-$$Lambda$p1Z0zFRhfZu7Pk2TauUIli1tSYI;->INSTANCE:Lcom/mimikko/servant/function/debug/-$$Lambda$p1Z0zFRhfZu7Pk2TauUIli1tSYI;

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

    check-cast p1, Lcom/mimikko/servant/models/ActionCategory;

    invoke-virtual {p1}, Lcom/mimikko/servant/models/ActionCategory;->getId()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method
