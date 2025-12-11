#import "@preview/orionotes:0.1.0": orionotes
#import "@preview/diverential:0.2.0": *
#import "@preview/cetz:0.4.2"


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
  appendix: (
    enabled: true,
    title: "Appendices",
    body: [
      = Math Operation reference

      == Vector Mathematics
      Del
      $
        accent(gradient, ->) = {dvp(, x), dvp(, y), dvp(, z)} 
      $
      
      Divergence
      $
        accent(gradient, ->).accent(A, ->) = dvp(A_x, x) + dvp(A_y, y) + dvp(A_z, z) 
      $

      Curl
      $
  accent(gradient, ->) × accent(A, ->)
    =
    mat(delim: "|",
        accent(x, "^"), accent(y, "^"), accent(z, "^");
        dvp(, x), dvp(, y), dvp(, z);
        A_x, A_y, A_z;
    ) 
    \
    =
        (dvp(A_z, y) - dvp(A_y, z))accent(x, "^") +
        (dvp(A_x, z) - dvp(A_z, x))accent(y, "^") +
        (dvp(A_y, x) - dvp(A_x, y))accent(z, "^")
      
$


    ]
  ),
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
$<guass_law>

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

#pagebreak()
== WTF bro, you just threw a bunch of equations at me :( 

Let us go through each equation one at a time, Easier first.
@guass_law can also be written as

$
gradient dot accent(E,->) = rho/epsilon_0
$<guass_law_2>
This is also known as Guass Law. This can be used to calculated $accent(E,->) $ for a given charge distribution. The integral form of the Gauss Law simplifies calculations for symmetric charge distribution patterns.

The integral form of gauss law is as follows
$
  Phi_E = integral.cont _S E d A = Q_"enclosed"/epsilon_0
$<guass_law_3>
Where $Phi_E$ is the electric flux passing through any closed surface.

What does @guass_law_3 actually tell us? 

$Phi_E prop Q_"enclosed"$

Let us solve a problem to understand what this means
\
\
*Use Gauss law to compute the electric field inside and outside a uniformly charged solid sphere of radius R and Total charge Q.*


#cetz.canvas(length: 3cm, {
  import cetz.draw: *

  set-style(
    mark: (fill: black, scale: 2),
    stroke: (thickness: 0.4pt, cap: "round"),
    angle: (
      radius: 0.3,
      label-radius: .22,
      fill: green.lighten(80%),
      stroke: (paint: green.darken(50%))
    ),
    content: (padding: 1pt)
  )

  // grid((-1.5, -1.5), (1.4, 1.4), step: 0.5, stroke: gray + 0.2pt)

  circle((0,0), radius: 1.5, fill: green.lighten(50%))
  line((0,0), (0.751,1.299),stroke: (paint: black, thickness: 2pt))
  line((0,0), (1.55908,0.89958),stroke: (paint: black, thickness: 2pt))


})


