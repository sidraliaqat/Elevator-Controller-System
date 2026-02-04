
// =============================================================
// 4-FLOOR ELEVATOR CONTROL SYSTEM (0,1,2,3)
// Author: Sidra (Semester Project)
// Tool: ModelSim
// =============================================================

module elevator_project(
    input  wire clk,
    input  wire reset,
    input  wire [3:0] req,          // req[0]=F0 ... req[3]=F3
    output reg  [1:0] floor,        // current floor
    output reg  direction,          // 0=IDLE, 1=MOVING
    output reg  door                // 1=OPEN, 0=CLOSE
);

// -------- States --------
parameter IDLE = 2'b00;
parameter MOVE = 2'b01;
parameter DOOR = 2'b10;

reg [1:0] state;
reg [1:0] door_timer;
reg [3:0] pending_req;
reg       move_up;

// -------- Store Requests --------
always @(posedge clk or posedge reset) begin
    if (reset)
        pending_req <= 4'b0000;
    else
        pending_req <= pending_req | req;
end

// -------- FSM --------
always @(posedge clk or posedge reset) begin
    if (reset) begin
        state <= IDLE;
        floor <= 2'd0;
        door  <= 1'b0;
        direction <= 1'b0;
        door_timer <= 2'd0;
        move_up <= 1'b1;
    end
    else begin
        case (state)

        // -------- IDLE --------
        IDLE: begin
            door <= 1'b0;
            direction <= 1'b0;

            if (pending_req[floor]) begin
                state <= DOOR;
            end
            else if (pending_req != 4'b0000) begin
                if (pending_req > (4'b0001 << floor))
                    move_up <= 1'b1;
                else
                    move_up <= 1'b0;

                direction <= 1'b1;
                state <= MOVE;
            end
        end

        // -------- MOVE --------
      MOVE: begin
    direction <= 1'b1;

    // Move one floor
    if (move_up && floor < 3)
        floor <= floor + 1'b1;
    else if (!move_up && floor > 0)
        floor <= floor - 1'b1;

    // Check AFTER move
    if (pending_req[
        move_up ? (floor + 1'b1) : (floor - 1'b1)
    ])
        state <= DOOR;   // requested floor ? open door
    else
        state <= MOVE;   // keep moving
end


        // -------- DOOR --------
        DOOR: begin
            door <= 1'b1;
            door_timer <= door_timer + 1'b1;

            if (door_timer == 2'd1) begin   // EXACT 2 cycles
                door <= 1'b0;
                door_timer <= 2'd0;
                pending_req[floor] <= 1'b0;
                state <= IDLE;
            end
        end

        endcase
    end
end

endmodule
