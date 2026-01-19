lerobot-train \
  --dataset.repo_id=Lpremier/so101_pick_and_place_raw \
  --dataset.streaming=false \
  --dataset.image_transforms.enable="true" \
  --policy.type=act \
  --policy.optimizer_lr=6e-5 \
  --policy.n_action_steps 20 \
  --policy.chunk_size 25 \
  --policy.dim_model 32 \
  --policy.vision_backbone mobilenet_v3_small \
  --policy.pretrained_backbone_weights MobileNet_V3_Small_Weights.IMAGENET1K_V1 \
  --policy.feedforward_activation relu \
  --policy.use_vae false \
  --policy.latent_dim 8 \
  --policy.n_vae_encoder_layers 2 \
  --policy.dropout 0.2 \
  --policy.kl_weight 11.0 \
  --policy.repo_id=Lpremier/my_policy \
  --policy.device=cuda \
  --policy.push_to_hub=false \
  --output_dir=./models/act_so101_arm \
  --job_name=train_act_so101_arm \
  --steps 1000 \
  --eval_freq 250 \
  --save_freq 500 
  # --resume=true
  # --config_path=drive/MyDrive/act_so101_arm/checkpoints/last/pretrained_model/train_config.json 