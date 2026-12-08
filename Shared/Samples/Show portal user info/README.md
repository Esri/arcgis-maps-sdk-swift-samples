# Show portal user info

Retrieve a user's details via a Portal.

![Image of show portal user info sample](show-portal-user-info.png)

## Use case

Portal information can be used to build a user interface. For example, the portal user's thumbmnail can be shown to indicate that they are currently logged in.

## How to use the sample

Enter your ArcGIS Online credentials for the specified URL.

## How it works

1. Present the user with an editable text field for entering a portal URL.
2. Create and load a portal with the URL.
3. If the portal is secured, it may potentially issue an authentication challenge.
4. Display the desired portal info once loading has successfully completed. Otherwise, if loading failed, display the error.
5. Upon successful login, get a `PortalUser` using `portal.user`. Get user attributes using:
   * `portalUser.portalName`
   * `portalUser.username`
   * `portalUser.email`
   * `portalUser.creationDate`
   * `portalUser.thumbnail.image`
6. The "Sign out" button clears any saved credentials.

## Relevant API

* [OAuthUserConfiguration](https://developers.arcgis.com/swift/api-reference/documentation/arcgis/oauthuserconfiguration)
* [Portal](https://developers.arcgis.com/swift/api-reference/documentation/arcgis/portal)
* [PortalInfo](https://developers.arcgis.com/swift/api-reference/documentation/arcgis/portalinfo)
* [PortalUser](https://developers.arcgis.com/swift/api-reference/documentation/arcgis/portaluser)

## About the data

This sample signs into your ArcGIS online account and displays the user's profile information.

## Tags

account, avatar, bio, cloud and portal, email, login, picture, profile, user, username
