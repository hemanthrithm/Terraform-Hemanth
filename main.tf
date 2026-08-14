module "network"{
    source = "./modules/network"

    name = "my-app"
    vpc_cidr = "10.0.0.0/16"
    public_subnet_cidr = "10.0.1.0/24"
    availability_zone = "us-east-1"

}


module "web_server" {
    source = "./modules/compute"
    ami_id = "ami-0bdc7d025135d7b49"
    instance_type = "t2.micro"
    instance_name = "web-server-1"
    key_name = "hemanth-dev"
    subnet_id = "module.network.public_subnet_cidr"
    security_group_ids  = [module.network.default_security_group_id]
}