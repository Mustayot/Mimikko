.class public Lcom/mimikko/mimikkoui/note/model/db/NoteEntityDao$Properties;
.super Ljava/lang/Object;
.source "NoteEntityDao.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/mimikkoui/note/model/db/NoteEntityDao;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Properties"
.end annotation


# static fields
.field public static final czC:Ldef/chy;

.field public static final czE:Ldef/chy;

.field public static final czF:Ldef/chy;

.field public static final czG:Ldef/chy;

.field public static final czH:Ldef/chy;

.field public static final czI:Ldef/chy;

.field public static final czJ:Ldef/chy;

.field public static final czK:Ldef/chy;

.field public static final czL:Ldef/chy;

.field public static final czM:Ldef/chy;

.field public static final czN:Ldef/chy;

.field public static final czO:Ldef/chy;

.field public static final czP:Ldef/chy;

.field public static final czQ:Ldef/chy;

.field public static final czR:Ldef/chy;


# direct methods
.method static constructor <clinit>()V
    .locals 13

    .line 27
    new-instance v6, Ldef/chy;

    const-class v2, Ljava/lang/Long;

    const-string v3, "id"

    const-string v5, "_id"

    const/4 v1, 0x0

    const/4 v4, 0x1

    move-object v0, v6

    invoke-direct/range {v0 .. v5}, Ldef/chy;-><init>(ILjava/lang/Class;Ljava/lang/String;ZLjava/lang/String;)V

    sput-object v6, Lcom/mimikko/mimikkoui/note/model/db/NoteEntityDao$Properties;->czC:Ldef/chy;

    .line 28
    new-instance v0, Ldef/chy;

    const-class v9, Ljava/lang/String;

    const-string v10, "title"

    const-string v12, "title"

    const/4 v8, 0x1

    const/4 v11, 0x0

    move-object v7, v0

    invoke-direct/range {v7 .. v12}, Ldef/chy;-><init>(ILjava/lang/Class;Ljava/lang/String;ZLjava/lang/String;)V

    sput-object v0, Lcom/mimikko/mimikkoui/note/model/db/NoteEntityDao$Properties;->czE:Ldef/chy;

    .line 29
    new-instance v0, Ldef/chy;

    sget-object v3, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    const-string v4, "createTime"

    const-string v6, "createTime"

    const/4 v2, 0x2

    const/4 v5, 0x0

    move-object v1, v0

    invoke-direct/range {v1 .. v6}, Ldef/chy;-><init>(ILjava/lang/Class;Ljava/lang/String;ZLjava/lang/String;)V

    sput-object v0, Lcom/mimikko/mimikkoui/note/model/db/NoteEntityDao$Properties;->czF:Ldef/chy;

    .line 30
    new-instance v0, Ldef/chy;

    sget-object v9, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    const-string v10, "updateTime"

    const-string v12, "updateTime"

    const/4 v8, 0x3

    move-object v7, v0

    invoke-direct/range {v7 .. v12}, Ldef/chy;-><init>(ILjava/lang/Class;Ljava/lang/String;ZLjava/lang/String;)V

    sput-object v0, Lcom/mimikko/mimikkoui/note/model/db/NoteEntityDao$Properties;->czG:Ldef/chy;

    .line 31
    new-instance v0, Ldef/chy;

    sget-object v3, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const-string v4, "type"

    const-string v6, "type"

    const/4 v2, 0x4

    move-object v1, v0

    invoke-direct/range {v1 .. v6}, Ldef/chy;-><init>(ILjava/lang/Class;Ljava/lang/String;ZLjava/lang/String;)V

    sput-object v0, Lcom/mimikko/mimikkoui/note/model/db/NoteEntityDao$Properties;->czH:Ldef/chy;

    .line 32
    new-instance v0, Ldef/chy;

    sget-object v9, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    const-string v10, "parentId"

    const-string v12, "parentId"

    const/4 v8, 0x5

    move-object v7, v0

    invoke-direct/range {v7 .. v12}, Ldef/chy;-><init>(ILjava/lang/Class;Ljava/lang/String;ZLjava/lang/String;)V

    sput-object v0, Lcom/mimikko/mimikkoui/note/model/db/NoteEntityDao$Properties;->czI:Ldef/chy;

    .line 33
    new-instance v0, Ldef/chy;

    const-class v3, Ljava/lang/String;

    const-string v4, "path"

    const-string v6, "path"

    const/4 v2, 0x6

    move-object v1, v0

    invoke-direct/range {v1 .. v6}, Ldef/chy;-><init>(ILjava/lang/Class;Ljava/lang/String;ZLjava/lang/String;)V

    sput-object v0, Lcom/mimikko/mimikkoui/note/model/db/NoteEntityDao$Properties;->czJ:Ldef/chy;

    .line 34
    new-instance v0, Ldef/chy;

    sget-object v9, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const-string v10, "childNum"

    const-string v12, "childNum"

    const/4 v8, 0x7

    move-object v7, v0

    invoke-direct/range {v7 .. v12}, Ldef/chy;-><init>(ILjava/lang/Class;Ljava/lang/String;ZLjava/lang/String;)V

    sput-object v0, Lcom/mimikko/mimikkoui/note/model/db/NoteEntityDao$Properties;->czK:Ldef/chy;

    .line 35
    new-instance v0, Ldef/chy;

    sget-object v3, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    const-string v4, "contentId"

    const-string v6, "contentId"

    const/16 v2, 0x8

    move-object v1, v0

    invoke-direct/range {v1 .. v6}, Ldef/chy;-><init>(ILjava/lang/Class;Ljava/lang/String;ZLjava/lang/String;)V

    sput-object v0, Lcom/mimikko/mimikkoui/note/model/db/NoteEntityDao$Properties;->czL:Ldef/chy;

    .line 36
    new-instance v0, Ldef/chy;

    const-class v9, Ljava/lang/String;

    const-string v10, "letterId"

    const-string v12, "letterId"

    const/16 v8, 0x9

    move-object v7, v0

    invoke-direct/range {v7 .. v12}, Ldef/chy;-><init>(ILjava/lang/Class;Ljava/lang/String;ZLjava/lang/String;)V

    sput-object v0, Lcom/mimikko/mimikkoui/note/model/db/NoteEntityDao$Properties;->czM:Ldef/chy;

    .line 37
    new-instance v0, Ldef/chy;

    sget-object v3, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const-string v4, "cate"

    const-string v6, "cate"

    const/16 v2, 0xa

    move-object v1, v0

    invoke-direct/range {v1 .. v6}, Ldef/chy;-><init>(ILjava/lang/Class;Ljava/lang/String;ZLjava/lang/String;)V

    sput-object v0, Lcom/mimikko/mimikkoui/note/model/db/NoteEntityDao$Properties;->czN:Ldef/chy;

    .line 38
    new-instance v0, Ldef/chy;

    sget-object v9, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    const-string v10, "deleted"

    const-string v12, "deleted"

    const/16 v8, 0xb

    move-object v7, v0

    invoke-direct/range {v7 .. v12}, Ldef/chy;-><init>(ILjava/lang/Class;Ljava/lang/String;ZLjava/lang/String;)V

    sput-object v0, Lcom/mimikko/mimikkoui/note/model/db/NoteEntityDao$Properties;->czO:Ldef/chy;

    .line 39
    new-instance v0, Ldef/chy;

    sget-object v3, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    const-string v4, "locked"

    const-string v6, "locked"

    const/16 v2, 0xc

    move-object v1, v0

    invoke-direct/range {v1 .. v6}, Ldef/chy;-><init>(ILjava/lang/Class;Ljava/lang/String;ZLjava/lang/String;)V

    sput-object v0, Lcom/mimikko/mimikkoui/note/model/db/NoteEntityDao$Properties;->czP:Ldef/chy;

    .line 40
    new-instance v0, Ldef/chy;

    sget-object v9, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const-string v10, "flag"

    const-string v12, "flag"

    const/16 v8, 0xd

    move-object v7, v0

    invoke-direct/range {v7 .. v12}, Ldef/chy;-><init>(ILjava/lang/Class;Ljava/lang/String;ZLjava/lang/String;)V

    sput-object v0, Lcom/mimikko/mimikkoui/note/model/db/NoteEntityDao$Properties;->czQ:Ldef/chy;

    .line 41
    new-instance v0, Ldef/chy;

    const-class v3, Ljava/lang/String;

    const-string v4, "tag"

    const-string v6, "tag"

    const/16 v2, 0xe

    move-object v1, v0

    invoke-direct/range {v1 .. v6}, Ldef/chy;-><init>(ILjava/lang/Class;Ljava/lang/String;ZLjava/lang/String;)V

    sput-object v0, Lcom/mimikko/mimikkoui/note/model/db/NoteEntityDao$Properties;->czR:Ldef/chy;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
