.class public final synthetic Lcom/mimikko/servant/function/choose/-$$Lambda$b$a$1dlokrcQvzm6WlFSgFCiHaAmtsI;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/functions/Predicate;


# static fields
.field public static final synthetic INSTANCE:Lcom/mimikko/servant/function/choose/-$$Lambda$b$a$1dlokrcQvzm6WlFSgFCiHaAmtsI;


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/mimikko/servant/function/choose/-$$Lambda$b$a$1dlokrcQvzm6WlFSgFCiHaAmtsI;

    invoke-direct {v0}, Lcom/mimikko/servant/function/choose/-$$Lambda$b$a$1dlokrcQvzm6WlFSgFCiHaAmtsI;-><init>()V

    sput-object v0, Lcom/mimikko/servant/function/choose/-$$Lambda$b$a$1dlokrcQvzm6WlFSgFCiHaAmtsI;->INSTANCE:Lcom/mimikko/servant/function/choose/-$$Lambda$b$a$1dlokrcQvzm6WlFSgFCiHaAmtsI;

    return-void
.end method

.method private synthetic constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .locals 0

    check-cast p1, Lcom/mimikko/servant/beans/ServantFileAction;

    invoke-static {p1}, Lcom/mimikko/servant/function/choose/b$a;->lambda$1dlokrcQvzm6WlFSgFCiHaAmtsI(Lcom/mimikko/servant/beans/ServantFileAction;)Z

    move-result p1

    return p1
.end method
