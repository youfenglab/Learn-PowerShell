# Test an iinstance. 
# The [adsi] is a type shortcut which provide a quick way to create and work 
# with directory entries through Active Directory Service Interfaces.
[adsi] "LDAP://localhost:389/dc=TestLDS,dc=local"


# Create an organizational unit (OU)
$domain = [adsi] "LDAP://localhost:389/dc=TestLDS,dc=local"
$salesOrg = $domain.Create("OrganizationalUnit", "OU=Sales")
$salesOrg.Put("Description", "Sales Headquarters, SF")
$salesOrg.Put("wwwHomePage", "http://testlds.com/sales")
$salesOrg.Setinfo()