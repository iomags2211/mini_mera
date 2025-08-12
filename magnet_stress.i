# Define any global parameters
# In our case, we will study the displacements in x, y and z directions
[GlobalParams]
    displacements = 'disp_x disp_y disp_z'
  []
  
  # Create the mesh
  # For this example, we will make a mesh of a 0.1x0.1x0.001 sheet
  [Mesh]
    [generated]
    type = GeneratedMeshGenerator
    dim = 3 # Dimension of the mesh
    nx = 10
    ny = 10
    nz = 10
    xmin = -0.15
    xmax = 0.15
    ymin = -0.1
    ymax = 0.1
    zmax = 0.01
    []
  []
  
  # Load variables from the Tensor Mechanics module
  # Can think of input file block structure like a directory, Modules > TensorMechanics > Master
  [Modules/TensorMechanics/Master]
    [all]
    add_variables = true
    []
  []
  
  # Define the materials which we are going to make our sheet out of
  # Define the elasticity and stress
  [Materials]
    [elasticity]
    type = ComputeIsotropicElasticityTensor
    youngs_modulus = 200e9
    poissons_ratio = 0.28
    []
    [stress]
    type = ComputeLinearElasticStress
    []
  []
  
  # Define function for calculating contact force on plate
  # Exponential decay away from the centre of the plate with r
  [Functions]
    [applied_force_function]
      type = ParsedFunction
      symbol_names = 'magnet_radius magnet_thickness distance_to_sample magnet_contact_force'
      symbol_values = '44.45e-3 38.1e-3 1e-3 2943'
      expression = -magnet_contact_force*(((((magnet_thickness/2)^2+magnet_radius^2))^(3/2))/(((magnet_thickness/2+distance_to_sample)^2+x^2+y^2+magnet_radius^2)^(3/2)))
    []
  []
  
  # Define Boundary conditions
  # Say we want all sides to be fixed, and a pressure applied to the face of the sheet
  # Must specify which of our displacement variables is fixed along the bottom (we want all three)
  # Pressure applied will increase linearly over time, remember x, y, z, t are recognised by MOOSE by default
  [BCs]
    [top_x]
      type = DirichletBC
      variable = disp_x
      boundary = top
      value = 0
    []
    [top_y]
      type = DirichletBC
      variable = disp_y
      boundary = top
      value = 0
    []
    [top_z]
      type = DirichletBC
      variable = disp_z
      boundary = top
      value = 0
    []
    [bottom_x]
      type = DirichletBC
      variable = disp_x
      boundary = bottom
      value = 0
    []
    [bottom_y]
      type = DirichletBC
      variable = disp_y
      boundary = bottom
      value = 0
    []
    [bottom_z]
      type = DirichletBC
      variable = disp_z
      boundary = bottom
      value = 0
    []
    [left_x]
        type = DirichletBC
        variable = disp_x
        boundary = left
        value = 0
      []
      [left_y]
        type = DirichletBC
        variable = disp_y
        boundary = left
        value = 0
      []
      [left_z]
        type = DirichletBC
        variable = disp_z
        boundary = left
        value = 0
      []
      [right_x]
        type = DirichletBC
        variable = disp_x
        boundary = right
        value = 0
      []
      [right_y]
        type = DirichletBC
        variable = disp_y
        boundary = right
        value = 0
      []
      [right_z]
        type = DirichletBC
        variable = disp_z
        boundary = right
        value = 0
      []
    [Pressure]
      [front]
        boundary = front
        function = applied_force_function
      []
    []
  []
  
  # Define the executioner, which tells MOOSE if the problem is static or transient
  # Can define how long the experiment runs for, and how many time steps
  [Executioner]
    type = Steady
  []
  
  # Finally define outputs
  [Outputs]
    exodus = true
  []

