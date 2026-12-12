.class public Lcom/mimikko/user/adapter/title/TitleMultipleEntity;
.super Ljava/lang/Object;
.source "TitleMultipleEntity.java"

# interfaces
.implements Lcom/chad/library/adapter/base/entity/MultiItemEntity;


# static fields
.field public static final CONTENT:I = 0x2

.field public static final TITLE:I = 0x1


# instance fields
.field public content:Lcom/mimikko/user/beans/UserTitle;

.field public type:I


# direct methods
.method public constructor <init>(ILcom/mimikko/user/beans/UserTitle;)V
    .locals 0

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 18
    iput p1, p0, Lcom/mimikko/user/adapter/title/TitleMultipleEntity;->type:I

    .line 19
    iput-object p2, p0, Lcom/mimikko/user/adapter/title/TitleMultipleEntity;->content:Lcom/mimikko/user/beans/UserTitle;

    return-void
.end method


# virtual methods
.method public getItemType()I
    .locals 1

    .line 25
    iget v0, p0, Lcom/mimikko/user/adapter/title/TitleMultipleEntity;->type:I

    return v0
.end method
