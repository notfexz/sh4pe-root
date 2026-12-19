.class public final synthetic Ldev/verlari/relapse/MainActivity$$ExternalSyntheticLambda241;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Ldev/verlari/relapse/MainActivity;

.field public final synthetic f$1:Ljava/lang/CharSequence;


# direct methods
.method public synthetic constructor <init>(Ldev/verlari/relapse/MainActivity;Ljava/lang/CharSequence;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/verlari/relapse/MainActivity$$ExternalSyntheticLambda241;->f$0:Ldev/verlari/relapse/MainActivity;

    iput-object p2, p0, Ldev/verlari/relapse/MainActivity$$ExternalSyntheticLambda241;->f$1:Ljava/lang/CharSequence;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    iget-object v0, p0, Ldev/verlari/relapse/MainActivity$$ExternalSyntheticLambda241;->f$0:Ldev/verlari/relapse/MainActivity;

    iget-object v1, p0, Ldev/verlari/relapse/MainActivity$$ExternalSyntheticLambda241;->f$1:Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Ldev/verlari/relapse/MainActivity;->lambda$append$184$dev-verlari-relapse-MainActivity(Ljava/lang/CharSequence;)V

    return-void
.end method
