.class synthetic Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoCellLayout$1;
.super Ljava/lang/Object;
.source "MimikkoCellLayout.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoCellLayout;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1008
    name = null
.end annotation


# static fields
.field static final synthetic ctQ:[I


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 136
    invoke-static {}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoCellLayout$State;->values()[Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoCellLayout$State;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoCellLayout$1;->ctQ:[I

    :try_start_0
    sget-object v0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoCellLayout$1;->ctQ:[I

    sget-object v1, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoCellLayout$State;->EDIT_ADD_EMPTY:Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoCellLayout$State;

    invoke-virtual {v1}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoCellLayout$State;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_0
    .catch Ljava/lang/NoSuchFieldError; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :try_start_1
    sget-object v0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoCellLayout$1;->ctQ:[I

    sget-object v1, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoCellLayout$State;->EDIT_ADD_SERVANT:Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoCellLayout$State;

    invoke-virtual {v1}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoCellLayout$State;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_1
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    return-void
.end method
