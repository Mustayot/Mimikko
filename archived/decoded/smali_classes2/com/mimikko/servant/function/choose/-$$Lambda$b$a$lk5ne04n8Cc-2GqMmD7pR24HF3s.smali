.class public final synthetic Lcom/mimikko/servant/function/choose/-$$Lambda$b$a$lk5ne04n8Cc-2GqMmD7pR24HF3s;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/functions/Function;


# static fields
.field public static final synthetic INSTANCE:Lcom/mimikko/servant/function/choose/-$$Lambda$b$a$lk5ne04n8Cc-2GqMmD7pR24HF3s;


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/mimikko/servant/function/choose/-$$Lambda$b$a$lk5ne04n8Cc-2GqMmD7pR24HF3s;

    invoke-direct {v0}, Lcom/mimikko/servant/function/choose/-$$Lambda$b$a$lk5ne04n8Cc-2GqMmD7pR24HF3s;-><init>()V

    sput-object v0, Lcom/mimikko/servant/function/choose/-$$Lambda$b$a$lk5ne04n8Cc-2GqMmD7pR24HF3s;->INSTANCE:Lcom/mimikko/servant/function/choose/-$$Lambda$b$a$lk5ne04n8Cc-2GqMmD7pR24HF3s;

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

    check-cast p1, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;

    invoke-static {p1}, Lcom/mimikko/servant/function/choose/b$a;->lambda$lk5ne04n8Cc-2GqMmD7pR24HF3s(Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;)Lcom/mimikko/servant/beans/ServantFileAction;

    move-result-object p1

    return-object p1
.end method
