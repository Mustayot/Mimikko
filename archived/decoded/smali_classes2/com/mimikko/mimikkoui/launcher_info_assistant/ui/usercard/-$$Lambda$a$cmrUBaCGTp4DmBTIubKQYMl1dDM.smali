.class public final synthetic Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/-$$Lambda$a$cmrUBaCGTp4DmBTIubKQYMl1dDM;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/functions/Predicate;


# instance fields
.field private final synthetic f$0:I


# direct methods
.method public synthetic constructor <init>(I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/-$$Lambda$a$cmrUBaCGTp4DmBTIubKQYMl1dDM;->f$0:I

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .locals 1

    iget v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/-$$Lambda$a$cmrUBaCGTp4DmBTIubKQYMl1dDM;->f$0:I

    check-cast p1, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/beans/GreetingModel;

    invoke-static {v0, p1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/a;->lambda$cmrUBaCGTp4DmBTIubKQYMl1dDM(ILcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/beans/GreetingModel;)Z

    move-result p1

    return p1
.end method
