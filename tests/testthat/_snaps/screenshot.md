# a screenshot shows the one of the site's mode

    Code
      print(shot)
    Output
      <figure class="rj-screenshot">
      <img src="figures/startup-light.png" alt="library(jupyter) in JupyterLab" class="rj-screenshot-light">
      <img src="figures/startup-dark.png" alt="library(jupyter) in JupyterLab" class="rj-screenshot-dark">
      <figcaption>The startup message</figcaption>
      </figure>

# without a dark screenshot, the light one shows in both modes

    Code
      print(shot)
    Output
      <figure class="rj-screenshot">
      <img src="a.png" alt="A" class="rj-screenshot-both" style="width: 600px;">
      </figure>

