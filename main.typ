#import "@preview/orionotes:0.1.0": orionotes
#import "@preview/diverential:0.2.0": *

#show: orionotes.with(
  title: [Electromagnetism Stuff],
  authors: ("AKOMID",),
  professors: ("YOUR_MUM",),
  date: "",
  university: [],
  degree: [],
  // If you want it insert and image object
  front-image: none,
  // preface: [The preface to your notes],
  // appendix: (
  //   enabled: true,
  //   title: "Appendices",
  //   body: [
  //     = Example
  //     TODO
  //   ]
  // ),
  // bib: bibliography("example.bib")
)

// Here goes the body of your notes
= Basics of Electromagnetism

== Introduction
Lumped Circuits as taught in Basic Engineering/School works well when signal frequencies are smol. A question one might ask is how smol is too smol?
Smol in this context usually means the wavelength of the signal is so large ( $lambda prop 1/F$) that there are no phase variations across the signal carrying medium.

== Maxwell's Equations

Differential form of Maxwell's Equations are listed below
$
gradient times accent(E,->) = dvp(accent(B,->), t)
$

$
gradient times accent(H,->) = dvp(accent(D,->), t)
$

$
gradient dot accent(D,->) = rho
$

$
gradient dot accent(B,->) = 0
$

$accent(E,->)$ is the Electric field intensity $V\/m$\
$accent(H,->)$ is the Magnetic field intensity $A \/m$
$accent(D,->)$ is the electric flux density $"Coul"\/m^2$\
$accent(B,->)$ is the magnetic flux density $"Wb" \/m^2$\
$accent(M,->)$ is the (fictitious) magnetic current density, in  $V\/m^2$\
$accent(J,->)$ is the electric current density $A \/m^2$\
$rho$ is the electric charge density $"Coul"\/m$\
\
Shall explore later what each of these terms is in more detail.
Just know that source of all Electromagnetism is $accent(J,->)$ (A current)

In free space these relations hold true

$
  accent(B,->) = mu_0 accent(H,->)
$

$
  accent(D,->) = epsilon_0 accent(E,->)
$

where $mu = 4pi times 10^(-7)$ Henry/m is the permiability of free space and $epsilon = 8.854 times 10^(-12)$ farad/m is the permitivity of free space. Presence of a medium/di-electric will affect equations that might use these constants.

