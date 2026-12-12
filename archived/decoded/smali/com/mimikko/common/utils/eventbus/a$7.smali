.class Lcom/mimikko/common/utils/eventbus/a$7;
.super Ljava/lang/Object;
.source "RxBus.java"

# interfaces
.implements Lio/reactivex/functions/Consumer;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/common/utils/eventbus/a;->ao(Ljava/lang/Object;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lio/reactivex/functions/Consumer<",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic bMB:Ljava/lang/Object;

.field final synthetic bMx:Lcom/mimikko/common/utils/eventbus/a;


# direct methods
.method constructor <init>(Lcom/mimikko/common/utils/eventbus/a;Ljava/lang/Object;)V
    .locals 0

    .line 133
    iput-object p1, p0, Lcom/mimikko/common/utils/eventbus/a$7;->bMx:Lcom/mimikko/common/utils/eventbus/a;

    iput-object p2, p0, Lcom/mimikko/common/utils/eventbus/a$7;->bMB:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public accept(Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 137
    iget-object p1, p0, Lcom/mimikko/common/utils/eventbus/a$7;->bMx:Lcom/mimikko/common/utils/eventbus/a;

    iget-object v0, p0, Lcom/mimikko/common/utils/eventbus/a$7;->bMB:Ljava/lang/Object;

    invoke-virtual {p1, v0}, Lcom/mimikko/common/utils/eventbus/a;->ap(Ljava/lang/Object;)V

    return-void
.end method
