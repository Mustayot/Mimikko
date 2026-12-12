.class public final synthetic Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/-$$Lambda$HelpActivity$mpEl0KNfPEX0Q1BZE7T2Du-inOQ;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/functions/BiFunction;


# instance fields
.field private final synthetic f$0:Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpActivity;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/-$$Lambda$HelpActivity$mpEl0KNfPEX0Q1BZE7T2Du-inOQ;->f$0:Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpActivity;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/-$$Lambda$HelpActivity$mpEl0KNfPEX0Q1BZE7T2Du-inOQ;->f$0:Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpActivity;

    check-cast p1, Lcom/mimikko/common/bean/d;

    check-cast p2, Lcom/mimikko/common/bean/d;

    invoke-static {v0, p1, p2}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpActivity;->lambda$mpEl0KNfPEX0Q1BZE7T2Du-inOQ(Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpActivity;Lcom/mimikko/common/bean/d;Lcom/mimikko/common/bean/d;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method
