Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796938491;
	b=VX21TKssZhl1nQOpmwMnxwNJmA5lY/hSasPvqW42Z+h2/3yGCnamATBlkPfwQiinxs/F
	 I9XDI7+XdT4dCMGv3UpqtVfpgIenyEuNVXTJO3079HyxxqM05coyZPQC4jjXCsPtRdXrV
	 kzcOWa6vKcNEfq8iQgtB9/+dmErKY0wF0oRjPVl/Y+LniimyytIpgcNGWEqhI7AYhx/dx
	 FdCs8VrQkTILp1ezZwo4imZ3mIYGTgstgns08T0rRTFUG4v+49AKrZAFfb6/sbp/UUnbU
	 SWsogBojm90n85zhERvFJv+Z8HzPkeyGR4lLw+nq9YDQLRyk8DMnv809yxITVITjBtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796938491;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=0D6VbjHt4WITIf3oU3VKmOTR8DaC9lEhThCLmvSCjGs=;
	b=qG78ssOTl8Y/g8OYe0nkbhQTvvWJxcjGw1tQKDeufjwpBQfDHfidIQYaHfo3CYSAxB/Z
	 j+ysW9tgFqhBBNdRoZW1Y91a02c37WyFTOUBhvI7oLIt57DdNSMRMTbq7rG1w06cwViQh
	 2Xdre08g6UZrF3vGtk8UM/hirryxtq8uH5Rs7e8kTXnEV2oXwExt8XvZNN25DI3zlcHV7
	 OQHhQXt1BLo0+esUxOtraTwY3/cT0NpxkQmdUVfRyS/l+2V0aF8LF1ZZaQvhV/bbR3gac
	 aWTU63g0/tLwWMDwSnecEjWeLA3KEPH82a9U8E01L+wbDoSx+6sYfL+dV694pJSbuAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=oJcN82JV;
	arc=none smtp.remote-ip=185.70.43.25
Received: from mail-4325.protonmail.ch (mail-4325.protonmail.ch [185.70.43.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 114A3606A32E;
	Thu, 10 Dec 2026 21:34:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 114A3606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=oJcN82JV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1796938488; x=1797197688;
	bh=0D6VbjHt4WITIf3oU3VKmOTR8DaC9lEhThCLmvSCjGs=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=oJcN82JV/nj5dYQHlcnk2Hr5Cn7ESuBF+WEMifGDjxG9xFYcSRpb5mj6NpNyuwBDS
	 cpe0/cxxDbwNujDUrFPO3EDKLDXxAbUeEKujylIcuUXqrVUfKDuDGDoM3GJRrafiie
	 CBZ3nMMAMSpiMcJgYcZRFtOK9G35w04mSOmLa0EBccMpxlXG1kM8wLiv54Js/DOktx
	 megW8jb45qV1bhsI4IzHRzIggy0OdyAYnwxkkVbbiwNcSCpTBW4kSjRrxZ8EufpSNO
	 SHqx5RAPdGxnnAj/rdw/ffQTfIZVxl8fVI/Zda/4vMbGpjy7IG8l3YcJZ5SOkLhTnF
	 BkiPrsqPdw9KQ==
Date: Thu, 10 Dec 2026 21:34:45 +0000
To: sashiko-reviews@lists.linux.dev
From: James Sawyer <jamessawyer@protonmail.com>
Cc: James Sawyer <james@jamessawyer.co.uk>, virtualization@lists.linux.dev, kvm@vger.kernel.org, "Michael S. Tsirkin" <mst@redhat.com>, Eugenio Perez <eperezma@redhat.com>
Subject: Re: [PATCH net-next] vsockmon: require CAP_NET_ADMIN in the initial user namespace
Message-ID: <_puDQeIwgodCW6SAAjv23NWSpjc-gIy5BdgDsCKPTHolvb4UUxnYRjJhShmsjxaMMzf8P5k5bsfBZiJf6qooZrXTIbH-lzhTytuLNusw9hE=@protonmail.com>
In-Reply-To: <sashiko-outbox-260920@kernel.org>
References: <20261209-vsockmon-init-cap-v1-1-42571eebe844@jamessawyer.co.uk> <sashiko-outbox-260920@kernel.org>
Feedback-ID: 659972:user:proton
X-Pm-Message-ID: 59c7f50007f3c7e726ac7f18320c04df90a1fbd1
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable


This review arrived shortly before I sent v2, which only added the
missing Signed-off-by, so the two code points still apply to v2.

> [Severity: Low]
> Moving a vsockmon device between network namespaces owned by
> init_user_ns previously succeeded for root and will now fail.

Correct, and intended. Without netns_immutable, a tap created by a
privileged user could be moved into a namespace whose owner could not
have created it, which reopens the hole. The v2 cover letter states the
change. Root can delete the device and create a new one in the target
namespace instead. If the commit message should spell this out, I'll
add a sentence.

> [Severity: Medium]
> Can bare capable(CAP_NET_ADMIN) here be bypassed via a confused-deputy
> write() on a NETLINK_ROUTE socket?

Yes, I think the point is valid. capable() checks the task that calls
write(), not the opener of the socket. netlink_capable() checks both,
through file_ns_capable() on the socket's file and ns_capable() on
current. ->newlink() does not get the skb (struct rtnl_newlink_params
has no skb), so the driver cannot call netlink_capable() itself.

I see two ways to do it properly:

  a) a flag in struct rtnl_link_ops, checked in rtnl_newlink_create()
     with netlink_capable(skb, CAP_NET_ADMIN) before ->newlink();
  b) pass the skb, or the result of that check, in
     struct rtnl_newlink_params.

(a) keeps the check out of the driver and is reusable by any other link
type that should be limited to the initial user namespace. Both turn a
one-file fix into an rtnetlink change, so I'd like a maintainer's
preference before sending v3. The exposure needs a privileged process
that writes attacker-chosen RTM_NEWLINK messages to a socket it
received from the attacker, which is narrower than the case v2 closes,
but it lands on the same capture.

Thanks,
James




Sent from ProtonMail, encrypted email based in Switzerland.

On Thursday, 10 December 2026 at 11:37 AM, sashiko-bot@kernel.org <sashiko-=
bot@kernel.org> wrote:

> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [High] vsockmon: missing mandatory Signed-off-by trailer in commit
>   message
> - [Medium] vsockmon: vsockmon_newlink() uses capable() instead of
>   netlink_capable()
> - [Low] vsockmon: commit message contradicts netns_immutable impact on
>   init_user_ns
> --
>=20
> commit 0a2d58f2bd623148b3a821051ee1e69f1eeba8be
> Author: James Sawyer <james@jamessawyer.co.uk>
>=20
> > vsockmon: require CAP_NET_ADMIN in the initial user namespace
> >
> > vsock taps copy every packet the virtio, vhost and loopback transports
> > send or receive to the vsockmon devices of every namespace that can rea=
ch
> > it, which by default is every namespace. Creating a vsockmon only needs
> > CAP_NET_ADMIN in the caller's network namespace, which RTM_NEWLINK chec=
ks
> > against the namespace's owning user namespace. Any user gets that by
> > creating a user namespace, so an unprivileged user can capture vsock
> > traffic, payload included: host agents talking to guests over vhost-vso=
ck,
> > a guest's channel to its host, and other users' loopback streams.
> >
> > This predates vsock namespace support. Taps were global before it, and
> > creating the device never required more than namespace-local
> > CAP_NET_ADMIN, so the check that "CAP_NET_ADMIN is needed to sniff"
> > appeared to give has not held since vsockmon was added.
> >
> > Commit 2388bb763e32 ("vsock: only deliver taps to namespaces that can
> > reach the device") filters taps by vsock namespace mode, which protects
> > local-mode namespaces. A new namespace is in global mode unless an
> > administrator opts in to local mode, and global namespaces reach each
> > other, so the default configuration stays open after that commit.
> >
> > Require CAP_NET_ADMIN in the initial user namespace to create a vsockmo=
n,
> > and mark the device netns-immutable so a tap created by a privileged us=
er
> > cannot be moved into a less privileged namespace afterwards.
> >
> > The only behaviour change is for a vsockmon created from a non-initial
> > user namespace, which now fails with an extack message. Root in the
> > initial user namespace, including privileged containers that share it,
> > is unaffected.
>=20
> [Severity: Low]
> Is this statement accurate when dev->netns_immutable is set to true?
>=20
> In __dev_change_net_namespace(), dev->netns_immutable unconditionally
> rejects netns moves with -EINVAL, regardless of caller capabilities.
> Moving a vsockmon device between network namespaces owned by
> init_user_ns previously succeeded for root and will now fail.
>=20
> >
> > This issue was found and the fix written with AI assistance.
> >
> > Fixes: 0b2e66448ba2 ("VSOCK: Add vsockmon device")
>=20
> [Severity: High]
> This commit is missing a mandatory Signed-off-by trailer certifying the
> Developer's Certificate of Origin.
>=20
> > diff --git a/drivers/net/vsockmon.c b/drivers/net/vsockmon.c
> > index 53fb76d574c6e..d7d3754ac3e7a 100644
> > --- a/drivers/net/vsockmon.c
> > +++ b/drivers/net/vsockmon.c
> > @@ -95,12 +95,37 @@ static void vsockmon_setup(struct net_device *dev)
>=20
> [ ... ]
>=20
> > +static int vsockmon_newlink(struct net_device *dev,
> > +=09=09=09    struct rtnl_newlink_params *params,
> > +=09=09=09    struct netlink_ext_ack *extack)
> > +{
> > +=09/* vsock taps receive packets from every network namespace that can
> > +=09 * reach the sender, and on kernels or configurations without vsock
> > +=09 * namespace isolation that is all of them. Namespace-local
> > +=09 * CAP_NET_ADMIN, which any user gets from a user namespace, must
> > +=09 * not be enough to watch other namespaces' traffic.
> > +=09 */
> > +=09if (!capable(CAP_NET_ADMIN)) {
> > +=09=09NL_SET_ERR_MSG(extack,
> > +=09=09=09       "vsockmon requires CAP_NET_ADMIN in the initial user n=
amespace");
> > +=09=09return -EPERM;
> > +=09}
> > +
> > +=09return register_netdevice(dev);
> >  }
>=20
> [Severity: Medium]
> Can bare capable(CAP_NET_ADMIN) here be bypassed via a confused-deputy
> write() on a NETLINK_ROUTE socket?
>=20
> rtnetlink_rcv_msg() and rtnl_link_get_net_capable() only validate the
> socket opener against the target netns's owning user namespace.  An
> unprivileged user can open a NETLINK_ROUTE socket in a new user and net
> namespace and pass that fd to a privileged binary in init_user_ns.
>=20
> When the deputy calls write() with a crafted RTM_NEWLINK message,
> NETLINK_SKB_DST stays unset.  netlink_capable() would reject it via
> file_ns_capable() on the opener, whereas capable() checks only current
> and registers a vsockmon in the attacker's netns to sniff global traffic.
>=20
> Enforcing netlink_capable(skb, CAP_NET_ADMIN) instead, for example via a
> flag on struct rtnl_link_ops in rtnl_newlink() or by exposing skb in
> struct rtnl_newlink_params, would prevent this bypass.
>=20
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-vsockmon=
-init-cap-v1-1-42571eebe844@jamessawyer.co.uk?part=3D1
> 
