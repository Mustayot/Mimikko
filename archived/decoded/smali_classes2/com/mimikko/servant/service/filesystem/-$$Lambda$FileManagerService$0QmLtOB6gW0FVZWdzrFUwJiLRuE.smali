.class public final synthetic Lcom/mimikko/servant/service/filesystem/-$$Lambda$FileManagerService$0QmLtOB6gW0FVZWdzrFUwJiLRuE;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/functions/Consumer;


# static fields
.field public static final synthetic INSTANCE:Lcom/mimikko/servant/service/filesystem/-$$Lambda$FileManagerService$0QmLtOB6gW0FVZWdzrFUwJiLRuE;


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/mimikko/servant/service/filesystem/-$$Lambda$FileManagerService$0QmLtOB6gW0FVZWdzrFUwJiLRuE;

    invoke-direct {v0}, Lcom/mimikko/servant/service/filesystem/-$$Lambda$FileManagerService$0QmLtOB6gW0FVZWdzrFUwJiLRuE;-><init>()V

    sput-object v0, Lcom/mimikko/servant/service/filesystem/-$$Lambda$FileManagerService$0QmLtOB6gW0FVZWdzrFUwJiLRuE;->INSTANCE:Lcom/mimikko/servant/service/filesystem/-$$Lambda$FileManagerService$0QmLtOB6gW0FVZWdzrFUwJiLRuE;

    return-void
.end method

.method private synthetic constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 0

    check-cast p1, Lcom/mimikko/servant/service/filesystem/task/a;

    invoke-static {p1}, Lcom/mimikko/servant/service/filesystem/FileManagerService;->lambda$0QmLtOB6gW0FVZWdzrFUwJiLRuE(Lcom/mimikko/servant/service/filesystem/task/a;)V

    return-void
.end method
