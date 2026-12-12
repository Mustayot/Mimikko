.class public final synthetic Lcom/mimikko/mimikkoui/feature_checkin/function/sign/-$$Lambda$SignActivity$gDo7fwoAmxJv_noRPyKoW-0qZE8;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field private final synthetic f$0:Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;

.field private final synthetic f$1:Z

.field private final synthetic f$2:Landroid/widget/TextView;

.field private final synthetic f$3:Landroid/view/View;


# direct methods
.method public synthetic constructor <init>(Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;ZLandroid/widget/TextView;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/-$$Lambda$SignActivity$gDo7fwoAmxJv_noRPyKoW-0qZE8;->f$0:Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;

    iput-boolean p2, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/-$$Lambda$SignActivity$gDo7fwoAmxJv_noRPyKoW-0qZE8;->f$1:Z

    iput-object p3, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/-$$Lambda$SignActivity$gDo7fwoAmxJv_noRPyKoW-0qZE8;->f$2:Landroid/widget/TextView;

    iput-object p4, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/-$$Lambda$SignActivity$gDo7fwoAmxJv_noRPyKoW-0qZE8;->f$3:Landroid/view/View;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .locals 6

    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/-$$Lambda$SignActivity$gDo7fwoAmxJv_noRPyKoW-0qZE8;->f$0:Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;

    iget-boolean v1, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/-$$Lambda$SignActivity$gDo7fwoAmxJv_noRPyKoW-0qZE8;->f$1:Z

    iget-object v2, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/-$$Lambda$SignActivity$gDo7fwoAmxJv_noRPyKoW-0qZE8;->f$2:Landroid/widget/TextView;

    iget-object v3, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/-$$Lambda$SignActivity$gDo7fwoAmxJv_noRPyKoW-0qZE8;->f$3:Landroid/view/View;

    move-object v4, p1

    move v5, p2

    invoke-static/range {v0 .. v5}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;->lambda$gDo7fwoAmxJv_noRPyKoW-0qZE8(Lcom/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity;ZLandroid/widget/TextView;Landroid/view/View;Landroid/content/DialogInterface;I)V

    return-void
.end method
