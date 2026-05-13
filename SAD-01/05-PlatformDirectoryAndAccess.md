# Platform directory and access

TODO


## General Requirements:

- Each user will have standard user profile information and config you would expect to find in a SaaS application. Users will be of a type normal, delegated control or guardian control.
- Delegated control users appoint other users to act on their behalf they may rescind those permissions at any time.
- Guardian controlled users have a guardian or parent that can control their account and profile. They cannot become a normal user unless the guardian (a normal user) releases them or they reach the age of 16.
- Users can optionally have a system role such as support agent or admin.
- Users can be part of multiple groups.
- Users can optionally belong to an organisation and have roles for that organisation such as support team or admin team user.
- All users can belong to groups.
- Groups can have owners. An owner will be a user or an organisation.
- - Groups can have admins. These can be users appointed by owner users, or organisation users with a role of admin.
- Groups can have members these are users, either delegated, guardian controlled or normal users.
- Groups will be of the type family, care, institution, school or friend.
- Friend groups allow users to be members with restricted permissions such as send-messages, share-location
- Family groups all users to be members. The admin and owners will have full control over delegated and guardian controlled members connected to the group. So they can enforce sharing of those members location and other data. Normal users connected to the group will be able to choose what they share with the group.
- Care groups allow guardian controlled or delegated users to be added to them by the user that controls them. The controlling users will determine what information is shared with that care group.
- Care groups allow normal users to join them and they get to choose what information is shared with the group.
- Institution groups have full control over their members. Users who have permissions for the organisation linked to an institution group have admin/owner rights for that group. Members cannot see other members in these groups.
- School groups do no allow for any permissions or control and purely exist for system management. No users are owners or admins for these groups.
- Users can be categorised as general-public kr organisation linked. Allowing us to delete all data relating to an organisation and its users if required.
- All user information will be tenanted to a specific region