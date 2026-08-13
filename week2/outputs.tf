output "lb_public_ip" {
  description = "Public IP of the Load Balancer — the URL to test the app: http://<this_ip>"
  value       = oci_load_balancer_load_balancer.week2_lb.ip_address_details[0].ip_address
}

output "instance_private_ip" {
  description = "Private IP of the compute instance (needed for the Bastion session command below)."
  value       = oci_core_instance.private_instance.private_ip
}

output "instance_ocid" {
  description = "OCID of the private instance."
  value       = oci_core_instance.private_instance.id
}

output "jump_vm_public_ip" {
  description = "Public IP of the Jump VM — your entry point into the private subnet."
  value       = oci_core_instance.jump_vm.public_ip
}

output "ssh_hop1_to_jumpvm" {
  description = "Step 1: SSH from your laptop into the Jump VM."
  value       = "ssh -i \"C:\\Users\\alyta\\.ssh\\week2_instance_key.pem\" opc@${oci_core_instance.jump_vm.public_ip}"
}

output "ssh_copy_key_to_jumpvm" {
  description = "Step 2 (separate terminal, from your laptop): copy your private key onto the Jump VM so it can hop onward."
  value       = "scp -i \"C:\\Users\\alyta\\.ssh\\week2_instance_key.pem\" \"C:\\Users\\alyta\\.ssh\\week2_instance_key.pem\" opc@${oci_core_instance.jump_vm.public_ip}:/home/opc/"
}

output "ssh_hop2_to_private_instance" {
  description = "Step 3 (run INSIDE the Jump VM, after chmod 400 on the copied key): SSH onward to the private instance."
  value       = "ssh -i week2_instance_key.pem opc@${oci_core_instance.private_instance.private_ip}"
}
