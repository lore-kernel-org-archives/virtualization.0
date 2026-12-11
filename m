Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796990559;
	b=u3b4SkBYdDCsGfmAPZulzBq2zH4YYK1xzjBWYFW+HzfGlpOOpofjpn5dU0RIrLuaNWFQ
	 IV0V9Jqu5DSCVPyV7bNr6I8Z1wVgChehfjL+sFN0Rk0/c6qiEUv771nfVb+9uMHUvaRj3
	 KBexZdOp/ooGSbYlKod+upCdukdXEZSreutX0ZWauA2rirGAyRv9j9FZboq8m7lmG0+D4
	 pBFehzyvn3DXGyTjlAi/josMN4D/G4okSvXL6eItbU58Q5R92sxCj42kAKcfP0f+kt+kA
	 zrGYK+A+qa+KWisi7nNrrcWrKH6RA43U2PeOfnZFLxgBVY1KxcMjdpCcmQG+V2qNY7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796990559;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=bt3+rmg0l0bcSau61D0T8j8FpnmleikQVcKGHYUMPTE=;
	b=RXw1pT2OMqZO4gdlrw5RMGqyLdoMu32DQ3Z7WNvodyn/KoHmvVYBH+y/jxFSErxxQ9qG
	 shSCHFvkhx2134D/+X2VRXY9jAh0Q4dCI1Z6jVtxCv3D9/D1+FJHOa1MZDifrdgFCm2VK
	 wjDxaqL8E5pSdAAled1rqdsBk/zJ0sq1twuEfSzLPcniDECWMafDbnkHZ28CcmNu1itaR
	 Kz5ihlJ1zeM3XABFPsMBNMqo/L3tnqj+efNI+pCIVXSp2CTNbUMGXBQHMe+uwgYO4VWV5
	 UYR4XXlferp0taXt6vkQyF/VPntVfpTw1KV46nRH/W7OWRLOhWoIIF3TUJ+lVypzH1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nCTR3ePV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F3EE606A31A;
	Fri, 11 Dec 2026 12:02:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nCTR3ePV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 057DB1F0092B;
	Fri, 11 Dec 2026 12:02:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796990559;
	bh=bt3+rmg0l0bcSau61D0T8j8FpnmleikQVcKGHYUMPTE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nCTR3ePVTe6RY6WB9ATCwGmrYEnCMm6exQPgvj8RI8mQV4Zp6YqiK7q7MXrNldwpu
	 9bjMXOHhiZtjf+9sLsYbPsMHcP467o2kAD+360zuQzPyhe/dEwhycu6aQqkcZSHsKK
	 Yhq0b8N0nSRxBwN7ZM/AIV+qbbple1J3J3GojGCkzCO/67tfNiTsfqHyS7Ec2Hs5V4
	 oqLwbndorsEhT/LfqL7HltlHbstzf1CmK5iwmlxXP3nNtyELa5rIc2Per9Bwm8xzoC
	 E3Zp1fUjzGlWR4MzB+wGplIvilzjqnzKhqT0GgY5F33kcq2IGdWDi5vS5bnLtPG6HP
	 HNdLBpxLCmS8w==
Message-ID: <sashiko-outbox-263329@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v2] vsockmon: require CAP_NET_ADMIN in the
 initial user namespace
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Sawyer" <james@jamessawyer.co.uk>
Cc: virtualization@lists.linux.dev, kvm@vger.kernel.org, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261210-vsockmon-init-cap-v2-1-82fcae488abe@jamessawyer.co.uk>
References: <20261210-vsockmon-init-cap-v2-1-82fcae488abe@jamessawyer.co.uk>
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
Date: Fri, 11 Dec 2026 12:02:38 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] vsockmon: vsockmon_newlink() uses capable() instead of
  netlink_capable()
- [Low] vsockmon: commit message contradicts netns_immutable impact on
  init_user_ns
--

commit 87d8b251dfa97893b896ea18a152de0f37ede0d6
Author: James Sawyer <james@jamessawyer.co.uk>

vsockmon: require CAP_NET_ADMIN in the initial user namespace

This commit requires CAP_NET_ADMIN in the initial user namespace to create a
vsockmon device and marks vsockmon devices netns-immutable.

> The only behaviour change is for a vsockmon created from a non-initial
> user namespace, which now fails with an extack message. Root in the
> initial user namespace, including privileged containers that share it,
> is unaffected.

[Severity: Low]
Is this accurate for root in the initial user namespace?

Setting dev->netns_immutable =3D true in vsockmon_setup() causes
__dev_change_net_namespace() to reject moving a vsockmon device between
network namespaces with -EINVAL even for root in init_user_ns.

At the same time, a privileged caller can still create a vsockmon directly
inside a less-privileged namespace via RTM_NEWLINK with IFLA_NET_NS_FD or
IFLA_NET_NS_PID, since rtnl_create_link() calls dev_net_set() directly.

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

[Severity: Medium]
Should this check netlink_capable(skb, CAP_NET_ADMIN) instead of
capable(CAP_NET_ADMIN)?

capable() only checks current_cred() and skips the socket-opener
file_ns_capable() check that netlink_capable() enforces when NETLINK_SKB_DST
is unset (for example on write()).

If an unprivileged user opens a NETLINK_ROUTE socket in a child user and
network namespace and passes it to a privileged process in init_user_ns that
writes a crafted RTM_NEWLINK message, rtnetlink_rcv_msg() and rtnl_newlink()
only check the opener against the child user namespace.

vsockmon_newlink() then passes capable(CAP_NET_ADMIN) in the deputy's
context, letting the unprivileged user bring up the device and sniff
global-mode vsock traffic.

Checking netlink_capable(skb, CAP_NET_ADMIN) via an rtnl_link_ops flag, or
exposing skb in struct rtnl_newlink_params, would close this bypass.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-vsockmon-i=
nit-cap-v2-1-82fcae488abe@jamessawyer.co.uk?part=3D1
