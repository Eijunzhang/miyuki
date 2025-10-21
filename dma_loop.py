from pynq import Overlay
from PIL import Image
import numpy as np
from numpy import asarray
ol = Overlay("design_1.bit")



im = Image.open(r"img7.png")  
im = asarray(im)
for x in im:
    print(x)
#concatenating the input signals
im_b = []
im_d = []
for x in im:
    for y in x:
        z = bin(y).replace("0b", "")
        z = z.zfill(8)
        im_b.append(z)
a = int(len(im_b)/8)        
for i in range(a):
    mystring = im_b[8*i + 7] + im_b[8*i + 6] + im_b[8*i + 5] + im_b[8*i + 4] + im_b[8*i + 3] + im_b[8*i + 2] + im_b[8*i + 1] + im_b[8*i]
    #mystring = "123" + "456"
    decimal_number = int(mystring, 2)
    im_d.append(decimal_number)

large_number = 18302063728033398269
modified_im_d = [large_number if x == 0 else x for x in im_d]
print(modified_im_d)

#define dma function 
dma = ol.axi_dma_0
dma_send = dma.sendchannel
dma_recv = dma.recvchannel

#import library
from pynq import allocate
import numpy as np

#allocate memory space for input buffer
data_size = 98
input_buffer = allocate(shape=(data_size,), dtype=np.uint64)
for i in range(data_size):
    input_buffer[i] = modified_im_d[i]
print(input_buffer)

#allocate memory space for output buffer
output_buffer = allocate(shape=(data_size,), dtype=np.uint64)
for i in range(data_size):
    output_buffer[i] = 10 
print(output_buffer)

#dma transfer function call
dma_recv.transfer(output_buffer)
dma_send.transfer(input_buffer)
dma_recv.wait()
dma_send.wait()

#dma register map
dma.register_map

#print out address information
print("Input buffer address   :", hex(input_buffer.physical_address))
print("Output buffer address  :", hex(output_buffer.physical_address))
print("---")
print("DMA Source address     :", hex(dma.register_map.MM2S_SA.Source_Address))
print("DMA Destination address:", hex(dma.register_map.S2MM_DA.Destination_Address))

#print out and delete
print(output_buffer)
del output_buffer,input_buffer