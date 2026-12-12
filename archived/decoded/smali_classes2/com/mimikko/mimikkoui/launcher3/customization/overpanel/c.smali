.class public Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/c;
.super Ljava/lang/Object;
.source "PanelItemModel.java"


# instance fields
.field private crr:I

.field private iconResId:I

.field private order:I

.field private title:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;III)V
    .locals 0

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 15
    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/c;->title:Ljava/lang/String;

    .line 16
    iput p2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/c;->iconResId:I

    .line 17
    iput p3, p0, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/c;->order:I

    .line 18
    iput p4, p0, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/c;->crr:I

    return-void
.end method


# virtual methods
.method public alI()I
    .locals 1

    .line 46
    iget v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/c;->crr:I

    return v0
.end method

.method public getIconResId()I
    .locals 1

    .line 30
    iget v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/c;->iconResId:I

    return v0
.end method

.method public getOrder()I
    .locals 1

    .line 38
    iget v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/c;->order:I

    return v0
.end method

.method public getTitle()Ljava/lang/String;
    .locals 1

    .line 22
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/c;->title:Ljava/lang/String;

    return-object v0
.end method

.method public lJ(I)V
    .locals 0

    .line 50
    iput p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/c;->crr:I

    return-void
.end method

.method public setIconResId(I)V
    .locals 0

    .line 34
    iput p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/c;->iconResId:I

    return-void
.end method

.method public setOrder(I)V
    .locals 0

    .line 42
    iput p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/c;->order:I

    return-void
.end method

.method public setTitle(Ljava/lang/String;)V
    .locals 0

    .line 26
    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/c;->title:Ljava/lang/String;

    return-void
.end method
