# prpl modifications to upstream obuspa

## 009-remove-device-security-certificate.patch

Add define REMOVE_DEVICE_SECURITY_CERTIFICATE to remove OBUSPA's own Device.Security. tree

Define REMOVE_DEVICE_SECURITY_CERTIFICATE to expose tr181-security's:
- Device.Security.Certificate.
- Device.Security.CABundle.

to obuspa and therefore to the outside world over USP.

## 010-load_agent_cert_cb.patch

Implement load_agent_cert_cb vendor hook

load_agent_cert_cb is a vendor hook (callback) already declared in
obuspa. When it is registered, it is called to load the device private
key and device certificate into the provided openssl context. It is
called by obuspa core to initialize the openssl context of all MTP
connections.

If obuspa is given the following two environment variables:
- CertificateURI
- PrivateKeyURI

register the hook, and when the hook is called, extract their values and
load the given security credentials.

Add support for pkcs#11 private key URI as well as file path.

## Running as a non-root user

obuspa runs as user `obuspa` and group `obuspa`, with no capabilities. The
package declares both with a fixed id (`USERID`); the user is also a member
of the `certificates` group, which can read the agent key in SoftHSM.

The build options `CONFIG_OBUSPA_RUN_AS_USER` and `CONFIG_OBUSPA_RUN_AS_GROUP`
select the user and group, both `obuspa` by default. Set both to `root` for
the behaviour of earlier releases.

The init script prepares, as root, what obuspa writes:

- the database is `/etc/obuspa/obuspa.db`, in a directory owned by obuspa;
  a database left at `/etc/obuspa.db` by an earlier release is moved there
- `/var/run/usp`, which holds the USP Broker sockets, is owned by obuspa;
  sockets left there by an obuspa that ran as root are handed over
- the CLI socket is `/var/run/usp/usp_cli` (patch 006); the
  `/tmp/usp_cli` of earlier releases is removed
