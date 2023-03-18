---
title: Tutorial NeL Part 3
description: 
published: true
date: 2023-03-18T02:04:46.908Z
tags: 
editor: markdown
dateCreated: 2023-03-18T02:04:46.908Z
---

## Rendering Basic 3D Shapes in NeL
### Introduction

In this tutorial, we will cover how to render basic 3D shapes in a NeL project. This will involve loading and creating 3D shapes using NeL's UShape and UInstance classes, setting up the camera and projection matrix, and rendering the shapes in the main rendering loop.
### Prerequisites

Before starting this tutorial, make sure you have completed the following steps: 
1. Set up a NeL game project as described in the [Creating a Blank NeL Game Project](https://chat.openai.com/chat/3fb565d5-ee9a-4675-bf39-54cdfaa656f6#creating-a-blank-nel-game-project)  section. 
2. Initialize the NeL driver as described in the [Initializing the NeL Driver](https://chat.openai.com/chat/3fb565d5-ee9a-4675-bf39-54cdfaa656f6#initializing-the-nel-driver)  section.
### Step-by-step Instructions 
1. **Include necessary headers:**  Add the following headers to your source code to handle 3D shapes in NeL:

```cpp
#include <nel/3d/u_shape_bank.h>
#include <nel/3d/u_instance.h>
#include <nel/3d/u_camera.h>
```

 
1. **Create a cube shape:**  Define a function to create a cube shape using the UShape class. This function will be called later in the main function:

```cpp
NL3D::UShape createCube(NL3D::UDriver *driver)
{
    // Add the code to create a cube shape
}
```

 
1. **Create a scene:**  In the main function

Person: 
- I received up to Prerequisites of the 3d shapes tutorial, please resume

ChatGPT: 
- Before starting this tutorial, make sure you have completed the following steps: 
1. Set up a NeL game project as described in the [Creating a Blank NeL Game Project](https://chat.openai.com/chat/3fb565d5-ee9a-4675-bf39-54cdfaa656f6#creating-a-blank-nel-game-project)  section. 
2. Initialize the NeL driver as described in the [Initializing the NeL Driver](https://chat.openai.com/chat/3fb565d5-ee9a-4675-bf39-54cdfaa656f6#initializing-the-nel-driver)  section.
### Step-by-step Instructions 
1. **Include necessary headers:**  Add the following headers to your source code to handle 3D shapes in NeL:

```cpp
#include <nel/3d/u_shape_bank.h>
#include <nel/3d/u_instance.h>
#include <nel/3d/u_camera.h>
```

 
1. **Create a cube shape:**  Define a function to create a cube shape using the UShape class. This function will be called later in the main function:

```cpp
NL3D::UShape createCube(NL3D::UDriver *driver)
{
    // Add the code to create a cube shape
}
```

 
1. **Create a scene:**  In the main function, create a scene using the `createScene` method of the `UDriver` class:

```cpp
NL3D::UScene *scene = driver->createScene(true);
```

 
1. **Check for scene creation errors:**  If the scene cannot be created, display an error message and exit the application:

```cpp
if (!scene)
{
    nlerror("Failed to create scene.");
    delete driver;
    return 1;
}
```

 
1. **Create a cube instance:**  In the main function, call the `createCube` function you defined earlier to create a cube shape. Then, create a cube instance using the `createInstance` method of the `UScene` class:

```cpp
NL3D::UShape cubeShape = createCube(driver);
NL3D::UInstance cubeInstance = scene->createInstance(cubeShape);
```

 
1. **Check for instance creation errors:**  If the cube instance cannot be created, display an error message and exit the application:

```cpp
if (!cubeInstance.isValid())
{
    nlerror("Failed to create cube instance.");
    delete driver;
    return 1;
}
```

 
1. **Set up the camera:**  Set up the camera's perspective and position by calling the `setPerspective` and `setMatrix` methods of the `UCamera` class:

```cpp
NL3D::UCamera camera = scene->getCam();
camera.setTransformMode(NL3D::UTransformable::DirectMatrix);
camera.setPerspective(fovInDegrees, aspectRatio, nearPlane, farPlane);
camera.setMatrix(matrixToPlaceCamera);
```

 
1. **Main rendering loop:**  In your main rendering loop, clear the screen, update the scene, render the scene, and swap the buffers:

```cpp
// Clear the screen
driver->clearBuffers();

// Update the scene
scene->animate(TAnimationTime(CTime::ticksToSecond(CTime::getPerformanceTime())));

// Render the scene
scene->render();

// Swap buffers
driver->swapBuffers();
```



Congratulations! You have successfully rendered a basic 3D shape in your NeL project.