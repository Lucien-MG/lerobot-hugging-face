.venv/bin/lerobot-teleoperate \
    --fps 10 \
    --robot.type=so101_follower \
    --robot.port=/dev/ttyACM0 \
    --robot.id=epita_follower_arm \
    --robot.cameras="{ front: {type: opencv, index_or_path: 2, width: 1280, height: 720, fps: 10}}" \
    --teleop.type=so101_leader \
    --teleop.port=/dev/ttyACM1 \
    --teleop.id=epita_leader_arm \
    --display_data=true