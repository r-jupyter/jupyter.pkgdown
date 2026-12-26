# the card shows as text and as Markdown

    Code
      print(card)
    Output
      Feature:              Example
      R package:            jupyter.example 0.1.0
      JupyterLab extension: jupyterlab-r-example
      Capability:           r-jupyter.example
      Protocols:            1, 2
      
      Where JupyterLab runs, then reload the page:
        pixi add jupyterlab-r-example
        conda install -c conda-forge jupyterlab-r-example
      Where the kernel runs, in R:
        pak::pak("r-jupyter/jupyter.example")

---

    Code
      cat(card_markdown(card), sep = "\n")
    Output
      
      | Feature | Example |
      | --- | --- |
      | R package | `jupyter.example` 0.1.0 |
      | JupyterLab extension | `jupyterlab-r-example` |
      | Capability | `r-jupyter.example` |
      | Protocols | 1, 2 |
      
      Where JupyterLab runs, with [Pixi](https://pixi.sh), in a project that
      uses conda-forge:
      
      ```sh
      pixi add jupyterlab-r-example
      ```
      
      or with conda or mamba:
      
      ```sh
      conda install -c conda-forge jupyterlab-r-example
      ```
      
      Then reload the page.
      
      Where the kernel runs, in R:
      
      ```r
      pak::pak("r-jupyter/jupyter.example")
      ```
      

# a package without a feature, or no package, is an error

    Code
      extension_card("stats")
    Condition
      Error:
      ! stats doesn't declare a feature: its DESCRIPTION has no Config/jupyter/feature, Config/jupyter/capability, Config/jupyter/protocols, Config/jupyter/extension.
    Code
      extension_card("not.a.package")
    Condition
      Error:
      ! not.a.package is neither an installed package nor the source of one.

