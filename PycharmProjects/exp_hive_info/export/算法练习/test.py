msg = "Ni hao"
def outer():
    msg = "Hello"
    def inner():
        # nonlocal msg
        msg = "Hi"
        print(msg)
    inner()
    print(msg)
print(msg)
outer()