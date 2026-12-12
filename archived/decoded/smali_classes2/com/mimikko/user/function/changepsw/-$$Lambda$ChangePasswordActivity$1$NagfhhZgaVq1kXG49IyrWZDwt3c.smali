.class public final synthetic Lcom/mimikko/user/function/changepsw/-$$Lambda$ChangePasswordActivity$1$NagfhhZgaVq1kXG49IyrWZDwt3c;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/functions/Consumer;


# instance fields
.field private final synthetic f$0:Lcom/mimikko/user/function/changepsw/ChangePasswordActivity$1;


# direct methods
.method public synthetic constructor <init>(Lcom/mimikko/user/function/changepsw/ChangePasswordActivity$1;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mimikko/user/function/changepsw/-$$Lambda$ChangePasswordActivity$1$NagfhhZgaVq1kXG49IyrWZDwt3c;->f$0:Lcom/mimikko/user/function/changepsw/ChangePasswordActivity$1;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 1

    iget-object v0, p0, Lcom/mimikko/user/function/changepsw/-$$Lambda$ChangePasswordActivity$1$NagfhhZgaVq1kXG49IyrWZDwt3c;->f$0:Lcom/mimikko/user/function/changepsw/ChangePasswordActivity$1;

    check-cast p1, Lcom/mimikko/user/beans/models/UserEntity;

    invoke-static {v0, p1}, Lcom/mimikko/user/function/changepsw/ChangePasswordActivity$1;->lambda$NagfhhZgaVq1kXG49IyrWZDwt3c(Lcom/mimikko/user/function/changepsw/ChangePasswordActivity$1;Lcom/mimikko/user/beans/models/UserEntity;)V

    return-void
.end method
