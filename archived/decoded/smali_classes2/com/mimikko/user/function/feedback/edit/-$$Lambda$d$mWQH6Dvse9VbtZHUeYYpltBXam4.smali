.class public final synthetic Lcom/mimikko/user/function/feedback/edit/-$$Lambda$d$mWQH6Dvse9VbtZHUeYYpltBXam4;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/functions/Function;


# instance fields
.field private final synthetic f$0:Lcom/mimikko/user/function/feedback/edit/d;

.field private final synthetic f$1:Z

.field private final synthetic f$2:Lcom/mimikko/user/function/feedback/edit/c;

.field private final synthetic f$3:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/mimikko/user/function/feedback/edit/d;ZLcom/mimikko/user/function/feedback/edit/c;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mimikko/user/function/feedback/edit/-$$Lambda$d$mWQH6Dvse9VbtZHUeYYpltBXam4;->f$0:Lcom/mimikko/user/function/feedback/edit/d;

    iput-boolean p2, p0, Lcom/mimikko/user/function/feedback/edit/-$$Lambda$d$mWQH6Dvse9VbtZHUeYYpltBXam4;->f$1:Z

    iput-object p3, p0, Lcom/mimikko/user/function/feedback/edit/-$$Lambda$d$mWQH6Dvse9VbtZHUeYYpltBXam4;->f$2:Lcom/mimikko/user/function/feedback/edit/c;

    iput-object p4, p0, Lcom/mimikko/user/function/feedback/edit/-$$Lambda$d$mWQH6Dvse9VbtZHUeYYpltBXam4;->f$3:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4

    iget-object v0, p0, Lcom/mimikko/user/function/feedback/edit/-$$Lambda$d$mWQH6Dvse9VbtZHUeYYpltBXam4;->f$0:Lcom/mimikko/user/function/feedback/edit/d;

    iget-boolean v1, p0, Lcom/mimikko/user/function/feedback/edit/-$$Lambda$d$mWQH6Dvse9VbtZHUeYYpltBXam4;->f$1:Z

    iget-object v2, p0, Lcom/mimikko/user/function/feedback/edit/-$$Lambda$d$mWQH6Dvse9VbtZHUeYYpltBXam4;->f$2:Lcom/mimikko/user/function/feedback/edit/c;

    iget-object v3, p0, Lcom/mimikko/user/function/feedback/edit/-$$Lambda$d$mWQH6Dvse9VbtZHUeYYpltBXam4;->f$3:Ljava/lang/String;

    check-cast p1, Ljava/lang/String;

    invoke-static {v0, v1, v2, v3, p1}, Lcom/mimikko/user/function/feedback/edit/d;->lambda$mWQH6Dvse9VbtZHUeYYpltBXam4(Lcom/mimikko/user/function/feedback/edit/d;ZLcom/mimikko/user/function/feedback/edit/c;Ljava/lang/String;Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    return-object p1
.end method
