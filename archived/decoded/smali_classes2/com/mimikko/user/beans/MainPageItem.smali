.class public Lcom/mimikko/user/beans/MainPageItem;
.super Ljava/lang/Object;
.source "MainPageItem.java"


# instance fields
.field private desc:Ljava/lang/String;

.field private resId:I

.field private type:I


# direct methods
.method public constructor <init>(ILjava/lang/String;I)V
    .locals 0

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 15
    iput p1, p0, Lcom/mimikko/user/beans/MainPageItem;->resId:I

    .line 16
    iput-object p2, p0, Lcom/mimikko/user/beans/MainPageItem;->desc:Ljava/lang/String;

    .line 17
    iput p3, p0, Lcom/mimikko/user/beans/MainPageItem;->type:I

    return-void
.end method


# virtual methods
.method public getDesc()Ljava/lang/String;
    .locals 1

    .line 30
    iget-object v0, p0, Lcom/mimikko/user/beans/MainPageItem;->desc:Ljava/lang/String;

    return-object v0
.end method

.method public getResId()I
    .locals 1

    .line 22
    iget v0, p0, Lcom/mimikko/user/beans/MainPageItem;->resId:I

    return v0
.end method

.method public getType()I
    .locals 1

    .line 38
    iget v0, p0, Lcom/mimikko/user/beans/MainPageItem;->type:I

    return v0
.end method

.method public setDesc(Ljava/lang/String;)V
    .locals 0

    .line 34
    iput-object p1, p0, Lcom/mimikko/user/beans/MainPageItem;->desc:Ljava/lang/String;

    return-void
.end method

.method public setResId(I)V
    .locals 0

    .line 26
    iput p1, p0, Lcom/mimikko/user/beans/MainPageItem;->resId:I

    return-void
.end method

.method public setType(I)V
    .locals 0

    .line 42
    iput p1, p0, Lcom/mimikko/user/beans/MainPageItem;->type:I

    return-void
.end method
