
# ==========================================
# EKS Cluster Security Group
# ==========================================

resource "aws_security_group" "eks_cluster" {
  name        = "${var.project_name}-eks-cluster-sg"
  description = "Security group for FlightOps EKS cluster"
  vpc_id      = aws_vpc.flightops_vpc.id

  tags = {
    Name    = "${var.project_name}-eks-cluster-sg"
    Project = var.project_name
  }
}

# ==========================================
# EKS Worker Nodes Security Group
# ==========================================

resource "aws_security_group" "eks_nodes" {
  name        = "${var.project_name}-eks-nodes-sg"
  description = "Security group for FlightOps worker nodes"
  vpc_id      = aws_vpc.flightops_vpc.id

  tags = {
    Name    = "${var.project_name}-eks-nodes-sg"
    Project = var.project_name
  }
}

# ==========================================
# Allow HTTPS from Worker Nodes to Cluster
# ==========================================

resource "aws_security_group_rule" "cluster_ingress_from_nodes" {
  type                     = "ingress"
  description              = "Allow HTTPS from worker nodes"
  from_port                = 443
  to_port                  = 443
  protocol                 = "tcp"
  security_group_id        = aws_security_group.eks_cluster.id
  source_security_group_id = aws_security_group.eks_nodes.id
}

# ==========================================
# Allow Cluster to communicate with Worker Nodes
# ==========================================

resource "aws_security_group_rule" "nodes_ingress_from_cluster" {
  type                     = "ingress"
  description              = "Allow cluster communication"
  from_port                = 1025
  to_port                  = 65535
  protocol                 = "tcp"
  security_group_id        = aws_security_group.eks_nodes.id
  source_security_group_id = aws_security_group.eks_cluster.id
}

# ==========================================
# Allow Worker Nodes to communicate with each other
# ==========================================

resource "aws_security_group_rule" "nodes_ingress_self" {
  type              = "ingress"
  description       = "Allow worker nodes to communicate with each other"
  from_port         = 0
  to_port           = 65535
  protocol          = "-1"
  security_group_id = aws_security_group.eks_nodes.id
  self              = true
}
