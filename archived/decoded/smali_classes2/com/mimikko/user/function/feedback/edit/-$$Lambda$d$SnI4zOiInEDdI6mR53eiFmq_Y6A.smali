.class public final synthetic Lcom/mimikko/user/function/feedback/edit/-$$Lambda$d$SnI4zOiInEDdI6mR53eiFmq_Y6A;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/functions/Consumer;


# instance fields
.field private final synthetic f$0:Lcom/mimikko/user/function/feedback/edit/d;

.field private final synthetic f$1:Lcom/mimikko/user/function/feedback/edit/c;


# direct methods
.method public synthetic constructor <init>(Lcom/mimikko/user/function/feedback/edit/d;Lcom/mimikko/user/function/feedback/edit/c;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mimikko/user/function/feedback/edit/-$$Lambda$d$SnI4zOiInEDdI6mR53eiFmq_Y6A;->f$0:Lcom/mimikko/user/function/feedback/edit/d;

    iput-object p2, p0, Lcom/mimikko/user/function/feedback/edit/-$$Lambda$d$SnI4zOiInEDdI6mR53eiFmq_Y6A;->f$1:Lcom/mimikko/user/function/feedback/edit/c;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 2

    iget-object v0, p0, Lcom/mimikko/user/function/feedback/edit/-$$Lambda$d$SnI4zOiInEDdI6mR53eiFmq_Y6A;->f$0:Lcom/mimikko/user/function/feedback/edit/d;

    iget-object v1, p0, Lcom/mimikko/user/function/feedback/edit/-$$Lambda$d$SnI4zOiInEDdI6mR53eiFmq_Y6A;->f$1:Lcom/mimikko/user/function/feedback/edit/c;

    check-cast p1, Ljava/io/File;

    invoke-static {v0, v1, p1}, Lcom/mimikko/user/function/feedback/edit/d;->lambda$SnI4zOiInEDdI6mR53eiFmq_Y6A(Lcom/mimikko/user/function/feedback/edit/d;Lcom/mimikko/user/function/feedback/edit/c;Ljava/io/File;)V

    return-void
.end method
