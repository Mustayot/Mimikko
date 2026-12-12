.class public final synthetic Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/-$$Lambda$BaseActivity$2xwCX6xl8JoRvrxUT4WDhiiLMGw;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/functions/Function;


# instance fields
.field private final synthetic f$0:Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseActivity;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/-$$Lambda$BaseActivity$2xwCX6xl8JoRvrxUT4WDhiiLMGw;->f$0:Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseActivity;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iget-object v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/-$$Lambda$BaseActivity$2xwCX6xl8JoRvrxUT4WDhiiLMGw;->f$0:Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseActivity;

    check-cast p1, Ljava/lang/Integer;

    invoke-static {v0, p1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseActivity;->lambda$2xwCX6xl8JoRvrxUT4WDhiiLMGw(Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseActivity;Ljava/lang/Integer;)Lio/reactivex/ObservableSource;

    move-result-object p1

    return-object p1
.end method
