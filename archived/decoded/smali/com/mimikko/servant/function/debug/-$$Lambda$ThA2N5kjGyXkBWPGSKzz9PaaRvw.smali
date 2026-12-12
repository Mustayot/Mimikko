.class public final synthetic Lcom/mimikko/servant/function/debug/-$$Lambda$ThA2N5kjGyXkBWPGSKzz9PaaRvw;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/functions/Function;


# static fields
.field public static final synthetic INSTANCE:Lcom/mimikko/servant/function/debug/-$$Lambda$ThA2N5kjGyXkBWPGSKzz9PaaRvw;


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/mimikko/servant/function/debug/-$$Lambda$ThA2N5kjGyXkBWPGSKzz9PaaRvw;

    invoke-direct {v0}, Lcom/mimikko/servant/function/debug/-$$Lambda$ThA2N5kjGyXkBWPGSKzz9PaaRvw;-><init>()V

    sput-object v0, Lcom/mimikko/servant/function/debug/-$$Lambda$ThA2N5kjGyXkBWPGSKzz9PaaRvw;->INSTANCE:Lcom/mimikko/servant/function/debug/-$$Lambda$ThA2N5kjGyXkBWPGSKzz9PaaRvw;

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

    check-cast p1, Ljava/io/File;

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method
