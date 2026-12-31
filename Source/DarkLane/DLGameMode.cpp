#include "DLGameMode.h"
#include "DLPlayerController.h"
#include "GameFramework/DefaultPawn.h"

ADLGameMode::ADLGameMode()
{
    DefaultPawnClass = ADefaultPawn::StaticClass();
    PlayerControllerClass = ADLPlayerController::StaticClass();
}
