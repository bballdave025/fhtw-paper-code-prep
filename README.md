# fhtw-paper-code-prep
Stuff to clone onto Amazon AWS SageMaker instances for different models. Different notebooks with different models and different platforms (TF, Torch).

<br/>

<hr/>

# RMMFB Component Links

- [manuscript-waste-reuse-finder](https://github.com/bballdave025/manuscript-waste-reuse-finder) 
  — the 2024 conference presentation and initial experiment.
- [Family History Technology Workshop](https://fhtw.byu.edu/)
   — conference context.
- [Academia.edu paper](https://www.academia.edu/120229768/Manuscript_Fragments_Reused_in_Bindings_as_Untapped_Genealogical_Sources_Opportunities_for_Family_History_and_Manuscript_Studies_to_Easily_Provide_Information_for_One_Another_All_with_the_Help_of_Machine_Learning)
  — the paper with coauthor Keith Prisbrey based on the early work.
- [congenial-chainsaw-rmfb-html](https://github.com/bballdave025/congenial-chainsaw-rmfb-html) 
  — the finer-grained reuse ontology.
- [dwb-ip-notes](https://github.com/bballdave025/dwb-ip-notes)
  — project and IP vision notes.
- [fhtw-paper-code-prep](https://github.com/bballdave025/fhtw-paper-code-prep) 
  — paper and code preparation; check the repository before dating the project history to 2016.
- [rib-wrist-in-bin-din](https://github.com/bballdave025/rib-wrist-in-bin-din/tree/main) 
  — broader project vision and model planning.
  - [Baseline-planning notebook](https://github.com/bballdave025/rib-wrist-in-bin-din/blob/main/Paper_Code_Prep_01.ipynb)
  - [Technical-paper draft](https://docs.google.com/document/d/1JAIL4PFmIm3_gScfscTj88yXKjorG7NIcXnTlT2IcSI/edit?usp=sharing)
- [rmmfb-private](https://github.com/bballdave025/rmmfb-private) 
  — private owner/developer workspace for rights, split, and experiment records.

<hr/>

<br/>

You might want to go down to the discussion of models, Jupyter 
Notebooks, drafts of papers to publish, etc. For now, though, you'd 
need to wait for me to write that part. A Good place to look until I 
get that done is my repo for 
[rib-wrist-in-bin-din](https://github.com/bballdave025/rib-wrist-in-bin-din/tree/main), 
one of the funding-attracting type names I've come up with, standing 
for <strong>R</strong>eused <strong>I</strong>nformation 
<strong>B</strong>earing <strong>Wri</strong>ting 
<strong>S</strong>urface <strong>T</strong>races <strong>in</strong> 
<strong>Bin</strong>-<strong>Din</strong>-gs. Especially interesting 
(though <em>very</em> drafty) are a Google Drive hosted 
[draft of the more-technical paper](https://docs.google.com/document/d/1JAIL4PFmIm3_gScfscTj88yXKjorG7NIcXnTlT2IcSI/edit?usp=sharing) 
&mdash; for now a chain-of-consciousness discussion that incorporates 
my literature search, the types of models I plan to use or have already 
scaffolded, and some goals on classification metrics. Something that 
goes even more into the "why" of the project, discussing how many 
documents I want to search through to find these 
~~<strong>R</strong>eused <strong>M</strong>anuscript 
<strong>F</strong>ragments in <strong>B</strong>indings (RMFBs)~~ 
**R**eused **M**anuscript and **M**achine-created **F**ragments in 
**B**indings (RMMFB, pronounced "R double-M F B") and giving 
visualizations and references for some of the Deep Learning 
architectures I want to use, is a 
[Jupyter notebook with some of my vision and the plans for my baseline](https://github.com/bballdave025/rib-wrist-in-bin-din/blob/main/Paper_Code_Prep_01.ipynb) 
(a Vanilla CNN for identification on the CIFAR-10 dataset, with a [PDF
rendered with input and output]() ). Also important are the initial experiment, conducted and written up for a conference that allowed me to pull this pet project up from the back burner, and the ontology for the finer-grained classification inspired by the findings (Keith called them "dirty batches" that "fouled things up") of that experiment. You can check out [the (repo for the) initial presentation](https://github.com/bballdave025/manuscript-waste-reuse-finder) at the 2024 [Family History Technology Conference](https://fhtw.byu.edu/) (which presentation's experiment was further published on [Academia.edu](https://www.academia.edu/120229768/Manuscript_Fragments_Reused_in_Bindings_as_Untapped_Genealogical_Sources_Opportunities_for_Family_History_and_Manuscript_Studies_to_Easily_Provide_Information_for_One_Another_All_with_the_Help_of_Machine_Learning) by coauthor Keith PRISBREY.)

For now, I'm putting in `README`s for the models to be used, analyzed, and perhaps voted on by a much later ensemble model. They're somewhat in the order of complexity, but don't quote me on that.

# Zeroth Step: Very Quick-and-<strike>Dirty</strike>Reckless Bare-Bones CNN.

Just doing some review and geting something running on Google Colab, specifically one of what I believe are exact copies (with differences in whether output is included or not) in my rib-wrist-in-bin-din repository, which are best viewed using the big <a href="https://colab.research.google.com/github/bballdave025/rib-wrist-in-bin-din/blob/main/Paper_Code_Prep_01.ipynb" target="_parent"><img src="https://colab.research.google.com/assets/colab-badge.svg" alt="Open In Colab"/></a> button at the top, <strong>GO TO THIS ONE → </strong>[Paper_Code_Prep_01.ipynb](https://github.com/bballdave025/rib-wrist-in-bin-din/blob/main/Paper_Code_Prep_01.ipynb)<strong> ← GO TO THAT ONE!</strong> and [Paper_Code_Prep_01_-_no_output.ipynb](https://github.com/bballdave025/rib-wrist-in-bin-din/blob/main/Paper_Code_Prep_01_-_no_output.ipynb). The two should be the same as each other and the same as the notebook in this repo. The one here in this repo with a similar name doesn't have output, and is thus not recommended. I'm not even going to link it. Go for the first link under this zeroth step.)

# First Step: Local E2E CIFAR-10 Baseline (Local & AWS) Nicely Automated

## Guardrails (Q&R) to prevent scope drift and work only on this stepping stone

<ul>
  <l1>
    <strong>Timebox:</strong> 
    30–45 min, stop if any single blocker >15 min.
  </li>
  <li>
  <strong>Reuse-only:</strong> Minimal glue only; no net-new features.
    <ul>
      <li>Just for super-sprints</li>
    </ul>
  </li>
  <li>
    <strong>Deliverables:</strong> 
    <details>
    <summary><h4>cifar10-vanilla</h4></summary>
    <ul>
      <li>
      printed <code>[DONE] test_acc=...</code> + two artifacts 
      in <code>outputs/</code>:
      <ul>
        <li>
          <code>outputs/test_summary_seed137_{{ts}}.json</code>
        </li>
        <li>
          <code>outputs/csv_logs/train_history_seed137_{{ts}}.csv</code>
        </li>
        <li>
          (<code>{{ts}}</code> is for a timestamp.)
        </li>
      </ul>
      </li>
    </ul>
    </details>
  </li>
</ul

## Prereqs

<details> 
<summary>
  <strong>
    Initial Vanilla CNN version (cifar10-vanilla).
  </strong>  
</summary>
<ul>
  <li>
    The file, <code>requirements_vanillacnn.yml</code> for 
    the <code>conda</code> environment
  </li>
  <li>
    Conda env: <code>vanillacnn</code> (kernel registered 
    or pass <code>-k</code>).
  </li>
  <li>
    Repo: <code>~/my_repos_dwb/fhtw-paper-code-prep/</code>
  </li>
  <li>
    Scripts: <code>structure.sh</code>, 
    <code>bin/start_cifar_lab.sh</code>
  </li>
  <li>
    <strong>Run once per machine:</strong>
    <code>python ~/my_repos_dwb/fhtw-paper-code-prep/verify_env.py</code>
  </li>
</ul>


`/bin/start_cifar_lab.sh` file contents:

```bash
#!/usr/bin/env bash
# start_cifar_lab.sh
#  Helper to cd into CIFAR-10 project tag directory, activate env, 
#+ and launch JupyterLab.

set -Eeuo pipefail

PROJECT_DIR="${PROJECT_DIR:-$HOME/my_repos_dwb/fhtw-paper-code-prep/"\
"test_project_bash/p_01}"
ENV_NAME="${ENV_NAME:-vanillacnn}"
NO_BROWSER="${NO_BROWSER:-0}"
PORT="${PORT:-8888}"
ENSURE_KERNEL="${ENSURE_KERNEL:-0}"
KERNEL_NAME="${KERNEL_NAME:-vanillacnn}"
KERNEL_DISPLAY="${KERNEL_DISPLAY:-Python (vanillacnn)}"

usage() {
  cat <<USAGE
Usage: $(basename "$0") [options]

Options:
  -p, --project DIR      Project tag directory (default: \$HOME/my_repos_dwb/fhtw-paper-code-prep/test_project_bash/p_01)
  -e, --env NAME         Conda environment name (default: vanillacnn)
  -k, --ensure-kernel    Ensure ipykernel registration for env (default:off)
  -b, --no-browser       Launch JupyterLab w/o opening browser (default:off)
  -P, --port PORT        Jupyter port (default: 8888)
  -h, --help             Show this help and exit
USAGE
}

while [[ $# -gt 0 ]]; do
  case "$1" in
    -p|--project) PROJECT_DIR="$2"; shift 2;;
    -e|--env) ENV_NAME="$2"; shift 2;;
    -k|--ensure-kernel) ENSURE_KERNEL="1"; shift;;
    -b|--no-browser) NO_BROWSER="1"; shift;;
    -P|--port) PORT="$2"; shift 2;;
    -h|--help) usage; exit 0;;
    *) echo "Unknown option: $1" >&2; usage; exit 2;;
  esac ##endof:  case
done ##endof:  while [[ $# -gt 0 ]]; do

# Init conda or micromamba
if command -v conda >/dev/null 2>&1; then
  eval "$(conda shell.bash hook)"
  if ! conda activate "$ENV_NAME" 2>/dev/null; then
    echo "Conda env '$ENV_NAME' not found." >&2
    echo "Create it, e.g." >&2
    echo "  conda create -n $ENV_NAME "\
"--file $HOME/my_repos_dwb/fhtw-paper-code-prep/"\
"environment_specifications/conda-linux-64.lock" >&2
    echo "OR possibly" >&2
    echo "  conda create -n $ENV_NAME --file conda-linux-64.lock" >&2
    exit 1
  fi ##endof:  if ! conda activate "$ENV_NAME" 2>/dev/null
elif command -v micromamba >/dev/null 2>&1; then
  eval "$(micromamba shell hook -s bash)"
  if ! micromamba activate "$ENV_NAME" 2>/dev/null; then
    echo "Micromamba env '$ENV_NAME' not found." >&2
    echo "Create it, e.g." >&2
    echo "   micromamba create -n $ENV_NAME "\
"--file $HOME/my_repos_dwb/fhtw-paper-code-prep/"\
"environment_specifications/conda-linux-64.lock" >&2
    echo "OR possibly" >&2
    echo "   micromamba create -n $ENV_NAME --file conda-linux-64.lock" >&2
    exit 1
  fi ##endof:  if ! micromamba activate "$ENV_NAME" 2>/dev/null
else
  echo "Error: Neither conda nor micromamba found on PATH." >&2
  exit 1
fi ##endof:  if/elif/else

# Optional: ensure kernel
if [[ "${ENSURE_KERNEL}" == "1" ]]; then
  python - <<PY
import subprocess, sys
try:
  import jupyter_client  # noqa
except Exception:
  subprocess.check_call(
    [sys.executable, "-m", "pip", "install", "ipykernel"]
  )
##endof:  try/excpet
subprocess.check_call(
  [
    sys.executable, 
    "-m", "ipykernel", 
    "install", "--user",
    "--name", "${KERNEL_NAME}", 
    "--display-name", "${KERNEL_DISPLAY}"
  ]
)
print("Kernel ensured: ${KERNEL_DISPLAY}")
PY
fi ##endof:  if [[ "${ENSURE_KERNEL}" == "1" ]]

cd "$PROJECT_DIR"

if command -v jupyter-lab >/dev/null 2>&1; then
  if [[ "$NO_BROWSER" == "1" ]]; then
    exec jupyter-lab --no-browser --port "$PORT"
  else
    exec jupyter-lab --port "$PORT"
  fi ##endof:  if [[ "$NO_BROWSER" == "1" ]]
else
  if [[ "$NO_BROWSER" == "1" ]]; then
    exec jupyter lab --no-browser --port "$PORT"
  else
    exec jupyter lab --port "$PORT"
  fi ##endof:  if [[ "$NO_BROWSER" == "1" ]]
fi ##endof:  if command -v jupyter-lab >/dev/null 2>&1
```

</details>

The shared MVP (MVP standing for Minimum Viable Publication or Minimum
Viable Product) environment is defined in `environments_base.yml`. Its 
direct pip requirements are also listed in `requirements.txt` for 
Python `venv` users. Keep those base lists aligned.

### Create & test the environment from the repository root

I'm using `{{conda-env}}` to give the name of the Conda 
environment. I might have left `fhtw-paper-code-prep` or 
`fhtw-paper-code-prep-test` instead of the `{{conda-env}}`.
There is also a `{{conda-env-ps}}`.

**Important:** I'll be using `rmmfb-test-conda` for running the
one-image test using ImageNet default weights with ResNet-50 
locally. So, for me at this point,  `{{conda-env}}`  is properly
expanded to `rmmfb-test-conda`. I'm not doing that here, though,
because I want the README to be general for this and later
experimennts &mdash; those later experiments will possibly use
different environment names.

I'm using `{{venv-env}}` to give the name of the Python virtual 
environment set up using the `venv` command. I might have left
a simple `.venv` instead of `{{venv-env}}` in some places. There
is also a `{{venv-env-ps}}` for PowerShell to make sure we don't
duplicate the environment name between Cygwin and PowerShell.

**Important:** I'll be using `.venv_rmmfb_test` for running the
one-image test using ImageNet default weights with ResNet-50
locally. The implications for `venv`, the environment directory,
and {{venv-env}} are analogous to the Conda description above.

**Important:** I'll be using the following lists of import modules
as `{{modules_to_check}}`to check with `validate_env.py`.

```python
humanfriendly ipykernel jsonschema jupyterlab matplotlib
netron numexpr numpy opencv-python pandas Pillow
```

Crossed out from vanilla cnn:

<strike><code>tensorboard tensorflow visualkeras</code></strike>

**`<message-for-kamMA-2026-12-23-n00-1>`**
kamMA, help me make sure this is clear. We need to include either
- checking `{{conda-env}}` (the string value) is given in 
  `environments_base.yml` OR
- running a command that implements the environment created from
  `environments_base.yml` as `{{conda-env}}` (you put 
  `fhtw-paper-code-prep`, in your suggestions above, but I've made 
  changes and am asking you to help me implement everything
  consistently.)
  
Also, we'll need to change `{{modules-to-check}}` for PyTorch
**`</message-for-kamMA-2026-12-23-n00-1>`**

The shared base uses PyTorch. For the historical TensorFlow CIFAR-10 notebook, use the standalone specifications in [environment_cifar10.yml](environment_specifications/environment_cifar10.yml) or [requirements_cifar10.txt](environment_specifications/requirements_cifar10.txt). See [Environment specifications](environment_specifications/README.md).

#### Creating and testing the environment from `bash` with Conda

```bash
conda env create -f environments_base.yml
conda activate {{conda-env}}
```

If this next command doesn't make sense, try looking up to the 
`{{modules-to-check}}` information above.

```bash
python validate_env.py \
  --require {{modules-to-check}}
```

```bash
python -m pip check
```

<details> 
<summary>
  <strong><em>
    &nbsp;&nbsp;&nbsp;&nbsp;cifar10-vanilla
  </em></strong>  
</summary>

```bash
conda env create -f environments_base.yml
conda activate vanillacnn
python validate_env.py \
  --require humanfriendly ipykernel jsonschema jupyterlab matplotlib \
            netron numexpr numpy opencv-python pandas Pillow \
            torch torchvision
python -m pip check
```

</details>

<details> 
<summary>
  <strong><em>
    &nbsp;&nbsp;&nbsp;&nbsp;imagenet-heatmaps
  </em></strong>  
</summary>

FORTHCOMING

**`<message-for-kamMA-2026-12-23-n00-2>`**

kamMA, we'll put this stuff in when we set it up and run it.

**`</message-for-kamMA-2026-12-23-n00-2>`**

</details>

#### Creating and testing the environment from `bash` with `venv`

For a Python 3.10 `venv`, (assuming you want reproducibility) use a 
Python 3.10 interpreter:

```bash
python -m venv .venv
source .venv/bin/activate
# In PowerShell, activate with:
# .venv\Scripts\Activate.ps1

python -m pip install -r requirements.txt
python validate_env.py \
  --require humanfriendly ipykernel jsonschema jupyterlab matplotlib netron numexpr numpy opencv-python pandas Pillow torch torchvision
python -m pip check
```

```bash
python -m venv .venv
source .venv/bin/activate
# In PowerShell, activate with:
# .venv\Scripts\Activate.ps1

python -m pip install -r requirements.txt
python validate_env.py --require humanfriendly ipykernel jsonschema jupyterlab matplotlib netron numexpr numpy opencv-python pandas Pillow torch torchvision
python -m pip check
```

### Creating and testing the environment from Conda in PowerShell

From the repo root, create a fresh test environment. The `--name` gives this test a separate name, so it won’t replace an existing environment:

```powershell
conda env create `
  --file .\environments_base.yml `
  --name $conda_env_ps
conda activate fhtw-paper-code-prep-test

python --version
python .\validate_env.py `
  --require {{modules-to-check}}
python -m pip check
python -c "import torch, torchvision; print('PyTorch', torch.__version__, torchvision.__version__); print('CUDA available:', torch.cuda.is_available())"
```



<details> 
<summary>
  <strong><em>
    &nbsp;&nbsp;&nbsp;&nbsp;imagenet-heatmaps
  </em></strong>  
</summary>

```powershell
conda env create `
  --file .\environments_base.yml `
  --name fhtw-paper-code-prep-test
conda activate fhtw-paper-code-prep-test

python --version
python .\validate_env.py `
  --require {{modules-to-check}}
python -m pip check
python -c "import torch, torchvision; print('PyTorch', torch.__version__, torchvision.__version__); print('CUDA available:', torch.cuda.is_available())"
```

**`<message-for-kamMA-2026-12-23-n00-4>`**

TO FILL IN ONCE WE GET IT FIGURED OUT AND DONE, INCLUDING
DECIDING ON BETTER NAMES FOR GROUP AND TAG AND ENV

**`</message-for-kamMA-2026-12-23-n00-4>`**

</details>

<details> 
<summary>
  <strong><em>
    &nbsp;&nbsp;&nbsp;&nbsp;imagenet-heatmaps
  </em></strong>  
</summary>

FORTHCOMING

**`<message-for-kamMA-2026-12-23-n00-5>`**

TO FILL IN ONCE WE GET IT FIGURED OUT AND DONE.

**`</message-for-kamMA-2026-12-23-n00-5>`**

</details>

from 

  --require humanfriendly ipykernel jsonschema jupyterlab matplotlib \
            netron numexpr numpy opencv-python pandas Pillow \
            torch torchvision

### Other env notes

`validate_env.py` reports the interpreter and installed package 
metadata. Its `--require` option checks that named packages are 
present; it does not check that their installed versions match the pins 
in the manifest.

Later experiments can add `environment_{{experiment}}_extras.yml` and
`requirements_{{experiment}}_extras.txt`. Apply Conda extras to the 
created base environment with `conda env update`. A pip extras file can 
include the base requirements with `-r requirements.txt`, followed by 
that experiment’s additional packages.

**`<message-for-kamMA-2026-12-23-n00-3>`**

kamMA, this is unclear to me. Give examples for Conda and `venv` with
the base environment files (`environment_base.yml` AND
`requirements.txt`) as well as
- `environment_{{experiment}}_extras.yml` and 
  `requirements_{{experiment}}_extras.txt`, respectively, AND
- package names individually with commands, both for Conda and pip

**`</message-for-kamMA-2026-12-23-n00-3>`**

## Quickstart

### Local E2E and General-practice setup

**`<message-for-kamMA-2026-12-23-n01>`**

kamMA, THIS IS FOR YOU TO PUT IN, THAT IS THE 1 `git clone` PART
AND EXTENDING TO OTHER DESCRIPTIONS. Structural edits are welcome.

I also want you to fill in things and help me be sure
that specific CIFAR-10 stuff is put in summary/detail
HTML tags _unless_ given as an example. Note that I'd
like your help in changing something like `<my_project_tag>`
to `{{my_project_tag}}` or even `${my_project_tag}`as well as 
clarifying what should be done when seeing curly braces. 
I'm attempting to begin the work myself, but I want your 
checks and your help  extending the pattern that follows.
Please also let me know if using `${my_project_tag}` might
be bad pedagogically.

**`</message-for-kamMA-2026-12-23-n01>`**

1) Clone minimum-viable `main`

2) Specify project and experiment tag programatically

3) Scaffold tag

4) Active env & runtime vars

5) Launch Jupyter

Launch a Jupyter Notebook for the experiment. The examples use 
JupyterLab, but similar steps may be followed in a standard 
Jupyter server, a VS Code Jupyter Notebook Interface, a MyBinder 
interface, etc.

```bash
# -------------------------------------------------------------------`
```

#### Quickstart in `bash`**

**`<message-for-kamMA-2026-12-23-n02>`**

```bash
# 1) Clone minimum-viable  main
## Your code here, kamMA

```

**`</message-for-kamMA-2026-12-23-n02>`**

This doesn't change on a per-experiment or per-project basis, so
the above is the example.


```bash
# -------------------------------------------------------------------`
```

```bash
# 2) Specify project and experiment tag programatically
```

Set `experiment_group` (basically your project) and `experiment_tag`.

**Examples for step 2**

<details> 
<summary>
  <strong><em>
    &nbsp;&nbsp;&nbsp;&nbsp;cifar10-vanilla
  </em></strong>  
</summary>

```bash
# 2) Specify project and experiment tag programatically
experiment_group="test_project_bash"
experiment_tag="p_03_e2e"
experiment_environment="vanillacnn"
```

</details>

```bash
# ---------
```

<details> 
<summary>
  <strong><em>
    &nbsp;&nbsp;&nbsp;&nbsp;imagenet-heatmaps
  </em></strong>  
</summary>

```bash
# 2) Specify project and experiment tag programatically
experiment_group="imagenet_heatmaps"
experiment_tag="p_04_one_local_imagenet_heatmap"
experiment_environment="imagenet-heatmaps"
```

</details>


<details> 
<summary>
  <strong><em>
    &nbsp;&nbsp;&nbsp;&nbsp;imagenet-heatmaps
  </em></strong>  
</summary>

FORTHCOMING

**`<message-for-kamMA-2026-12-23-n03>`**

TO FILL IN ONCE WE GET IT FIGURED OUT AND DONE, INCLUDING
DECIDING ON BETTER NAMES FOR GROUP AND TAG AND ENV

**`</message-for-kamMA-2026-12-23-n03>`**

</details>

```bash
# -------------------------------------------------------------------`
```

```bash
# 3) Scaffold tag
./structure.sh ${experiment_group} ${experiment_tag} --with-notebook-stubs
```

**Examples for step 3**

<details>
<summary>
  <strong><em>
    &nbsp;&nbsp;&nbsp;&nbsp;cifar10-vanilla
  </em></strong>  
</summary>

```bash
# 3) Scaffold tag
WITH_NB_STUBS=1 ./structure.sh test_project_bash p_03_e2e
```

alternatively (and probaly preferentially, since the flag
sets the `WITH_NB_STUBS` variable to `1`) use the next line
of code:

```bash
# 3) Scaffold tag
./structure.sh test_project_bash p_03_e2e --with-notebook-stubs
```

</details>

```bash
# ----------
```

<details> 
<summary>
  <strong><em>
    &nbsp;&nbsp;&nbsp;&nbsp;imagenet-heatmaps
  </em></strong>  
</summary>

FORTHCOMING

**`<message-for-kamMA-2026-12-23-n04>`**

TO FILL IN ONCE WE GET IT FIGURED OUT AND DONE

**`</message-for-kamMA-2026-12-23-n04>`**

</details>

```bash
# -------------------------------------------------------------------`
```

```bash
# 4) Activate env & runtime vars
cd "${experiment_group}"/"${experiment_tag}"
conda activate ${experiment_environment}
export OMP_NUM_THREADS=4
export TF_NUM_INTEROP_THREADS=2
export TF_NUM_INTRAOP_THREADS=4
export CUDA_VISIBLE_DEVICES=""
export TAGDIR="$(pwd)"
```

**Examples for step 4**

<details>
<summary>
  <strong><em>
    &nbsp;&nbsp;&nbsp;&nbsp;cifar10-vanilla
  </em></strong>  
</summary>

```bash
cd test_project_bash/p_03_e2e
conda activate vanillacnn
export OMP_NUM_THREADS=4
export TF_NUM_INTEROP_THREADS=2
export TF_NUM_INTRAOP_THREADS=4
export CUDA_VISIBLE_DEVICES=""
export TAGDIR="$(pwd)"
```

```bash
# (optional) seed project cache. here, for CIFAR-10
[ -z "$(ls -A "$TAGDIR/datasets" 2>/dev/null)" ] \
  && [ -d "$HOME/.keras/datasets" ] \
  && cp -r "$HOME/.keras/datasets"/ "$TAGDIR/datasets"/
```

</details>

```bash
# ----------
```

<details> 
<summary>
  <strong><em>
    &nbsp;&nbsp;&nbsp;&nbsp;imagenet-heatmaps
  </em></strong>  
</summary>

FORTHCOMING

**`<message-for-kamMA-2026-12-23-n04>`**

TO FILL IN ONCE WE GET IT FIGURED OUT AND DONE, INCLUDING
DECIDING ON BETTER NAMES FOR GROUP AND TAG AND ENV

**`</message-for-kamMA-2026-12-23-n04>`**

</details>



```bash
# -------------------------------------------------------------------`
```

**`<message-for-kamMA-2026-12-23-n05>`**

```bash
5)Launch JupyterLab
#  kamMA, let's see if we want to redo something 
#+ like `bin/start_cifar_lab.sh`
#+
#+ I think this is good for what we do, since we want to make it
#+ somewhat easy for collaborators to see what's done. I'm putting
#+ the script contents in the example.
#+
#+ My thoughts are to keep one directory from the MVP `main` from
#+ which a `setup.py` or something else can copy in the script
#+ into an experiment's  bin/  directory, which would thus be
#+ created based on something like an option passed to `structure.sh`
```

**Examples for step 5**

<details>
<summary>
  <strong><em>
    &nbsp;&nbsp;&nbsp;&nbsp;cifar10-vanilla
  </em></strong>  
</summary>

```bash
# 5) Launch JupyterLab
cd ~/my_repos_dwb/fhtw-paper-code-prep
bin/start_cifar_lab.sh -p "$TAGDIR" -e vanillacnn -k
# open: test_project_bash/p_03_e2e/notebooks/02_training_p_03_e2e.ipynb
```

</details>

```bash
# ----------
```

<details> 
<summary>
  <strong><em>
    &nbsp;&nbsp;&nbsp;&nbsp;imagenet-heatmaps
  </em></strong>  
</summary>

TO FILL IN ONCE WE GET IT FIGURED OUT AND DONE

</details>

kamMA, make sure we discuss getting the kernel right if not using one
of the `bin/` scripts. We should put a small example of what to do if
one isn't using a `bin` script.
**`</message-for-kamMA-2026-12-23-n05>`**




**`<message-for-kamMA-2026-12-23-n06>`**

kamMA, from here on, I want you to fillow my pattern with a set of
general commands followed by per-experiment experiments, each of which
gets its own HTML details-summary tags.

This begins with the PowerShell version of what's above.

**`</message-for-kamMA-2026-12-23-n06>`**

```powershell
# -------------------------------------------------------------------`
```

#### Quickstart in `PowerShell`**

Note that this was put together and tested in a 5.x version of 
PowerShell. It's my understanding that it should work in later, 
cross-platform versions of PowerShell, but I _have not_ tested it.

<details>
<summary>My PowerShell version information (miniconda PowerShell)</summary>

```powershell
(base) PS C:\bballdave025\my_repos_dwb\fhtw-paper-code-prep> $PSVersionTable

Name                           Value
----                           -----
PSVersion                      5.1.19041.6456
PSEdition                      Desktop
PSCompatibleVersions           {1.0, 2.0, 3.0, 4.0...}
BuildVersion                   10.0.19041.6456
CLRVersion                     4.0.30319.42000
WSManStackVersion              3.0
PSRemotingProtocolVersion      2.3
SerializationVersion           1.1.0.1

```

</details>

**`<message-for-kamMA-2026-12-23-n07>`**

kamMA, HERE IS YOUR PLACE TO SHINE IN MAKING THE POWERSHELL 5.1
equivalent of the `bash` stuff above in this `<h4> (####-prepended)`
section.

**`</message-for-kamMA-2026-12-23-n07>`**

### First Notebook Cell — Minimal Robust Bootstrap

<details>
<summary>Original, TensorFlow setup, for cifar10-vanilla</summary>

```python
import os, sys
from pathlib import Path
tagdir = Path(os.environ.get("TAGDIR", Path.cwd().parent)).resolve()
os.environ["TAGDIR"] = str(tagdir)
(tagdir / "outputs" / "csv_logs").mkdir(parents=True, exist_ok=True)
for p in (tagdir, tagdir.parent):
    sp = str(p)
    if sp not in sys.paath:
        sys.path.insert(0, sp)
    ##endof:  if sp not in sys.paath
os.environ.setdefault("OMP_NUM_THREADS","4")
os.environ.setdefault("TF_NUM_INTEROP_THREADS","2")
os.environ.setdefault("TF_NUM_INTRAOP_THREADS","4")
os.environ.setdefault("CUDA_VISIBLE_DEVICES","")
print("TAGDIR =", tagdir)
```

</details>

**`<message-for-kamMA-2026-12-23-n08>`**

kamMA, set me a a PyTorch version of this, since I'd prefer to use
`torch` going forward in RMMFB.

No need for a details-summary tag around this.

**`</message-for-kamMA-2026-12-23-n08>`**

### Train → Evaluate → Log

<details>
<summary>Original, TensorFlow setup, for cifar10-vanilla</summary>

```python
import tensorflow as tf
(x_train, y_train), (x_test, y_test) = tf.keras.datasets.cifar10.load_data()
x_train = x_train.astype("float32")/255.0
x_test  = x_test.astype("float32")/255.0

from tensorflow.keras import layers, models
m = models.Sequential([
    layers.Input((32,32,3)),
    layers.Conv2D(32,3,activation="relu"),
    layers.Conv2D(32,3,activation="relu"),
    layers.MaxPooling2D(),
    layers.Conv2D(64,3,activation="relu"),
    layers.Conv2D(64,3,activation="relu"),
    layers.MaxPooling2D(),
    layers.Flatten(),
    layers.Dense(128, activation="relu"),
    layers.Dense(10, activation="softmax"),
])
m.compile(optimizer="adam", loss="sparse_categorical_crossentropy", metrics=["accuracy"])
m.fit(x_train, y_train, epochs=5, batch_size=128, validation_split=0.1, verbose=1)

loss, acc = m.evaluate(x_test, y_test, verbose=0)
print(f"[DONE] test_acc={acc:.4f}")

from scripts.py_utils_p_03_e2e import log_test_summary  # ensure this function exists
import os
log_test_summary(acc, loss=float(loss), seed=137, tagdir=os.environ["TAGDIR"])
```

</details>

## AWS / SageMaker Notes

<details>
<summary>
  It was decided that the original, TensorFlow setup for 
  cifar10-vanilla<wouldn't be tested on AWS SageMaker. Progression to
  RMMFB images with ResNet-50 trained on ImageNet was the next chosen
  setp.
  
  Original ideas  visible by clicking the right-pointing arrow.
</summary>

- Mirror env `vanillacnn` on the instance or SageMaker Studio.
- Use tag: `aws_s3_cifar/transfer_try_1`
- Dataset on S3 (example): `s3://<bucket>/datasets/cifar10/`
- Minimal S3 download snippet (boto3) before loading:
```python
import boto3, os
from pathlib import Path
s3 = boto3.client('s3')
cache = Path(os.environ.get('TAGDIR', '.'))/ 'datasets'
cache.mkdir(parents=True, exist_ok=True)
s3.download_file(
  '{{bucket}}', 
  'datasets/cifar10/cifar-10-batches-py.tar.gz', 
  str(cache/'cifar-10-batches-py.tar.gz')
)
# proceed with keras CIFAR-10 load or your own loader
```

**`<message-for-kamMA-2026-12-23-n08>`**

kamMA, another chance for you to shine in putting down our progress and
plans with the seven-eleven-less-seven dataset upload, one-image 
heatmap test locally, default ImageNet weight heatmaps on 
seven-eleven-less-seven, and... (this next one deserves something 
special 

> results for minimum-viable publication stuff sent to our desired
> collaborators:
> **training and eval for seven-eleven-less-seven, with Guided GradCAM
> on the images**
> AND hopefully
> **a run (or partial run) over the ~106k in-the-wild images**

No need for a details-summary tag around this when you write it.

**`</message-for-kamMA-2026-12-23-n08>`**

</details>

## Cross-Platform EOL Normalization

`bash`

```bash
python scripts/normalize_eol.py \
  --root "$TAGDIR" \
  --map "sh=lf,ps1=crlf,cmd=crlf,py=lf,ipynb=lf,md=lf"
```

Windows PowerShell

```powershell
python scripts/normalize_eol.py \
  --root "$TAGDIR" \
  --map "sh=lf,ps1=crlf,cmd=crlf,py=lf,ipynb=lf,md=lf"
```

# Discussion of Models, Jupyter Notebooks, Paper-draft PDFs, etc.

## Candidate Models

- U-Net
- YOLO
- High-ResNet (higher-resolution input than the standard 224px x 224px used for most applications of ResNet)
- High-ResNet (a model from a paper incorporating models used for Computer Vision tasks using satellite imagery and other applications which, like RMMFB, need to work for low-pixel-footprint feautures, high-pixel-footprint features, features not in the focal area normal for more-common applications of CV)
- EfficientNetv2
- ViT
- VLM
- vLLM
- Other transformer models for CV
- JEPA (unknown exactly how) and/or V-JEPA (with the idea of using each side of a cover or folio as the component images of the video, still needing much development)

More details (and links) hopefully coming soon!

<br/>

# Useful Commands for Dave

### Convert Commands

<details>
<summary>
  Click the right-pointing arrow to access Convert Commands
</summary>

#### 0

```bash
identify \
  -format "
      \n\n%f\n%[magick] %[colorspace] %[type] \
              %[extension] %[bit-depth] %[channels]\n
" \
  *.tiff | tr -s ' '  #  TIFF as example
```

often with the output redirected to a file, as shown below.

An example of my most-used `0` command, then (using aliases I detail, below), is

```bash
ttdate && \
  time \
    identify -format "
      \n\n%f\n%[magick] %[colorspace] %[type] \
              %[extension] %[bit-depth] %[channels]\n" \
          *.tiff | tr -s ' ' \
        > informative_filename_$(ttdate).out \
    && ttdatechk
```

where the following two aliases have been created: 

```
alias ttdate="date +'%s_%Y-%m-%dT%H%M%S%z'"

alias ttdatechk='  echo -e "$(ttdate)\nExitedNormally" '\
'               || echo -e "$(ttdate)\nExitedNonZero" '\
'; ttdate; echo "  (this may be a BONUS timestamp)";'
```

included in (something sourced by) my `$HOME/.bashrc`, though typing them at the
terminal prompt works, too.

<br/>

#### 1

```bash
mogrify -colorspace srgb -type truecolor *.jpg
```

<strong>IMPORTANT!!!</strong>
ALWAYS USE A COMMAND LIKE THIS, <strong>WITHOUT ANY `-quality PERCENT`
FLAG</strong>, WHEN DOING CONVERSIONS FROM JPEG TO (DIFFERENT-FORMAT)
JPEG.

An example of my most-used `1` command, then (using aliases I detailed in '0', above), is

```bash
ttdate && \
  time \
    mogrify -colorspace srgb -type truecolor *.jpg \
  && ttdatechk
```

<br/>

#### 2

```bash
mogrify -format jpg -quality 92 -colorspace srgb -type truecolor *.png
```

A `quality` of `92` is pretty standard<sup>1</sup>.

An example of my most-used `2` command, then (using aliases I detailed in '0', above), is

```bash
ttdate && \
  time \
    mogrify -colorspace srgb -type truecolor *.jpg \
  && ttdatechk
```

<br/>

#### 3

```bash
mogrify -format jpg -quality 92 *.tiff  # *.tiff for an example
```

An example of my most-used `3` command, then (using aliases I detailed in '0', above), is

```bash
ttdate && \
  time \
    mogrify -format jpg -quality 92 *.tiff \
  && ttdatechk
```

<br/>

#### 4

```bash

#  hopefully it's faster when not working on files on the external hard drive
#+ [ ... working with stuff ... ]
#+ yes, it goes much faster with the files on the local machine
```

</details>

<br/>

### Notes

<details>
<summary>
  Click the right-pointing arrow to access the Notes about quality.
</summary>

1. I'm talking loose and fast by saying "pretty standard". I think the best way to
see why I call this standard is to look at the default settings for a few widely-
used programs.

I'll put in links to more formal research, later, though I'll note
that I like the analysis at
[Lenspiration](https://web.archive.org/web/20250619215342/https://www.lenspiration.com/2020/07/what-quality-setting-should-i-use-for-jpg-photos/)
(that's an archived version) about JPEG quality in (Adobe) 
[Lightroom](https://lightroom.adobe.com/)
(that's not an archived version).
From what I can gather, the actual pixel output (in Lightroom) is the same
(or more likely only trivially different)
anywhere in the 93-100 range, and similarly the same in the 85-92 range.
It keeps going like that for 11 more ranges or bands of quality value.
Though I didn't see the details of the experimental method used for the
"(Subjective) JPG quality at 100% zoom" for each quality setting, it seems 
very little different between 92 (or 93) and 100, while the file size grows
markedly (following a previously visible exponential trend) between
about 90 and 95.

<br/>

#### Default Settings

##### ImageMagick: 

92 &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 
[documentation (archived version)](https://web.archive.org/web/20250716224304/http://www.imagemagick.org/script/command-line-options.php)

used to be 85 &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
[source from 2010](https://web.archive.org/web/20250719200242/https://imagemagick.org/discourse-server/viewtopic.php?t=16751), 
which is after the change had been made

<br/>

##### GIMP:

90 &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; Found just now, after I downloaded the newest stable GIMP 3.0.4, by exporting an
image as with a `.jpg` extension and pressing the <kbd>Reset to FactoryDefaults</kbd> button. Right after I finished,
I got the UNIX Timestamp as `1752957414` which is the same as `Sat Jul 19 20:36:54 UTC 2025` (from `date -u`)
I found the same version when following similar steps in version 2.10.

<br/>

##### Irfanview:

80 &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 
[Irfanview Forum](https://web.archive.org/web/20250720161514/https://irfanview-forum.de/forum/program/support/98629-can-t-save-default-jpg-quality)

<br/>

##### Adobe Lightroom:

90 &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 
[Adobe Community post](https://web.archive.org/web/20250720154131/https://community.adobe.com/t5/lightroom-ecosystem-cloud-based-discussions/lightroom-cc-export-res-mobile-vs-desktop/m-p/10566888) 

<br/>

##### Picasa

85  [Google Sites](https://web.archive.org/web/20250720154425/https://sites.google.com/site/picasaresources/picasa/save-photos)

Note that the formatting/style went a little wacky for the archived version 
(at least in my view of it). Scroll past the big images of an X and a 
magnifying glass, some other stuff, and another magnifying glass, and then 
you should be able to see the content just fine.

<br/>

##### Canva

80 &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; This isn't a standard/default value (it
seems the user picks their default when installing), but the value I most often
saw in Google results was 80.

<br/>

##### Snapseed:

95 &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 
[GadgetHacks > Smartphones](https://web.archive.org/web/20250720160842/https://smartphones.gadgethacks.com/how-to/snapseed-101-save-photos-full-quality-0180555/)

<br/>

##### Photoprism:

92 &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 
[GitHub issue on the Photoprism repo](https://web.archive.org/web/20250722141918/https://github.com/photoprism/photoprism/issues/2215)

<br/>

##### Picsart:

No default.

<br/>

##### Affinity Photo:

100 &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 
[Affinity Forum](https://web.archive.org/web/20250720161928/https://forum.affinity.serif.com/index.php?/topic/41561-saving-jpg-ctrl-s-quality-is-100-how-to-setup/)

Someone should get fired. That's taking up a bunch of extra, unneeded storage (though I guess it's less than the RAW version).

<br/>

##### Firefox:

92 (sometimes stated as 0.92) &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; ???

[StackOverflow post 1](https://web.archive.org/web/20250722142520/https://stackoverflow.com/questions/8371510/canvas-reduces-imagesize-of-jpeg-but-why)

[StackOverflow post 2](https://web.archive.org/web/20250722142419/https://stackoverflow.com/questions/15754281/what-is-the-default-quality-for-html5-canvas-todataurl)
which gives source [a](https://web.archive.org/web/20250722142442/https://bugs.webkit.org/show_bug.cgi?id=49365#c6) as well as referencing the other SO post, above.

<br/>

##### Suggestions from a website

[Sirv](https://web.archive.org/web/20250722161503/https://sirv.com/help/articles/dynamic-imaging/format/)

> For best results, we recommend that you upload uncompressed JPEGs – at least 92% quality or above.

a \[sic\] for the intimation that "uncompressed" is equivalent to "92% (\[sic\] on the '%', too) quality or above"

Maybe `<strong>@TODO</strong>` : Look for suggestions from other websites.

<br/>

#### Lots of papers and technical discussions (archived version when possible)

[Image Quality Assessment Using The Ssim And The Just Noticeable Difference Paradigm](https://web.archive.org/web/20250722163124/https://link.springer.com/chapter/10.1007/978-3-642-39360-0_3?).
PDF viewable [here](https://www.researchgate.net/profile/Julian-Abich-Iv-2/publication/262897371_Image_Quality_Assessment_Using_the_SSIM_and_the_Just_Noticeable_Difference_Paradigm/links/00b495391c77795f7d000000/Image-Quality-Assessment-Using-the-SSIM-and-the-Just-Noticeable-Difference-Paradigm.pdf?__cf_chl_rt_tk=sjVwp.LY5bGUWhTGJ2MQeOfGwreBZkok73NKvpUCbew-1753201608-1.0.1.1-iLtjb2T5Ma8BIySt4s81oXgEsN4p7FG4N1yfF_txMas)
https://doi.org/10.1007/978-3-642-39360-0_3

[Perceptual Visual Quality Assessment: Principles, Methods, and Future Directions (arxiv)]([https://arxiv.org/html/2503.00625v1](https://web.archive.org/web/20250304060645/https://arxiv.org/html/2503.00625v1))
http://dx.doi.org/10.48550/arXiv.2503.00625

[Multiple just-noticeable-difference-based no-reference stereoscopic image quality assessment](https://web.archive.org/web/20250722162220/https://pubmed.ncbi.nlm.nih.gov/30645317/)
https://doi.org/10.1364/AO.58.000340

[Image Quality Assessment: From Error Visibility to Structural Similarity](https://web.archive.org/web/20250722163156/https://ieeexplore.ieee.org/document/1284395/)
[This link is for PDF download](https://www.cns.nyu.edu/pub/lcv/wang03-preprint.pdf)
https://doi.org/10.1109/TIP.2003.819861

[Post from fstoppers.com](https://web.archive.org/web/20250528180757/https://fstoppers.com/education/about-jpeg-images-and-their-quality-degradation-435235) 
which I include solely because of the statement that begins the article, 
"You lose information when an image is saved in JPEG format. This is acceptable, 
unless you save the same image more than once. 
Let’s have a look at how much information you really lose."

You should, however, see Wikipedia's JPEG article, specifically the Lossless Editing section, archived version 
[here](https://web.archive.org/web/20250716110206/https://en.wikipedia.org/wiki/JPEG#Lossless_editing)

[An Analysis of Lightroom JPEG Export Quality Settings](https://web.archive.org/web/20250722162339/https://regex.info/blog/lightroom-goodies/jpeg-quality)

[Post from darkroomphotos concerning Lighroom with scientific measurements](https://web.archive.org/web/20250719201256/https://darkroomphotos.com/lightroom-exporting-jpegs-lightroom-quality-settings/)

[A discussion of what quality means](https://web.archive.org/web/20250611223537/http://www.faqs.org/faqs/jpeg-faq/part1/section-5.html)

[Quality has to do with matrix coefficients (sometimes; it depends how the encoders work)](https://web.archive.org/web/20250722050928/https://stackoverflow.com/questions/21541502/imagemagick-jpeg-quality-size)
The matrix is called the Quantization Matrix or sometimes the Quantization Table.
(matrix coefficients related to frequency in DFT?)

[Photo StackExchange Discussion](https://web.archive.org/web/20250719201635/https://photo.stackexchange.com/questions/30243/what-quality-to-choose-when-converting-to-jpg)

[Something else from Photo StackExchange about what quality means]([https://photo.stackexchange.com/questions/57226/how-does-the-usual-jpeg-0-100-quality-settings-translate-into-photoshops-0-12-q](https://web.archive.org/web/20250722164003/https://photo.stackexchange.com/questions/57226/how-does-the-usual-jpeg-0-100-quality-settings-translate-into-photoshops-0-12-q))

There's a good discussion in the comments:

>  But possibly it is the case that quality number 0-100 isn't actually part of the jpeg standard (i.e. there aren't quantization tables specified in the standard by a given quality number) and so there IS no direct translation between adobes and libjpegs quality numbers because they actually use different quantization tables altogether. If that is the case, then there really isn't a translation between them and the answer you pointed to is as good as it is going to get. –John Robertson | Dec 3, 2014 at 19:15

>  It actually _is_ defined in [the standard](https://web.archive.org/web/20250722164256/https://datatracker.ietf.org/doc/html/rfc2435#section-4.2) but many encoders use a 0-100 scale which doesn't correspond to this. –mattdm | Dec 3, 2014 at 19:25

Link for 'the standard', https://datatracker.ietf.org/doc/html/rfc2435#section-4.2

[FotoForensics Post, very understandable](https://web.archive.org/web/20250720164555/https://fotoforensics.com/tutorial.php?tt=estq)

<br/>

#### OTHER STUFF

https://superuser.com/questions/62730/how-to-find-the-jpg-quality#comment1346047_62730

> Just to make sure that it is known: the quality setting of different applications is not comparable, in general: faqs.org/faqs/jpeg-faq/part1/section-5.html. Both GIMP and ImageMagick should use the IJG quality scale, though. –Michael Schumacher | Sep 29, 2015 at 12:36

https://www.numberanalytics.com/blog/jpeg-compression-essentials

https://www.adobe.com/uk/creativecloud/photography/discover/lossy-compression.html

https://realuca.wordpress.com/2015/10/13/color-and-light-linear-and-log-human-vs-video/#:~:text=HUMAN%20PERCEPTION%20IS%20NOT%20LINEAR&text=We%20are%20more%20sensitive%20to,scale%20than%20the%20high%20end.

https://web.archive.org/web/20250719205720/https://www.oreilly.com/library/view/high-performance-images/9781491925799/ch04.html

https://mjanja.ch/2023/05/evaluating-jpeg-webp-and-avif-for-pdf-thumbnails/

https://flothemes.com/flothemes-image-sizes/ Possible calculator? Seems not.

LLM prompt, still rough

> I remember having heard that a JPEG quality of 92 is ideal, because it gives a visual result not much different than anything from 93 to 100, but obviously uses less memory due to the higher compression that exists at the higher qualities. Is there some kind of standard that exists in a document or a well-respected study that backs up this advice?
>
> I would appreciate something that discusses perceptual quality having some kind of sweet spot after which increased quality is barely visually perceptual, but file size continues to grow.

<hr/>

And let's finish with this comment from `libjpeg`'s README, quoted 
[here](https://web.archive.org/web/20250722144316/https://www.phpied.com/ie9-and-jpeg-xr-first-impressions/) 
on Stoyan's phpied.com

> `FILE FORMAT WARS
> `================
> `
> `The ISO JPEG standards committee actually promotes different formats like
> `JPEG-2000 or JPEG-XR which are incompatible with original DCT-based JPEG
> `and which are based on faulty technologies.  IJG therefore does not and
> `will not support such momentary mistakes (see REFERENCES).
> `We have little or no sympathy for the promotion of these formats.  Indeed, `
> `one of the original reasons for developing this free software was to help  `
> `force convergence on common, interoperable format standards for JPEG files.`
> `Don't use an incompatible file format!                                     `
> `(In any case, our decoder will remain capable of reading existing JPEG     `
> `image files indefinitely.)                                                 `

It turns out that comes from the 
[`README` of v.8](https://web.archive.org/web/20250722144855/https://github.com/videoP/jaPRO/blob/master/lib/jpeg-8c/README), 
though the current version is v.9. An active fork called `libjpeg-turbo`, 
used by some programs, including ImageMagick, still uses v.8, though.

</details>

## Lab launchers and the ImageNet pilot

The shared launchers live in `bin/`. See [lab tools](bin/README.md) and [environment specifications](environment_specifications/README.md) for presets, overrides and platform-specific dependencies. The scaffold scripts can copy the launchers with `--use-launcher heatmap` or `-UseLauncher heatmap`.

### What the scaffold copies

Run these examples from the repository root. Choose a destination and tag for your experiment.

```bash
./structure.sh "$HOME/experiments" heatmap_pilot --with-notebook-stubs --use-launcher heatmap
```

```powershell
.\structure.ps1 -RootDir "$HOME\experiments" -Tags heatmap_pilot -WithNotebookStubs -UseLauncher heatmap
```

The heatmap option copies `start_lab` and `start_heatmap_lab` in both shell formats into the experiment's `bin/`. Existing files are preserved. The scaffold also creates the usual notebook and script placeholders. The `default` launcher option copies only `start_lab` in both formats.

The shared pilot programs currently remain in the repository's `scripts/` directory. The scaffold does not copy them or the environment specifications. Run the pilot from the repository checkout using the [pilot instructions](docs/dev_notes/NOTE_lab_launchers_and_heatmap_pilot_2026-12-26.md). If an experiment needs its own copies, copy `scripts/run_heatmap_pilot.py` and `scripts/imagenet_resnet50_gradcam.py` together into its `scripts/` directory, preserving any existing work. Use the shared environment instructions linked above.

An `experiment_templates/` directory and automatic copying of experiment-specific programs are possible future extensions. The current scaffold has no template-directory selection option.

<details>
<summary>ImageNet heatmap pilot</summary>

The pilot uses torchvision's default ResNet-50 ImageNet weights and standard Grad-CAM. It verifies development-image hashes against the supplied manifest. Keep inputs and results private. See the [pilot note](docs/dev_notes/NOTE_lab_launchers_and_heatmap_pilot_2026-12-26.md) for commands and the SageMaker handoff.

</details>

### PyTorch notebook bootstrap

```python
import os
import sys
from pathlib import Path

cwd = Path.cwd()
tagdir = Path(os.environ.get("TAGDIR", cwd.parent if cwd.name == "notebooks" else cwd)).resolve()
os.environ["TAGDIR"] = str(tagdir)
for path in (tagdir, tagdir.parent):
    if str(path) not in sys.path:
        sys.path.insert(0, str(path))  ##endof: add project path

import torch
import torchvision

print("TAGDIR =", tagdir)
print("Python =", sys.executable)
print("PyTorch =", torch.__version__, "torchvision =", torchvision.__version__)
print("CUDA available =", torch.cuda.is_available())
```
