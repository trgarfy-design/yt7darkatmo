FROM runpod/worker-comfyui:5.5.1-sdxl

RUN mkdir -p /runpod-volume/models/loras \
             /runpod-volume/models/checkpoints \
             /comfyui/models/loras \
             /comfyui/models/checkpoints

# Zavy's Dark Atmospheric Contrast - SDXL LoRA (ModelVersionID: 332071)
RUN wget -q -O /runpod-volume/models/loras/zavy_dark_atmospheric_contrast_sdxl.safetensors \
    "https://civitai.com/api/download/models/332071?token=ee980eb2cd14fe6ca47da80ddc5ba0dc" \
    && cp /runpod-volume/models/loras/zavy_dark_atmospheric_contrast_sdxl.safetensors \
          /comfyui/models/loras/zavy_dark_atmospheric_contrast_sdxl.safetensors \
    && echo "LoRA: $(ls -lh /runpod-volume/models/loras/zavy_dark_atmospheric_contrast_sdxl.safetensors)"

# Juggernaut XL v9 Checkpoint (Optimized for atmospheric/dark realism)
RUN wget -q -O /runpod-volume/models/checkpoints/juggernaut_xl_v9.safetensors \
    "https://huggingface.co/RunDiffusion/Juggernaut-XL-v9/resolve/main/Juggernaut-XL_v9_RunDiffusionPhoto_v2.safetensors" \
    && cp /runpod-volume/models/checkpoints/juggernaut_xl_v9.safetensors \
          /comfyui/models/checkpoints/juggernaut_xl_v9.safetensors \
    && echo "Checkpoint: $(ls -lh /runpod-volume/models/checkpoints/juggernaut_xl_v9.safetensors)"
