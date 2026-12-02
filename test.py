import torch
import numpy as np

device = torch.device("cuda")

print("GPU:", torch.cuda.get_device_name(0))

a = torch.randn(1024, 1024, device=device, requires_grad=True)
b = torch.randn(1024, 1024, device=device)

c = torch.matmul(a, b)
loss = c.mean()
loss.backward()

print("Matrix multiplication:", c.shape)
print("Gradient:", a.grad.shape)
print("Loss:", loss.item())
print("GPU memory allocated:",
      torch.cuda.memory_allocated() / 1024**2, "MB")

print("GPU TEST PASSED")
