# Number Theory: Addition

In this lab you've learned the basics of number theory as it relates to addition.

## Rubric

| Item | Description | Value |
| ---- | ----------- | ----- |
| Summary Answers | Your writings about what you learned in this lab. | 25% |
| Question 1 | Your answers to the question | 25% |
| Question 2 | Your answers to the question | 25% |
| Question 3 | Your answers to the question | 25% |

## Lab Questions

I learned how binary addition works at the bit level. The stairway light made XOR click for me as 
"adding without carry" which led into building a half adder followed by a full adder that adds A, 
B and a carry in. I sketched K maps for the full adder, I was able to see why the carry is 1 when
2 inputs are 1. This was good practice at writing the modules in verlog and connecting them together 
with wires. Though I learned the wires weren't really necessary in this case which could make the code
cleaner and quicker to write in the future. I got some more practice with the BASYS 3 board by editing the
constraints file to use only the inputs and outputs involved in this project. I initially made a truth table
for the full adder consisting of both 2 bit inputs and 3 outputs for LSB sum, MSB sum, and MSB carry out. I 
made this so I could go through each row and test it on the board to make sure the outputs match the inputs.
They all did, but something more interesting that was pointed out was you can just do addition and verify the 
results by observing which LED's turn on. I found this approach more engaging because it didnt limit me to the 
additions on my table, but I could just use the switches to create various numbers and see if the resulted addition
makes sense on the output. 

### 1 - How might you add more than two bits together?

I would stack 1 bit adders in a row. The lowest bit adds first, and if it overflows, that carry goes into the next bit.
Do that for each bit from right to left and you get a multibit adder.

### 2 - What is the importance of the XOR gate in an adder?

The XOR gate decides the sum bit. With two inputs, XOR is only 1 when only one of the inputs is 1, which is what 
adding without carry means. With a carry in, the sum is just odd number of 1's, which is XOR across the inputs.

### 3 - What is the largest number a two bit adder can handle? What happens when you go over?

Each input is 2 bits (0-3). The biggest case is 3 + 3, which = 6. 6 in binary is 110. That needs two sum LED's
plus the carry LED. Sum LED's show 0, carry LED's show 1. Together that would give us 110. If I ignore the carry 
LED's, it looks like it "wraps around" so I'd read it wrong.

