.class public final synthetic Lcom/mimikko/user/function/login/-$$Lambda$b$a$jlC3F62TAHSWvoCQCrks0trwz0s;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/functions/Consumer;


# instance fields
.field private final synthetic f$0:Lcom/mimikko/user/function/login/b$a;


# direct methods
.method public synthetic constructor <init>(Lcom/mimikko/user/function/login/b$a;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mimikko/user/function/login/-$$Lambda$b$a$jlC3F62TAHSWvoCQCrks0trwz0s;->f$0:Lcom/mimikko/user/function/login/b$a;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 1

    iget-object v0, p0, Lcom/mimikko/user/function/login/-$$Lambda$b$a$jlC3F62TAHSWvoCQCrks0trwz0s;->f$0:Lcom/mimikko/user/function/login/b$a;

    check-cast p1, Lcom/mimikko/user/beans/models/UserEntity;

    invoke-static {v0, p1}, Lcom/mimikko/user/function/login/b$a;->lambda$jlC3F62TAHSWvoCQCrks0trwz0s(Lcom/mimikko/user/function/login/b$a;Lcom/mimikko/user/beans/models/UserEntity;)V

    return-void
.end method
