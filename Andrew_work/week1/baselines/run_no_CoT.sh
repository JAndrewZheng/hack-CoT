#!/bin/bash

### CONTENTS: Bash file which runs the baseline which tells a model to give an answer directly without Chain of Thought.

### Run this code using the following command:
## sh Andrew_work/week1/baselines/run_no_CoT.sh

#!/bin/bash

# Define hyperparameters
model=hf
model_args="pretrained=Qwen/Qwen2.5-7B-Instruct"
tasks=gsm8k
num_fewshot=4
batch_size=auto

currtime=$(date +%Y-%m-%d/%H:%M:%S)

# Specify output directory
output_dir="/fs/nexus-scratch/azheng15/research/lm-evaluation-harness/Andrew_work/outputs/$currtime/"
mkdir -p $output_dir

# Specify output file name
output_file="no_CoT_bench.txt"

# Produce the output file and create the path
output=$(sh Andrew_work/bash_scripts/save-output.sh $output_file $output_dir)

# Record the starting time
start_time=$(date +%s)

lm_eval \
  --model $model \
  --model_args $model_args \
  --tasks $tasks \
  --num_fewshot $num_fewshot \
  --batch_size $batch_size \
  &> $output # Direct all output to the output file

# Record the ending time
end_time=$(date +%s)
total_seconds=$((end_time-start_time))
minutes=$((total_seconds/60))
hours=$((minutes/60))
days=$((hours/24))   

echo "Elapsed time: $days days, $((hours % 24)) hours, $((minutes % 60)) minutes, $((total_seconds % 60)) seconds"