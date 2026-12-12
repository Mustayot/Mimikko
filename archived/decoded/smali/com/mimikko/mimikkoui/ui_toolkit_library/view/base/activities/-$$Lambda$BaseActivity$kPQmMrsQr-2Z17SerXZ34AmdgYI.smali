.class public final synthetic Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/-$$Lambda$BaseActivity$kPQmMrsQr-2Z17SerXZ34AmdgYI;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/functions/Function;


# static fields
.field public static final synthetic INSTANCE:Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/-$$Lambda$BaseActivity$kPQmMrsQr-2Z17SerXZ34AmdgYI;


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/-$$Lambda$BaseActivity$kPQmMrsQr-2Z17SerXZ34AmdgYI;

    invoke-direct {v0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/-$$Lambda$BaseActivity$kPQmMrsQr-2Z17SerXZ34AmdgYI;-><init>()V

    sput-object v0, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/-$$Lambda$BaseActivity$kPQmMrsQr-2Z17SerXZ34AmdgYI;->INSTANCE:Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/-$$Lambda$BaseActivity$kPQmMrsQr-2Z17SerXZ34AmdgYI;

    return-void
.end method

.method private synthetic constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Landroid/view/View;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseActivity;->lambda$kPQmMrsQr-2Z17SerXZ34AmdgYI(Landroid/view/View;)Lio/reactivex/ObservableSource;

    move-result-object p1

    return-object p1
.end method
