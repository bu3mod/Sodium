.class public final Lshim/util/StringJoiner;
.super Ljava/lang/Object;
.source "StringJoiner.java"


# instance fields
.field private final delim:Ljava/lang/CharSequence;

.field private first:Z

.field private final sb:Ljava/lang/StringBuilder;


# direct methods
.method public constructor <init>(Ljava/lang/CharSequence;)V
    .locals 1

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iput-object v0, p0, Lshim/util/StringJoiner;->sb:Ljava/lang/StringBuilder;

    .line 5
    const/4 v0, 0x1

    iput-boolean v0, p0, Lshim/util/StringJoiner;->first:Z

    .line 6
    iput-object p1, p0, Lshim/util/StringJoiner;->delim:Ljava/lang/CharSequence;

    return-void
.end method


# virtual methods
.method public add(Ljava/lang/CharSequence;)Lshim/util/StringJoiner;
    .locals 2

    .line 7
    iget-boolean v0, p0, Lshim/util/StringJoiner;->first:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lshim/util/StringJoiner;->sb:Ljava/lang/StringBuilder;

    iget-object v1, p0, Lshim/util/StringJoiner;->delim:Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;

    :cond_0
    const/4 v0, 0x0

    iput-boolean v0, p0, Lshim/util/StringJoiner;->first:Z

    iget-object v0, p0, Lshim/util/StringJoiner;->sb:Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .line 8
    iget-object v0, p0, Lshim/util/StringJoiner;->sb:Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
