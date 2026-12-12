.class final Lcom/mimikko/user/beans/models/ThemeInfoEntity$8;
.super Ljava/lang/Object;
.source "ThemeInfoEntity.java"

# interfaces
.implements Lio/requery/proxy/p;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/user/beans/models/ThemeInfoEntity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lio/requery/proxy/p<",
        "Lcom/mimikko/user/beans/models/ThemeInfoEntity;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 144
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public get(Lcom/mimikko/user/beans/models/ThemeInfoEntity;)Ljava/lang/Integer;
    .locals 0

    .line 147
    iget p1, p1, Lcom/mimikko/user/beans/models/ThemeInfoEntity;->skinType:I

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic get(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 144
    check-cast p1, Lcom/mimikko/user/beans/models/ThemeInfoEntity;

    invoke-virtual {p0, p1}, Lcom/mimikko/user/beans/models/ThemeInfoEntity$8;->get(Lcom/mimikko/user/beans/models/ThemeInfoEntity;)Ljava/lang/Integer;

    move-result-object p1

    return-object p1
.end method

.method public getInt(Lcom/mimikko/user/beans/models/ThemeInfoEntity;)I
    .locals 0

    .line 157
    iget p1, p1, Lcom/mimikko/user/beans/models/ThemeInfoEntity;->skinType:I

    return p1
.end method

.method public bridge synthetic getInt(Ljava/lang/Object;)I
    .locals 0

    .line 144
    check-cast p1, Lcom/mimikko/user/beans/models/ThemeInfoEntity;

    invoke-virtual {p0, p1}, Lcom/mimikko/user/beans/models/ThemeInfoEntity$8;->getInt(Lcom/mimikko/user/beans/models/ThemeInfoEntity;)I

    move-result p1

    return p1
.end method

.method public set(Lcom/mimikko/user/beans/models/ThemeInfoEntity;Ljava/lang/Integer;)V
    .locals 0

    .line 152
    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    iput p2, p1, Lcom/mimikko/user/beans/models/ThemeInfoEntity;->skinType:I

    return-void
.end method

.method public bridge synthetic set(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 0

    .line 144
    check-cast p1, Lcom/mimikko/user/beans/models/ThemeInfoEntity;

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p0, p1, p2}, Lcom/mimikko/user/beans/models/ThemeInfoEntity$8;->set(Lcom/mimikko/user/beans/models/ThemeInfoEntity;Ljava/lang/Integer;)V

    return-void
.end method

.method public setInt(Lcom/mimikko/user/beans/models/ThemeInfoEntity;I)V
    .locals 0

    .line 162
    iput p2, p1, Lcom/mimikko/user/beans/models/ThemeInfoEntity;->skinType:I

    return-void
.end method

.method public bridge synthetic setInt(Ljava/lang/Object;I)V
    .locals 0

    .line 144
    check-cast p1, Lcom/mimikko/user/beans/models/ThemeInfoEntity;

    invoke-virtual {p0, p1, p2}, Lcom/mimikko/user/beans/models/ThemeInfoEntity$8;->setInt(Lcom/mimikko/user/beans/models/ThemeInfoEntity;I)V

    return-void
.end method
