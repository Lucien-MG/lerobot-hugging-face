rm -rf '/home/lucien/.cache/huggingface/lerobot/fakerepos/eval_so100'

.venv/bin/lerobot-record  \
  --robot.type=so101_follower \
  --robot.port=/dev/ttyACM0 \
  --robot.cameras="{ front: {type: opencv, index_or_path: 2, width: 640, height: 480, fps: 10}}" \
  --robot.id=epita_follower_arm \
  --display_data=True \
  --dataset.repo_id=fakerepos/eval_so100 \
  --dataset.push_to_hub=False \
  --dataset.single_task="Put lego brick into the transparent box" \
  --teleop.type=so101_leader \
  --teleop.port=/dev/ttyACM1 \
  --teleop.id=epita_leader_arm \
  --policy.type=act \
  --policy.repo_id=Lpremier/my_pick_and_place_policy_cube_in_yellow_box_easy \
  --policy.pretrained_path=Lpremier/my_pick_and_place_policy_cube_in_yellow_box_easy
  # --policy.pretrained_path="/home/lucien/.cache/huggingface/lerobot/Lpremier/my_pick_and_place_policy_3" 