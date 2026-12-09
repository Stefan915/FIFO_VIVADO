This is a project that simulates a hardware level FIFO queue using Verilog in Vivado.
Queue size and data size can be modified through parameters.
All actions are synchronous.
The module sends feedback through the ERROR, FULL, EMPTY ports.
Error activates if you try to pop/push while empty/full.
Sample wave-form:
<img width="1915" height="323" alt="image" src="https://github.com/user-attachments/assets/360b4d54-03a1-4dc1-8893-3ddbe7dd4234" />
Module:
<img width="1359" height="427" alt="image" src="https://github.com/user-attachments/assets/8ebfa42b-a923-496d-ad87-a0e968e91099" />
