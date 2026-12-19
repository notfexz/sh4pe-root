.class public final synthetic Ldev/verlari/relapse/MainActivity$$ExternalSyntheticLambda216;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/widget/ScrollView;


# direct methods
.method public synthetic constructor <init>(Landroid/widget/ScrollView;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/verlari/relapse/MainActivity$$ExternalSyntheticLambda216;->f$0:Landroid/widget/ScrollView;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    iget-object v0, p0, Ldev/verlari/relapse/MainActivity$$ExternalSyntheticLambda216;->f$0:Landroid/widget/ScrollView;

    invoke-static {v0}, Ldev/verlari/relapse/MainActivity;->lambda$buildUi$18(Landroid/widget/ScrollView;)V

    return-void
.end method
