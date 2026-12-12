.class synthetic Lcom/mimikko/mimikkoui/launcher3/customization/apphider/a$1;
.super Ljava/lang/Object;
.source "AppHiderPasswordPresenter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/mimikkoui/launcher3/customization/apphider/a;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1008
    name = null
.end annotation


# static fields
.field static final synthetic cnJ:[I


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 87
    invoke-static {}, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/States;->values()[Lcom/mimikko/mimikkoui/launcher3/customization/apphider/States;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/a$1;->cnJ:[I

    :try_start_0
    sget-object v0, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/a$1;->cnJ:[I

    sget-object v1, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/States;->New:Lcom/mimikko/mimikkoui/launcher3/customization/apphider/States;

    invoke-virtual {v1}, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/States;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_0
    .catch Ljava/lang/NoSuchFieldError; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :try_start_1
    sget-object v0, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/a$1;->cnJ:[I

    sget-object v1, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/States;->Normal:Lcom/mimikko/mimikkoui/launcher3/customization/apphider/States;

    invoke-virtual {v1}, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/States;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_1
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    :try_start_2
    sget-object v0, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/a$1;->cnJ:[I

    sget-object v1, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/States;->SwitchPatternMode:Lcom/mimikko/mimikkoui/launcher3/customization/apphider/States;

    invoke-virtual {v1}, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/States;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_2
    .catch Ljava/lang/NoSuchFieldError; {:try_start_2 .. :try_end_2} :catch_2

    :catch_2
    :try_start_3
    sget-object v0, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/a$1;->cnJ:[I

    sget-object v1, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/States;->NewConfirm:Lcom/mimikko/mimikkoui/launcher3/customization/apphider/States;

    invoke-virtual {v1}, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/States;->ordinal()I

    move-result v1

    const/4 v2, 0x4

    aput v2, v0, v1
    :try_end_3
    .catch Ljava/lang/NoSuchFieldError; {:try_start_3 .. :try_end_3} :catch_3

    :catch_3
    :try_start_4
    sget-object v0, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/a$1;->cnJ:[I

    sget-object v1, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/States;->Reset:Lcom/mimikko/mimikkoui/launcher3/customization/apphider/States;

    invoke-virtual {v1}, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/States;->ordinal()I

    move-result v1

    const/4 v2, 0x5

    aput v2, v0, v1
    :try_end_4
    .catch Ljava/lang/NoSuchFieldError; {:try_start_4 .. :try_end_4} :catch_4

    :catch_4
    return-void
.end method
