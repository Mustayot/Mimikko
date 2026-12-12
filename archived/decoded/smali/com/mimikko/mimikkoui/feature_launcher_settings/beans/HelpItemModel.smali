.class public Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HelpItemModel;
.super Ljava/lang/Object;
.source "HelpItemModel.java"


# static fields
.field public static final TYPE_CATEGORY:I = 0x3

.field public static final TYPE_ITEM:I = 0x1

.field public static final TYPE_ITEM_CATE:I = 0x2


# instance fields
.field public summary:Ljava/lang/String;

.field public title:Ljava/lang/String;

.field public type:I

.field public typeId:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static asCateItem(Ljava/lang/String;Ljava/lang/String;)Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HelpItemModel;
    .locals 2
    .param p0    # Ljava/lang/String;
        .annotation build Lio/reactivex/annotations/NonNull;
        .end annotation
    .end param

    .line 23
    new-instance v0, Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HelpItemModel;

    invoke-direct {v0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HelpItemModel;-><init>()V

    const/4 v1, 0x2

    .line 24
    iput v1, v0, Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HelpItemModel;->type:I

    .line 25
    iput-object p0, v0, Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HelpItemModel;->title:Ljava/lang/String;

    .line 26
    iput-object p1, v0, Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HelpItemModel;->typeId:Ljava/lang/String;

    return-object v0
.end method

.method public static asCategory(Ljava/lang/String;)Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HelpItemModel;
    .locals 2
    .param p0    # Ljava/lang/String;
        .annotation build Lio/reactivex/annotations/NonNull;
        .end annotation
    .end param

    .line 16
    new-instance v0, Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HelpItemModel;

    invoke-direct {v0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HelpItemModel;-><init>()V

    const/4 v1, 0x3

    .line 17
    iput v1, v0, Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HelpItemModel;->type:I

    .line 18
    iput-object p0, v0, Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HelpItemModel;->title:Ljava/lang/String;

    return-object v0
.end method

.method public static asItem(Ljava/lang/String;Ljava/lang/String;)Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HelpItemModel;
    .locals 2
    .param p0    # Ljava/lang/String;
        .annotation build Lio/reactivex/annotations/NonNull;
        .end annotation
    .end param
    .param p1    # Ljava/lang/String;
        .annotation build Lio/reactivex/annotations/NonNull;
        .end annotation
    .end param

    .line 31
    new-instance v0, Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HelpItemModel;

    invoke-direct {v0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HelpItemModel;-><init>()V

    const/4 v1, 0x1

    .line 32
    iput v1, v0, Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HelpItemModel;->type:I

    .line 33
    iput-object p0, v0, Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HelpItemModel;->title:Ljava/lang/String;

    .line 34
    iput-object p1, v0, Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HelpItemModel;->summary:Ljava/lang/String;

    return-object v0
.end method
