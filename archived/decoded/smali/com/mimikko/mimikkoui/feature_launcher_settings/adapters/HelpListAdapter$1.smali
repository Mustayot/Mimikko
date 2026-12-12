.class Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/HelpListAdapter$1;
.super Lcom/chad/library/adapter/base/util/MultiTypeDelegate;
.source "HelpListAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/HelpListAdapter;-><init>()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/chad/library/adapter/base/util/MultiTypeDelegate<",
        "Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HelpItemModel;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic caA:Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/HelpListAdapter;


# direct methods
.method constructor <init>(Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/HelpListAdapter;)V
    .locals 0

    .line 16
    iput-object p1, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/HelpListAdapter$1;->caA:Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/HelpListAdapter;

    invoke-direct {p0}, Lcom/chad/library/adapter/base/util/MultiTypeDelegate;-><init>()V

    return-void
.end method


# virtual methods
.method protected a(Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HelpItemModel;)I
    .locals 0

    .line 19
    iget p1, p1, Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HelpItemModel;->type:I

    return p1
.end method

.method protected synthetic getItemType(Ljava/lang/Object;)I
    .locals 0

    .line 16
    check-cast p1, Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HelpItemModel;

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/HelpListAdapter$1;->a(Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HelpItemModel;)I

    move-result p1

    return p1
.end method
