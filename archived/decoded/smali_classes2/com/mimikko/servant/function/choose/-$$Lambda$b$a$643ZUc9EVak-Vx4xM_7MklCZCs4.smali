.class public final synthetic Lcom/mimikko/servant/function/choose/-$$Lambda$b$a$643ZUc9EVak-Vx4xM_7MklCZCs4;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/functions/Predicate;


# static fields
.field public static final synthetic INSTANCE:Lcom/mimikko/servant/function/choose/-$$Lambda$b$a$643ZUc9EVak-Vx4xM_7MklCZCs4;


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/mimikko/servant/function/choose/-$$Lambda$b$a$643ZUc9EVak-Vx4xM_7MklCZCs4;

    invoke-direct {v0}, Lcom/mimikko/servant/function/choose/-$$Lambda$b$a$643ZUc9EVak-Vx4xM_7MklCZCs4;-><init>()V

    sput-object v0, Lcom/mimikko/servant/function/choose/-$$Lambda$b$a$643ZUc9EVak-Vx4xM_7MklCZCs4;->INSTANCE:Lcom/mimikko/servant/function/choose/-$$Lambda$b$a$643ZUc9EVak-Vx4xM_7MklCZCs4;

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

    check-cast p1, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;

    invoke-static {p1}, Lcom/mimikko/servant/function/choose/b$a;->lambda$643ZUc9EVak-Vx4xM_7MklCZCs4(Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;)Z

    move-result p1

    return p1
.end method
