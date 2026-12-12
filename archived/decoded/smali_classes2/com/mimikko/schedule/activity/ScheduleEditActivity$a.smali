.class Lcom/mimikko/schedule/activity/ScheduleEditActivity$a;
.super Ljava/lang/Object;
.source "ScheduleEditActivity.java"

# interfaces
.implements Landroid/text/TextWatcher;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/schedule/activity/ScheduleEditActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "a"
.end annotation


# instance fields
.field ddc:I

.field final synthetic ddd:Lcom/mimikko/schedule/activity/ScheduleEditActivity;


# direct methods
.method private constructor <init>(Lcom/mimikko/schedule/activity/ScheduleEditActivity;)V
    .locals 0

    .line 701
    iput-object p1, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity$a;->ddd:Lcom/mimikko/schedule/activity/ScheduleEditActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/mimikko/schedule/activity/ScheduleEditActivity;Lcom/mimikko/schedule/activity/ScheduleEditActivity$1;)V
    .locals 0

    .line 701
    invoke-direct {p0, p1}, Lcom/mimikko/schedule/activity/ScheduleEditActivity$a;-><init>(Lcom/mimikko/schedule/activity/ScheduleEditActivity;)V

    return-void
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .locals 3

    .line 716
    invoke-interface {p1}, Landroid/text/Editable;->length()I

    move-result v0

    if-lez v0, :cond_1

    .line 717
    iget v0, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity$a;->ddc:I

    if-nez v0, :cond_0

    invoke-interface {p1}, Landroid/text/Editable;->length()I

    move-result v0

    if-lez v0, :cond_0

    .line 718
    iget-object v0, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity$a;->ddd:Lcom/mimikko/schedule/activity/ScheduleEditActivity;

    iget-object v1, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity$a;->ddd:Lcom/mimikko/schedule/activity/ScheduleEditActivity;

    sget v2, Lcom/mimikko/schedule/c$i;->iv_schedule_title_icon:I

    invoke-virtual {v1, v2}, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->a(Lcom/mimikko/schedule/activity/ScheduleEditActivity;Landroid/view/View;)V

    .line 720
    :cond_0
    iget-object v0, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity$a;->ddd:Lcom/mimikko/schedule/activity/ScheduleEditActivity;

    sget v1, Lcom/mimikko/schedule/c$i;->iv_schedule_title_icon:I

    invoke-virtual {v0, v1}, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iget-object v1, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity$a;->ddd:Lcom/mimikko/schedule/activity/ScheduleEditActivity;

    invoke-static {v1}, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->a(Lcom/mimikko/schedule/activity/ScheduleEditActivity;)I

    move-result v1

    invoke-static {v0, v1}, Ldef/bhs;->a(Landroid/widget/ImageView;I)V

    .line 721
    iget-object v0, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity$a;->ddd:Lcom/mimikko/schedule/activity/ScheduleEditActivity;

    sget v1, Lcom/mimikko/schedule/c$i;->iv_schedule_title_text:I

    invoke-virtual {v0, v1}, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity$a;->ddd:Lcom/mimikko/schedule/activity/ScheduleEditActivity;

    invoke-static {v1}, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->a(Lcom/mimikko/schedule/activity/ScheduleEditActivity;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 723
    :cond_1
    invoke-interface {p1}, Landroid/text/Editable;->length()I

    move-result p1

    if-gtz p1, :cond_2

    .line 724
    iget-object p1, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity$a;->ddd:Lcom/mimikko/schedule/activity/ScheduleEditActivity;

    sget v0, Lcom/mimikko/schedule/c$i;->iv_schedule_title_icon:I

    invoke-virtual {p1, v0}, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iget-object v0, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity$a;->ddd:Lcom/mimikko/schedule/activity/ScheduleEditActivity;

    sget v1, Lcom/mimikko/schedule/c$f;->textColorGray:I

    invoke-static {v0, v1}, Landroid/support/v4/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v0

    invoke-static {p1, v0}, Ldef/bhs;->a(Landroid/widget/ImageView;I)V

    .line 725
    iget-object p1, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity$a;->ddd:Lcom/mimikko/schedule/activity/ScheduleEditActivity;

    sget v0, Lcom/mimikko/schedule/c$i;->iv_schedule_title_text:I

    invoke-virtual {p1, v0}, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iget-object v0, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity$a;->ddd:Lcom/mimikko/schedule/activity/ScheduleEditActivity;

    sget v1, Lcom/mimikko/schedule/c$f;->textColorGray:I

    invoke-static {v0, v1}, Landroid/support/v4/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 727
    :cond_2
    iget-object p1, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity$a;->ddd:Lcom/mimikko/schedule/activity/ScheduleEditActivity;

    invoke-static {p1}, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->c(Lcom/mimikko/schedule/activity/ScheduleEditActivity;)Landroid/widget/TextView;

    move-result-object p1

    iget-object v0, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity$a;->ddd:Lcom/mimikko/schedule/activity/ScheduleEditActivity;

    invoke-static {v0}, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->b(Lcom/mimikko/schedule/activity/ScheduleEditActivity;)Landroid/widget/EditText;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 728
    iget-object p1, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity$a;->ddd:Lcom/mimikko/schedule/activity/ScheduleEditActivity;

    iget-object p1, p1, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->dcB:Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;

    iget-object v0, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity$a;->ddd:Lcom/mimikko/schedule/activity/ScheduleEditActivity;

    invoke-static {v0}, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->b(Lcom/mimikko/schedule/activity/ScheduleEditActivity;)Landroid/widget/EditText;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->setDoc(Ljava/lang/String;)V

    .line 729
    iget-object p1, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity$a;->ddd:Lcom/mimikko/schedule/activity/ScheduleEditActivity;

    invoke-static {p1}, Lcom/mimikko/schedule/activity/ScheduleEditActivity;->d(Lcom/mimikko/schedule/activity/ScheduleEditActivity;)V

    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    .line 707
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result p1

    iput p1, p0, Lcom/mimikko/schedule/activity/ScheduleEditActivity$a;->ddc:I

    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    return-void
.end method
