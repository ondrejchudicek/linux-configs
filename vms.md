Add current user to libvirt group

sudo usermod -aG libvirt "$USER"


Check that the KVM kernel modules are loaded. You should see kvm_intel or kvm_amd, plus the main kvm module:

lsmod | grep kvm


Im not adding libvirtd.service and virsh to start add boot, i run everything in starvm.sh
