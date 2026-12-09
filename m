Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796816240;
	b=XiOBWFNi+I9F6RQVdZSq6cdNtwxn7iU1AxuhIYS1SM15QkTWWdZQjO0h5j7d1zIIa5Wi
	 trUDFtmWtGvncWzdZMy3qjrKmFJBShggZnkHWTButUEOd8YLddisCAxe/Zy9HEPDw/yqy
	 r8fq/iV4xXjkyZAI710duZsJWGr+NqltzOxvnvjmm7svxAfihMdzvohhAkEvIe1gUkKYy
	 KLbrHWYQO9DALb6mJRd0FWWID3U4jd4o/jiSCPkegQWoyTFEUqtOHxrRwwedT0n0PvvP4
	 9Fxg/uTSdCP+fkSCp0wGGr4pEUe0nAr/LWkX3aR/+YgTsE0ARTOQFVpcJBpMrevkjjw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796816240;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=rWdDnNRLTkrsdI2n034Trae2CB8O7N9IIyyrB/MkTcQ=;
	b=I7ljCxUkey3b7t6NwfB4YYDBYfAKs6w8pngo4zIWbC7uOgLZRoL6wVwrLC9RS1s/DHkV
	 y0e4NHBbQLvpWF8qix/ZcsWBrwDfHfAgy813eGwL+KbZDFOpnPCL3HsKnHLCS82YAtvWG
	 oM++JgHmATikNuJzyY+T9C3lFrGlQ9jZhMdZud4eXXXFZK2HXv5SCtCie84kcKbKu9K5S
	 MqdsOTCj6CX3S086BxeCQMZJSuCFjsKenDm549zGiOfrGB+a3LmlCD+ebS6lMx9VszxYV
	 WKJhh726cEJWZIH/3L5CElAYVv6q8+vxpPcyo1AVEVQ1e062ZVYV9VS3IRR3y9IPXaQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YLkAAvpk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08A55606A32F;
	Wed,  9 Dec 2026 11:37:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YLkAAvpk
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796816239;
	b=fvZbzEwXKae6Jj3hQWVAPhct1j4TR/O12uVS7rBn13CI8wxMHTUBYy2VSD+eKfqchD11
	 sOTZBWAxEClAjVXJ3KUpoYyIX9AJ6PAxwFIpXVSp1DEwGzAQUQigVrquVBuvrjoKdURTm
	 qVU7K366rKRSS/q6B5jJmmCorjJS97uZytSbr7aFEarjGNH/+/FIjsjynEsjsEPHz7DIy
	 U4c2xU8NonD8iit8uXAxLKjwJcK3e8XjsscPZw9MkCy7/cyE5GxPwAYCAoP1obT5d4vhP
	 RvSG5GVsB1O3g38wXg4luSd22FGNaVJpsTFZXldJAdj24eMckgaz+Jo3wSpuoMKQc+A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796816239;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=rWdDnNRLTkrsdI2n034Trae2CB8O7N9IIyyrB/MkTcQ=;
	b=r531a8J9BPa28OrcbiaHBulUzm/mxMnWEItxIVekJWUyjj1K2QXkZDwXDsuXg7Hot1CQ
	 CP6j7JOEMF0GnOHb/T/exEbYO8Jk+lNNG1MOHPvfe66rOrNQXc5aqB6ToRJ+W8yvKuOWG
	 YBTsAuyR+MK6FdAv7r1QEGvpNDLK29K1pGjmwVyosp3e8Bos6TPaJxgJZLP7DpBAAkjjW
	 DbiZjtBNStVWWjG1Lh6LQZALzT+QTDwUjGcJR8m/YFlbQZFebISFXioGchCunZ6NSEhEb
	 CV04mw5zmTOyjCtby4GmY3incLGJYcKGP/ZaCo5PYTBuWiwb+kJ9phanWTdXkwwswbg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2A7001F00A10;
	Wed,  9 Dec 2026 11:37:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796816239;
	bh=rWdDnNRLTkrsdI2n034Trae2CB8O7N9IIyyrB/MkTcQ=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=YLkAAvpkw3MyMlca9jstoc883w7M/NG9oHHKMvxw6Vz8a8XHCnzZNhxf++kVS9Z57
	 z6QFxMHcuXVKV9wSS/TGrWKV1eUxRQXTjBwBuWfPNTDiv0lrbtU5FJdyoJwfaIi3YX
	 ILc1D3nJfGpt9fwdaa0/l3WR4UWPqw2TDrMQsbjG7iZUyFk3T2KVsHI3aa1eyKLEAi
	 1ZhFvcCw0ztl/IlWi6/OpTDny2rVljneyVLMPmSp2RF+Dyr7qR8ZOajpUDADsERU2F
	 +jg20MNAyLj7MKGiAqfd40lQxQndcK/urd+goY8icKtJzlzJdfWPDTcxuXyzcJHbSC
	 phYcwmBFstKxA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id AE34351886;
	Wed,  9 Dec 2026 11:37:18 +0000 (UTC)
From: James Sawyer via B4 Relay <devnull+james.jamessawyer.co.uk@kernel.org>
Date: Wed, 09 Dec 2026 11:37:16 +0000
Subject: [PATCH net-next] vsockmon: require CAP_NET_ADMIN in the initial
 user namespace
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261209-vsockmon-init-cap-v1-1-42571eebe844@jamessawyer.co.uk>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMwQrCMBAFf6Xs2YU2YCX+iniIyVNXcVOysRRK/
 92ox2GYWclQBEbHbqWCWUyyNhh2HcV70BtYUmNyvRsH13ueLcfnKyuLSuUYJj5EhASP0e8TtW4
 quMrye55IUVmxVDr/jb0vD8T6XdK2fQC1F2lQfwAAAA==
X-Change-ID: 20261209-vsockmon-init-cap-7ceade9e695d
To: Stefano Garzarella <sgarzare@redhat.com>, 
 Bobby Eshleman <bobbyeshleman@meta.com>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, Simon Horman <horms@kernel.org>, 
 Stefan Hajnoczi <stefanha@redhat.com>, virtualization@lists.linux.dev, 
 kvm@vger.kernel.org, netdev@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796816238; l=5616;
 i=james@jamessawyer.co.uk; s=20261203; h=from:subject:message-id;
 bh=UamBOQW6ghU7BavWivzKiave10lCyqYAGHV//xyV4SI=;
 b=Ne3ssH+Y9iRGg19EfYxoUTfZcVTIrI29GWz59A9SN+jeYf48bcVTG1GDtoa7/S1XYSNLLcxgL
 VoQx5VEENGhBa55QcB1oPSgqLoScO9IOiJ1/jHIbkcC+I2wJw0k3S/Q
X-Developer-Key: i=james@jamessawyer.co.uk; a=ed25519;
 pk=97d0xHacZOmlJXs5Pj8Vv8mVWW2CBNhqBLMVT3VQjis=
X-Endpoint-Received: by B4 Relay for james@jamessawyer.co.uk/20261203 with
 auth_id=1733
X-Original-From: James Sawyer <james@jamessawyer.co.uk>
Reply-To: james@jamessawyer.co.uk
Content-Transfer-Encoding: 7bit

From: James Sawyer <james@jamessawyer.co.uk>

vsock taps copy every packet the virtio, vhost and loopback transports
send or receive to the vsockmon devices of every namespace that can reach
it, which by default is every namespace. Creating a vsockmon only needs
CAP_NET_ADMIN in the caller's network namespace, which RTM_NEWLINK checks
against the namespace's owning user namespace. Any user gets that by
creating a user namespace, so an unprivileged user can capture vsock
traffic, payload included: host agents talking to guests over vhost-vsock,
a guest's channel to its host, and other users' loopback streams.

This predates vsock namespace support. Taps were global before it, and
creating the device never required more than namespace-local
CAP_NET_ADMIN, so the check that "CAP_NET_ADMIN is needed to sniff"
appeared to give has not held since vsockmon was added.

Commit 2388bb763e32 ("vsock: only deliver taps to namespaces that can
reach the device") filters taps by vsock namespace mode, which protects
local-mode namespaces. A new namespace is in global mode unless an
administrator opts in to local mode, and global namespaces reach each
other, so the default configuration stays open after that commit.

Require CAP_NET_ADMIN in the initial user namespace to create a vsockmon,
and mark the device netns-immutable so a tap created by a privileged user
cannot be moved into a less privileged namespace afterwards.

The only behaviour change is for a vsockmon created from a non-initial
user namespace, which now fails with an extack message. Root in the
initial user namespace, including privileged containers that share it,
is unaffected.

This issue was found and the fix written with AI assistance.

Fixes: 0b2e66448ba2 ("VSOCK: Add vsockmon device")
---
Notes for reviewers (not for the commit):
- This is the follow-up to Stefano's question on 2388bb763e32 ("vsock:
  only deliver taps to namespaces that can reach the device"): a user in a
  global-mode namespace can create a user namespace, gain namespace-local
  CAP_NET_ADMIN and capture all global vsock traffic.
  https://lore.kernel.org/all/20261116-vsock-tap-net-v1-1-7e24f45adad3@meta.com/
- On Bobby's point that the checks should only apply where CAP_NET_ADMIN
  was required before the netns work: creating a vsockmon has always
  passed RTM_NEWLINK's netlink_net_capable(), which is checked against the
  netns's owning user namespace, and the tap list was global. So the
  initial-user-namespace requirement is new; it is not a restoration of
  something the netns series removed.
- On Paolo's compatibility concern: the only users who lose anything are
  those creating a vsockmon from a non-initial user namespace. Root on the
  host and privileged containers that share the initial user namespace
  are unaffected. I don't know of a tool that relies on unprivileged
  vsockmon creation; if you know of one, I'd like to hear about it.
- Targeted at net-next, where 2388bb763e32 went, because of Paolo's
  compatibility concern. netdev rules ask for a Fixes tag on fixes in
  either tree, so I added one. If you would
  rather this not reach stable because of the behaviour change, I'm happy
  to drop it.
- Tested on x86_64 net-next 984c1923938c (QEMU/KVM), which includes
  2388bb763e32. Without the patch, an unprivileged user in a new user and
  network namespace (default global vsock mode) created a vsockmon and
  captured another user's loopback vsock payload. With the patch, creation
  fails with the extack message, root in the initial namespace can still
  create a vsockmon and capture, and moving it to another netns fails
  because the device is netns-immutable. The same result was seen earlier
  on arm64 7.4-rc3 (net). W=1 build of vsockmon.o is clean.
- Found and fixed with AI assistance, per
  Documentation/process/coding-assistants.rst. The test scripts are
  available on request.
---
 drivers/net/vsockmon.c | 25 +++++++++++++++++++++++++
 1 file changed, 25 insertions(+)

diff --git a/drivers/net/vsockmon.c b/drivers/net/vsockmon.c
index 53fb76d574c6..d7d3754ac3e7 100644
--- a/drivers/net/vsockmon.c
+++ b/drivers/net/vsockmon.c
@@ -95,12 +95,37 @@ static void vsockmon_setup(struct net_device *dev)
 
 	dev->mtu = DEFAULT_MTU;
 	dev->pcpu_stat_type = NETDEV_PCPU_STAT_LSTATS;
+
+	/* A tap may only see what its creator was allowed to see; do not
+	 * let it be handed to another namespace after creation.
+	 */
+	dev->netns_immutable = true;
+}
+
+static int vsockmon_newlink(struct net_device *dev,
+			    struct rtnl_newlink_params *params,
+			    struct netlink_ext_ack *extack)
+{
+	/* vsock taps receive packets from every network namespace that can
+	 * reach the sender, and on kernels or configurations without vsock
+	 * namespace isolation that is all of them. Namespace-local
+	 * CAP_NET_ADMIN, which any user gets from a user namespace, must
+	 * not be enough to watch other namespaces' traffic.
+	 */
+	if (!capable(CAP_NET_ADMIN)) {
+		NL_SET_ERR_MSG(extack,
+			       "vsockmon requires CAP_NET_ADMIN in the initial user namespace");
+		return -EPERM;
+	}
+
+	return register_netdevice(dev);
 }
 
 static struct rtnl_link_ops vsockmon_link_ops __read_mostly = {
 	.kind			= "vsockmon",
 	.priv_size		= sizeof(struct vsockmon),
 	.setup			= vsockmon_setup,
+	.newlink		= vsockmon_newlink,
 };
 
 static __init int vsockmon_register(void)

---
base-commit: 984c1923938c745ae5f286c48af047a589ffcaa1
change-id: 20261209-vsockmon-init-cap-7ceade9e695d

Best regards,
--  
James Sawyer <james@jamessawyer.co.uk>


