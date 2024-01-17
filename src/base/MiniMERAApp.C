#include "MiniMERAApp.h"
#include "Moose.h"
#include "AppFactory.h"
#include "ModulesApp.h"
#include "MooseSyntax.h"

InputParameters
MiniMERAApp::validParams()
{
  InputParameters params = MooseApp::validParams();
  params.set<bool>("use_legacy_material_output") = false;
  return params;
}

MiniMERAApp::MiniMERAApp(InputParameters parameters) : MooseApp(parameters)
{
  MiniMERAApp::registerAll(_factory, _action_factory, _syntax);
}

MiniMERAApp::~MiniMERAApp() {}

void 
MiniMERAApp::registerAll(Factory & f, ActionFactory & af, Syntax & s)
{
  ModulesApp::registerAllObjects<MiniMERAApp>(f, af, s);
  Registry::registerObjectsTo(f, {"MiniMERAApp"});
  Registry::registerActionsTo(af, {"MiniMERAApp"});

  /* register custom execute flags, action syntax, etc. here */
}

void
MiniMERAApp::registerApps()
{
  registerApp(MiniMERAApp);
}

/***************************************************************************************************
 *********************** Dynamic Library Entry Points - DO NOT MODIFY ******************************
 **************************************************************************************************/
extern "C" void
MiniMERAApp__registerAll(Factory & f, ActionFactory & af, Syntax & s)
{
  MiniMERAApp::registerAll(f, af, s);
}
extern "C" void
MiniMERAApp__registerApps()
{
  MiniMERAApp::registerApps();
}
