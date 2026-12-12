.class public Lcom/mimikko/servant/utils/h;
.super Ljava/lang/Object;
.source "ViewMatrixConverter.java"

# interfaces
.implements Lio/requery/d;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lio/requery/d<",
        "Lcom/mimikko/servant/beans/ViewMatrix;",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lcom/mimikko/servant/beans/ViewMatrix;)Ljava/lang/String;
    .locals 3

    .line 33
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    if-eqz p1, :cond_1

    .line 34
    invoke-virtual {p1}, Lcom/mimikko/servant/beans/ViewMatrix;->getTr()[F

    move-result-object v1

    if-eqz v1, :cond_1

    const/4 v1, 0x0

    .line 35
    :goto_0
    invoke-virtual {p1}, Lcom/mimikko/servant/beans/ViewMatrix;->getTr()[F

    move-result-object v2

    array-length v2, v2

    if-ge v1, v2, :cond_1

    if-lez v1, :cond_0

    const-string v2, ","

    .line 37
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 39
    :cond_0
    invoke-virtual {p1}, Lcom/mimikko/servant/beans/ViewMatrix;->getTr()[F

    move-result-object v2

    aget v2, v2, v1

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 42
    :cond_1
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public c(Ljava/lang/Class;Ljava/lang/String;)Lcom/mimikko/servant/beans/ViewMatrix;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "+",
            "Lcom/mimikko/servant/beans/ViewMatrix;",
            ">;",
            "Ljava/lang/String;",
            ")",
            "Lcom/mimikko/servant/beans/ViewMatrix;"
        }
    .end annotation

    .line 47
    new-instance p1, Lcom/mimikko/servant/beans/ViewMatrix;

    invoke-direct {p1}, Lcom/mimikko/servant/beans/ViewMatrix;-><init>()V

    .line 48
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, ","

    .line 49
    invoke-virtual {p2, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p2

    .line 50
    array-length v0, p2

    new-array v0, v0, [F

    const/4 v1, 0x0

    .line 51
    :goto_0
    array-length v2, p2

    if-ge v1, v2, :cond_0

    .line 52
    aget-object v2, p2, v1

    invoke-static {v2}, Ljava/lang/Float;->valueOf(Ljava/lang/String;)Ljava/lang/Float;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Float;->floatValue()F

    move-result v2

    aput v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 54
    :cond_0
    invoke-virtual {p1, v0}, Lcom/mimikko/servant/beans/ViewMatrix;->setTr([F)V

    :cond_1
    return-object p1
.end method

.method public synthetic convertToMapped(Ljava/lang/Class;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 14
    check-cast p2, Ljava/lang/String;

    invoke-virtual {p0, p1, p2}, Lcom/mimikko/servant/utils/h;->c(Ljava/lang/Class;Ljava/lang/String;)Lcom/mimikko/servant/beans/ViewMatrix;

    move-result-object p1

    return-object p1
.end method

.method public synthetic convertToPersisted(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 14
    check-cast p1, Lcom/mimikko/servant/beans/ViewMatrix;

    invoke-virtual {p0, p1}, Lcom/mimikko/servant/utils/h;->a(Lcom/mimikko/servant/beans/ViewMatrix;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getMappedType()Ljava/lang/Class;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Class<",
            "Lcom/mimikko/servant/beans/ViewMatrix;",
            ">;"
        }
    .end annotation

    .line 17
    const-class v0, Lcom/mimikko/servant/beans/ViewMatrix;

    return-object v0
.end method

.method public getPersistedSize()Ljava/lang/Integer;
    .locals 1
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation

    const/4 v0, 0x0

    return-object v0
.end method

.method public getPersistedType()Ljava/lang/Class;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Class<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 22
    const-class v0, Ljava/lang/String;

    return-object v0
.end method
