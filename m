Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796902652;
	b=vN8tMau0etHZvFfu5fE94PPqBes8dkJEI5hjlVhE8TnGcZRoNmoGNrWvn2SsxCagWCSV
	 ufaXn2giwno/M3b1xeHKxl8qQrw822+LEbnl5YwvGhP7AlmsnQptlBM8dUtSiSjw9BR8I
	 1sxxxuhIm03/CNaIbEZ2JbNlGtX6PkRe4sJME7AhcwRZFgZUo6hIhhnMMBxQ57yfe4IGw
	 ZAza5bROzvPdnYzg7dwiBow6Pc8YLhpFpr9n6BbNv/ybiHjwLB7mTwMPCCoHS9k3OrxbW
	 +OeLgCevZm/mGh+fCVIkK5D2XL2vCwQ1al3CUj1WDWo4w3dAy60iGrqgdGVdlboMnrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796902652;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=hCCx9coVzbMtGtLAI0+ifVi7VIZEkIHup5aGEEJPtpk=;
	b=0FYK9wySHpyGfmilLly4SKSaM6DBdYkOpMc30c0x7PaqBqmS+mAruAdPPs9YRmQUinzB
	 /Df3hb8+kpGaeyOal9ak7y86jm1QZjYmQfVpv2gnkvbW7ZjsJ9eONuf1310YjJQvG32fr
	 n3nbRJtkpDNtfgKcAyPNo1D4yhbiRTISKxN2mMEjXXUkFr8gW9m/cbVNIc7sRanI5lx/9
	 fzCyEnXT73l3lf4ebqWIHxA+vaCEEpAO2JgrZq3t6rdqPuzbb3xO+kgXkbHBB4rHCYOvx
	 tgOr9oL0jXpkUGN03eF+jUbuqeTNsTG2BqAPpe+NyfzF3nVkxV/sFYh2reojCjSPZ6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hkixYbKm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E1D6606A32D;
	Thu, 10 Dec 2026 11:37:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hkixYbKm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DFEB41F0092B;
	Thu, 10 Dec 2026 11:37:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796902652;
	bh=hCCx9coVzbMtGtLAI0+ifVi7VIZEkIHup5aGEEJPtpk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hkixYbKmskD7zzoAQQi122V3+0eXXAOt3bYDpEJnHeCx2ZpfYxgUOQ5HCPVvWmCwD
	 PVitKhGsh5u6li33ZMarmhGwTVkFtx0BenYzfjl8Vy4mgEEQBwvpUV/awkMmrqD9s/
	 9/d8AI9urMVjwBPuCSreKNoMwdAhGwHyFoA2IbF7Wpe4kQti22JZFORzBy/JmeDuiS
	 IXBT79shGqEFyYiyKVdwHxSeLyVQxSpm9q+EVebEA5qT6EngEfSuo2qmg2ySNpvKUA
	 XLcloPe8tdjYzWzRB10CAU1ipkY7r3cORY0ZSJBfXO7K3aMUYNA8CbntSIroBrIF7c
	 w+OxvbVFnfD0w==
Message-ID: <sashiko-outbox-260920@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next] vsockmon: require CAP_NET_ADMIN in the initial
 user namespace
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Sawyer" <james@jamessawyer.co.uk>
Cc: virtualization@lists.linux.dev, kvm@vger.kernel.org, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261209-vsockmon-init-cap-v1-1-42571eebe844@jamessawyer.co.uk>
References: <20261209-vsockmon-init-cap-v1-1-42571eebe844@jamessawyer.co.uk>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 11:37:31 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] vsockmon: missing mandatory Signed-off-by trailer in commit
  message
- [Medium] vsockmon: vsockmon_newlink() uses capable() instead of
  netlink_capable()
- [Low] vsockmon: commit message contradicts netns_immutable impact on
  init_user_ns
--

commit 0a2d58f2bd623148b3a821051ee1e69f1eeba8be
Author: James Sawyer <james@jamessawyer.co.uk>

> vsockmon: require CAP_NET_ADMIN in the initial user namespace
>
> vsock taps copy every packet the virtio, vhost and loopback transports
> send or receive to the vsockmon devices of every namespace that can reach
> it, which by default is every namespace. Creating a vsockmon only needs
> CAP_NET_ADMIN in the caller's network namespace, which RTM_NEWLINK checks
> against the namespace's owning user namespace. Any user gets that by
> creating a user namespace, so an unprivileged user can capture vsock
> traffic, payload included: host agents talking to guests over vhost-vsock,
> a guest's channel to its host, and other users' loopback streams.
>
> This predates vsock namespace support. Taps were global before it, and
> creating the device never required more than namespace-local
> CAP_NET_ADMIN, so the check that "CAP_NET_ADMIN is needed to sniff"
> appeared to give has not held since vsockmon was added.
>
> Commit 2388bb763e32 ("vsock: only deliver taps to namespaces that can
> reach the device") filters taps by vsock namespace mode, which protects
> local-mode namespaces. A new namespace is in global mode unless an
> administrator opts in to local mode, and global namespaces reach each
> other, so the default configuration stays open after that commit.
>
> Require CAP_NET_ADMIN in the initial user namespace to create a vsockmon,
> and mark the device netns-immutable so a tap created by a privileged user
> cannot be moved into a less privileged namespace afterwards.
>
> The only behaviour change is for a vsockmon created from a non-initial
> user namespace, which now fails with an extack message. Root in the
> initial user namespace, including privileged containers that share it,
> is unaffected.

[Severity: Low]
Is this statement accurate when dev->netns_immutable is set to true?

In __dev_change_net_namespace(), dev->netns_immutable unconditionally
rejects netns moves with -EINVAL, regardless of caller capabilities.
Moving a vsockmon device between network namespaces owned by
init_user_ns previously succeeded for root and will now fail.

>
> This issue was found and the fix written with AI assistance.
>
> Fixes: 0b2e66448ba2 ("VSOCK: Add vsockmon device")

[Severity: High]
This commit is missing a mandatory Signed-off-by trailer certifying the
Developer's Certificate of Origin.

> diff --git a/drivers/net/vsockmon.c b/drivers/net/vsockmon.c
> index 53fb76d574c6e..d7d3754ac3e7a 100644
> --- a/drivers/net/vsockmon.c
> +++ b/drivers/net/vsockmon.c
> @@ -95,12 +95,37 @@ static void vsockmon_setup(struct net_device *dev)

[ ... ]

> +static int vsockmon_newlink(struct net_device *dev,
> +			    struct rtnl_newlink_params *params,
> +			    struct netlink_ext_ack *extack)
> +{
> +	/* vsock taps receive packets from every network namespace that can
> +	 * reach the sender, and on kernels or configurations without vsock
> +	 * namespace isolation that is all of them. Namespace-local
> +	 * CAP_NET_ADMIN, which any user gets from a user namespace, must
> +	 * not be enough to watch other namespaces' traffic.
> +	 */
> +	if (!capable(CAP_NET_ADMIN)) {
> +		NL_SET_ERR_MSG(extack,
> +			       "vsockmon requires CAP_NET_ADMIN in the initial user namespace=
");
> +		return -EPERM;
> +	}
> +
> +	return register_netdevice(dev);
>  }

[Severity: Medium]
Can bare capable(CAP_NET_ADMIN) here be bypassed via a confused-deputy
write() on a NETLINK_ROUTE socket?

rtnetlink_rcv_msg() and rtnl_link_get_net_capable() only validate the
socket opener against the target netns's owning user namespace.  An
unprivileged user can open a NETLINK_ROUTE socket in a new user and net
namespace and pass that fd to a privileged binary in init_user_ns.

When the deputy calls write() with a crafted RTM_NEWLINK message,
NETLINK_SKB_DST stays unset.  netlink_capable() would reject it via
file_ns_capable() on the opener, whereas capable() checks only current
and registers a vsockmon in the attacker's netns to sniff global traffic.

Enforcing netlink_capable(skb, CAP_NET_ADMIN) instead, for example via a
flag on struct rtnl_link_ops in rtnl_newlink() or by exposing skb in
struct rtnl_newlink_params, would prevent this bypass.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-vsockmon-i=
nit-cap-v1-1-42571eebe844@jamessawyer.co.uk?part=3D1
