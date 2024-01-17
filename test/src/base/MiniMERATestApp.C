//* This file is part of the MOOSE framework
//* https://www.mooseframework.org
//*
//* All rights reserved, see COPYRIGHT for full restrictions
//* https://github.com/idaholab/moose/blob/master/COPYRIGHT
//*
//* Licensed under LGPL 2.1, please see LICENSE for details
//* https://www.gnu.org/licenses/lgpl-2.1.html
#include "MiniMERATestApp.h"
#include "MiniMERAApp.h"
#include "Moose.h"
#include "AppFactory.h"
#include "MooseSyntax.h"

InputParameters
MiniMERATestApp::validParams()
{
  InputParameters params = MiniMERAApp::validParams();
  params.set<bool>("use_legacy_material_output") = false;
  return params;
}

MiniMERATestApp::MiniMERATestApp(InputParameters parameters) : MooseApp(parameters)
{
  MiniMERATestApp::registerAll(
      _factory, _action_factory, _syntax, getParam<bool>("allow_test_objects"));
}

MiniMERATestApp::~MiniMERATestApp() {}

void
MiniMERATestApp::registerAll(Factory & f, ActionFactory & af, Syntax & s, bool use_test_objs)
{
  MiniMERAApp::registerAll(f, af, s);
  if (use_test_objs)
  {
    Registry::registerObjectsTo(f, {"MiniMERATestApp"});
    Registry::registerActionsTo(af, {"MiniMERATestApp"});
  }
}

void
MiniMERATestApp::registerApps()
{
  registerApp(MiniMERAApp);
  registerApp(MiniMERATestApp);
}

/***************************************************************************************************
 *********************** Dynamic Library Entry Points - DO NOT MODIFY ******************************
 **************************************************************************************************/
// External entry point for dynamic application loading
extern "C" void
MiniMERATestApp__registerAll(Factory & f, ActionFactory & af, Syntax & s)
{
  MiniMERATestApp::registerAll(f, af, s);
}
extern "C" void
MiniMERATestApp__registerApps()
{
  MiniMERATestApp::registerApps();
}
