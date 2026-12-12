.class public final synthetic Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/-$$Lambda$c$8KIY26zS4TVg7PEZmnDI1VoG3-k;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ldef/is;


# instance fields
.field private final synthetic f$0:Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/c;

.field private final synthetic f$1:Z

.field private final synthetic f$2:Z


# direct methods
.method public synthetic constructor <init>(Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/c;ZZ)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/-$$Lambda$c$8KIY26zS4TVg7PEZmnDI1VoG3-k;->f$0:Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/c;

    iput-boolean p2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/-$$Lambda$c$8KIY26zS4TVg7PEZmnDI1VoG3-k;->f$1:Z

    iput-boolean p3, p0, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/-$$Lambda$c$8KIY26zS4TVg7PEZmnDI1VoG3-k;->f$2:Z

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/-$$Lambda$c$8KIY26zS4TVg7PEZmnDI1VoG3-k;->f$0:Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/c;

    iget-boolean v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/-$$Lambda$c$8KIY26zS4TVg7PEZmnDI1VoG3-k;->f$1:Z

    iget-boolean v2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/-$$Lambda$c$8KIY26zS4TVg7PEZmnDI1VoG3-k;->f$2:Z

    check-cast p1, Ldef/ayz;

    invoke-static {v0, v1, v2, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/c;->lambda$8KIY26zS4TVg7PEZmnDI1VoG3-k(Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/c;ZZLdef/ayz;)Lcom/android/launcher3/widget/f;

    move-result-object p1

    return-object p1
.end method
