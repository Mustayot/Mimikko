.class final Lcom/mimikko/user/beans/models/ThemeInfoEntity$2;
.super Ljava/lang/Object;
.source "ThemeInfoEntity.java"

# interfaces
.implements Lio/requery/proxy/y;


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
        "Lio/requery/proxy/y<",
        "Lcom/mimikko/user/beans/models/ThemeInfoEntity;",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic get(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 27
    check-cast p1, Lcom/mimikko/user/beans/models/ThemeInfoEntity;

    invoke-virtual {p0, p1}, Lcom/mimikko/user/beans/models/ThemeInfoEntity$2;->get(Lcom/mimikko/user/beans/models/ThemeInfoEntity;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public get(Lcom/mimikko/user/beans/models/ThemeInfoEntity;)Ljava/lang/String;
    .locals 0

    .line 30
    iget-object p1, p1, Lcom/mimikko/user/beans/models/ThemeInfoEntity;->themeId:Ljava/lang/String;

    return-object p1
.end method

.method public set(Lcom/mimikko/user/beans/models/ThemeInfoEntity;Ljava/lang/String;)V
    .locals 0

    .line 35
    iput-object p2, p1, Lcom/mimikko/user/beans/models/ThemeInfoEntity;->themeId:Ljava/lang/String;

    return-void
.end method

.method public bridge synthetic set(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 0

    .line 27
    check-cast p1, Lcom/mimikko/user/beans/models/ThemeInfoEntity;

    check-cast p2, Ljava/lang/String;

    invoke-virtual {p0, p1, p2}, Lcom/mimikko/user/beans/models/ThemeInfoEntity$2;->set(Lcom/mimikko/user/beans/models/ThemeInfoEntity;Ljava/lang/String;)V

    return-void
.end method
