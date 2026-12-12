.class public final synthetic Lcom/mimikko/servant/receivers/-$$Lambda$ServantFileReceiver$9AnXZS7x1UFGFVZWrMjq4Z59i88;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/functions/Consumer;


# instance fields
.field private final synthetic f$0:Lcom/mimikko/servant/beans/ServantFileAction;


# direct methods
.method public synthetic constructor <init>(Lcom/mimikko/servant/beans/ServantFileAction;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mimikko/servant/receivers/-$$Lambda$ServantFileReceiver$9AnXZS7x1UFGFVZWrMjq4Z59i88;->f$0:Lcom/mimikko/servant/beans/ServantFileAction;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 1

    iget-object v0, p0, Lcom/mimikko/servant/receivers/-$$Lambda$ServantFileReceiver$9AnXZS7x1UFGFVZWrMjq4Z59i88;->f$0:Lcom/mimikko/servant/beans/ServantFileAction;

    check-cast p1, Ljava/lang/Integer;

    invoke-static {v0, p1}, Lcom/mimikko/servant/receivers/ServantFileReceiver;->lambda$9AnXZS7x1UFGFVZWrMjq4Z59i88(Lcom/mimikko/servant/beans/ServantFileAction;Ljava/lang/Integer;)V

    return-void
.end method
