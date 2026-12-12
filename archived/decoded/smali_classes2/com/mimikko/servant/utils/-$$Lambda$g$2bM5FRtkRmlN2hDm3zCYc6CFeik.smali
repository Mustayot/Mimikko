.class public final synthetic Lcom/mimikko/servant/utils/-$$Lambda$g$2bM5FRtkRmlN2hDm3zCYc6CFeik;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ldef/jr;


# instance fields
.field private final synthetic f$0:Ljava/lang/String;

.field private final synthetic f$1:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mimikko/servant/utils/-$$Lambda$g$2bM5FRtkRmlN2hDm3zCYc6CFeik;->f$0:Ljava/lang/String;

    iput-object p2, p0, Lcom/mimikko/servant/utils/-$$Lambda$g$2bM5FRtkRmlN2hDm3zCYc6CFeik;->f$1:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .locals 2

    iget-object v0, p0, Lcom/mimikko/servant/utils/-$$Lambda$g$2bM5FRtkRmlN2hDm3zCYc6CFeik;->f$0:Ljava/lang/String;

    iget-object v1, p0, Lcom/mimikko/servant/utils/-$$Lambda$g$2bM5FRtkRmlN2hDm3zCYc6CFeik;->f$1:Ljava/lang/String;

    check-cast p1, Lcom/mimikko/servant/models/ServantActionEntity;

    invoke-static {v0, v1, p1}, Lcom/mimikko/servant/utils/g;->lambda$2bM5FRtkRmlN2hDm3zCYc6CFeik(Ljava/lang/String;Ljava/lang/String;Lcom/mimikko/servant/models/ServantActionEntity;)Z

    move-result p1

    return p1
.end method
