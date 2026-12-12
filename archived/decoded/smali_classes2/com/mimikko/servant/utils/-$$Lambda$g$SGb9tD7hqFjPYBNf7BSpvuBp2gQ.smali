.class public final synthetic Lcom/mimikko/servant/utils/-$$Lambda$g$SGb9tD7hqFjPYBNf7BSpvuBp2gQ;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/functions/Function;


# instance fields
.field private final synthetic f$0:Ljava/lang/String;

.field private final synthetic f$1:Lcom/mimikko/servant/beans/PackageInfo;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/String;Lcom/mimikko/servant/beans/PackageInfo;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mimikko/servant/utils/-$$Lambda$g$SGb9tD7hqFjPYBNf7BSpvuBp2gQ;->f$0:Ljava/lang/String;

    iput-object p2, p0, Lcom/mimikko/servant/utils/-$$Lambda$g$SGb9tD7hqFjPYBNf7BSpvuBp2gQ;->f$1:Lcom/mimikko/servant/beans/PackageInfo;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    iget-object v0, p0, Lcom/mimikko/servant/utils/-$$Lambda$g$SGb9tD7hqFjPYBNf7BSpvuBp2gQ;->f$0:Ljava/lang/String;

    iget-object v1, p0, Lcom/mimikko/servant/utils/-$$Lambda$g$SGb9tD7hqFjPYBNf7BSpvuBp2gQ;->f$1:Lcom/mimikko/servant/beans/PackageInfo;

    check-cast p1, Ljava/util/Map;

    invoke-static {v0, v1, p1}, Lcom/mimikko/servant/utils/g;->lambda$SGb9tD7hqFjPYBNf7BSpvuBp2gQ(Ljava/lang/String;Lcom/mimikko/servant/beans/PackageInfo;Ljava/util/Map;)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method
