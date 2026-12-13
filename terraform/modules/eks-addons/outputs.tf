output "vpc_cni_addon_version" {
  description = "Installed VPC CNI add-on version"
  value       = aws_eks_addon.vpc_cni.addon_version
}

output "coredns_addon_version" {
  description = "Installed CoreDNS add-on version"
  value       = aws_eks_addon.coredns.addon_version
}

output "kube_proxy_addon_version" {
  description = "Installed kube-proxy add-on version"
  value       = aws_eks_addon.kube_proxy.addon_version
}

output "ebs_csi_driver_addon_version" {
  description = "Installed EBS CSI driver version"
  value       = try(aws_eks_addon.ebs_csi_driver[0].addon_version, null)
}