# gate-level-4-2-compressors_8x8-Dadda-Multiplier

why power is high ?
jo 8x8 Dadda multiplier hai, woh ek combinational circuit hai (isme koi clk signal use nahi kiya gaya hai, yeh pure combinatorial logic hai).
Jab aap Vivado mein implementation karte hain aur inputs/outputs par koi registers (flip-flops) nahi hote, toh Vivado default I/O standard (jaise LVCMOS25 ya LVCMOS18 high drive strength par) set kar deta hai. Jab aap bina clock ke direct pins test karte hain ya simulation/implementation chalate hain, toh tool un I/O pads par unrealistic switching power calculate kar leta hai, jisse power bohot zyada (14 Watts!) dikhane lagta hai aur temperature warning aane lagti hai.
