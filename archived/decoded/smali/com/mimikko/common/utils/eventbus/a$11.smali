.class Lcom/mimikko/common/utils/eventbus/a$11;
.super Ljava/lang/Object;
.source "RxBus.java"

# interfaces
.implements Lio/reactivex/functions/Consumer;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/common/utils/eventbus/a;->ap(Ljava/lang/Object;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lio/reactivex/functions/Consumer<",
        "Ljava/lang/reflect/Method;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic bMx:Lcom/mimikko/common/utils/eventbus/a;

.field final synthetic bMz:Ljava/lang/Object;


# direct methods
.method constructor <init>(Lcom/mimikko/common/utils/eventbus/a;Ljava/lang/Object;)V
    .locals 0

    .line 179
    iput-object p1, p0, Lcom/mimikko/common/utils/eventbus/a$11;->bMx:Lcom/mimikko/common/utils/eventbus/a;

    iput-object p2, p0, Lcom/mimikko/common/utils/eventbus/a$11;->bMz:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Ljava/lang/reflect/Method;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 182
    iget-object v0, p0, Lcom/mimikko/common/utils/eventbus/a$11;->bMx:Lcom/mimikko/common/utils/eventbus/a;

    iget-object v1, p0, Lcom/mimikko/common/utils/eventbus/a$11;->bMz:Ljava/lang/Object;

    invoke-virtual {v0, p1, v1}, Lcom/mimikko/common/utils/eventbus/a;->a(Ljava/lang/reflect/Method;Ljava/lang/Object;)V

    .line 183
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "RxBus register accept "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/mimikko/common/utils/eventbus/a$11;->bMz:Ljava/lang/Object;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", method="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ldef/bjm;->d(Ljava/lang/String;)V

    return-void
.end method

.method public synthetic accept(Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 179
    check-cast p1, Ljava/lang/reflect/Method;

    invoke-virtual {p0, p1}, Lcom/mimikko/common/utils/eventbus/a$11;->a(Ljava/lang/reflect/Method;)V

    return-void
.end method
