Redshift pe access control based on schema via IAM role 

; - Anshu
======================================================================

This feature should support multi tenancy architure vision, where tenancy security and privacy needs to be maintained. 
The role based access should be given to users and he should be able to see only data related to his tenant. 

================================


In my understanding each customer/user gets its own schema.
Its not like one schema is shared by many users and there is row level security?


Step-by-step: Schema-level access control in Redshift







Role based access control(RBAC) in Amazon Redshift :

By using role-based access control (RBAC) to manage database permissions in Amazon Redshift, 
you can simplify the management of security permissions in Amazon Redshift.

Granting and revoking of permissions is performed at the role level, without the need to update permissions on individual database objects.

Reference link : 
https://docs.aws.amazon.com/redshift/latest/dg/t_Roles.html?sc_channel=EL&sc_campaign=Demo_2022_vid&sc_medium=YouTube&sc_content=&sc_detail=CUSTOMER_ENGAGEMENT&sc_country=US

Use roles to manage database privileges for your workload in Amazon Redshift.

The idea is to assign privillege to roles and then assign roles to user 


Grant roles to roles - Role nesting 

Aws redshift console and see redshift RBAC in action 
Redshift query editor: 
we have redshift producer cluster - (we have accessed the producer cluster using aws super user)
it has the database name dev also it has schema name sales

set session authorization 'dbadmin';

create role sales_ro;
create user user1 password 'Test123';
grant usage on schema sales to role sales_ro;

grant select on all tables in schema sales to role sales_ro;
grant role sales_ro to user1;

set session authorization 'user1';
select CURRENT_USER;

select * from sales.nation limit 10;

system views 
select * from svv_user_grants;
select * from svv_role_grants;
select * from svv_relation_privillages;

check with table created in different schema


====================================================
role-based schema-level access control in Redshift
===================================================

There is RBAC model in redshift 
By using role-based access control (RBAC) to manage database permissions in Amazon Redshift, 
you can simplify the management of security permissions in Amazon Redshift.

With RBAC, you can create roles with permissions to run commands that used to require superuser permissions.

Schema-level access control in Redshift :

1. Create a schema for each user 

CREATE SCHEMA tenant1_schema;
CREATE SCHEMA tenant2_schema;

2. Create roles per tenant

-- Tenant roles
CREATE ROLE tenant1_role;
CREATE ROLE tenant2_role;


3. Grant schema privileges to roles
each user role gets access only to its schema.

-- Tenant 1 role access
GRANT USAGE ON SCHEMA tenant1_schema TO ROLE tenant1_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA tenant1_schema TO ROLE tenant1_role;

-- Future-proofing: new tables in tenant1_schema automatically get grants
ALTER DEFAULT PRIVILEGES IN SCHEMA tenant1_schema
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLES TO ROLE tenant1_role;

-- Tenant 2 role access
GRANT USAGE ON SCHEMA tenant2_schema TO ROLE tenant2_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA tenant2_schema TO ROLE tenant2_role;

ALTER DEFAULT PRIVILEGES IN SCHEMA tenant2_schema
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLES TO ROLE tenant2_role;

4. Assign users to roles

-- Map tenant1_user to tenant1 schema via role
GRANT ROLE tenant1_role TO USER tenant1_user;

-- Map tenant2_user to tenant2 schema via role
GRANT ROLE tenant2_role TO USER tenant2_user;

Now ,

tenant1_user can only query/write in tenant1_schema

tenant2_user can only query/write in tenant2_schema



For multi-tenant access for support team,

-- Create admin role
CREATE ROLE admin_role;

-- Admin inherits all tenant roles
GRANT ROLE tenant1_role TO ROLE admin_role;
GRANT ROLE tenant2_role TO ROLE admin_role;

-- Assign admin role to support user
GRANT ROLE admin_role TO USER support_user;


Amazon Redshift Query Editor v2 -- To Execute Redshift Access Control Queries
need admin access 
===================

IAM role using redshift wale role 

quick site - redshift - IAM role - reshift 








