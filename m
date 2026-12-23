Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798056011;
	b=0Nnrait84tNCYDZgDuesdpnw3BMv8s7Fm18fNi8OGs4UVttl6pTqeFd8suKtjLynT8bQ
	 UP/zP67yiZJi0QrCuYaB2xumUQL2KeiuGb71aiadBrEvpCNDQlUPQQXN5Y0+ubyMeVW2U
	 W7gdb+PMc2QueMxoUQoQLEjFtwiQvrVNtB2MqH+AcQ0sJoRZCxQGadVez+DICLJ6+5Xu7
	 nGgLR9vU18HK01yOxdNHcx7OMcm11tuOMak6x3aICqyFX5x3JbKt1sqoBONtcx/bBISEi
	 PQnQa9ydM1L3RuQ2ZZ8p/+4H7uDHf9k6kbBq3VKWjLFQc1ZbiDDRCBJQReQTJEpMrNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798056011;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=EkcSuKDndfN3lwlMUFNYt3iIHgn4WJLGIRAvFjpGkxs=;
	b=hQD4JXPa1NDY5MjuV0kYEkspk6O2AUPlFCGkoR4cHLmbg/49cV7NfVm0oRc8c9PO3yUJ
	 IEoprunhDKm0qhe9f77/lzonVIy9fi0JIQJ69vUT1+NK6zqdlgfycNGmmZIRXvwW1qti4
	 J6xRGfTYJ9jfWhetJzj8avU05XNcLHathZI/nBJpsby4uRPHYT+OC1F2cgCRm6AHpxKV5
	 iPG/Qi8HbTICK3N4U5f6leomY8PswZMuWmggwRrVIV4E76ivkyT9mJUAc0xKlz1LGu6xf
	 dWSmLqioR7hl7iDQpIyTobUwGo+JEW+FIXte+7tEh7VIC2V9ARsv1D2XNVlr0aKdqcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AYYxhy5M;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 742A0606A31A;
	Wed, 23 Dec 2026 20:00:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AYYxhy5M
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DA1A41F000D9;
	Wed, 23 Dec 2026 20:00:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798056011;
	bh=EkcSuKDndfN3lwlMUFNYt3iIHgn4WJLGIRAvFjpGkxs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AYYxhy5MBkYRUP4TLeo9F9/FxZszvBMi5j/NYc8suald77iWCshkYu9edpfG53L1W
	 kVyU9g0lBFnBzZDgFOMBQOsf9ISBIevr7mO3LQ8G4q/kuOTs/MBxF5Srve9+Bcny7n
	 XQsHgMw8FGxsikfJZ1SqS0bzdKncvvAZ+2Biu1ddKwOUfsgR6CgPaap8O/mnxDDdef
	 ONxGxwARm+mr4N75ia3ItYPukMuV7eOOIS1iqIXaD/MKoQm14ycVOjUyptyPYo51LV
	 1eiUtN75tM62JNRF4PtpZSRvowTCY5/4G4ZqzOi7NbU0gRx6t1rxw2kpMHwnWR00wH
	 rIHSlSnMFaMjg==
Message-ID: <sashiko-outbox-286557@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC net-next v3] vsockmon: require CAP_NET_ADMIN in the
 initial user namespace
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Sawyer" <james@jamessawyer.co.uk>
Cc: virtualization@lists.linux.dev, kvm@vger.kernel.org, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261222-vsockmon-init-cap-v3-1-528f5f7a6bc2@jamessawyer.co.uk>
References: <20261222-vsockmon-init-cap-v3-1-528f5f7a6bc2@jamessawyer.co.uk>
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
Date: Wed, 23 Dec 2026 20:00:10 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] vsockmon: vsockmon_newlink() uses capable() instead of
  netlink_capable()
--

commit ff88e05e532e7b0587ea206729f02f3d0210b622
Author: James Sawyer <james@jamessawyer.co.uk>

vsockmon: require CAP_NET_ADMIN in the initial user namespace

This commit adds a vsockmon_newlink() callback that checks
capable(CAP_NET_ADMIN) before registering a new vsockmon device.

> diff --git a/drivers/net/vsockmon.c b/drivers/net/vsockmon.c
> index 53fb76d574c6e..2ef95c5775ef6 100644
> --- a/drivers/net/vsockmon.c
> +++ b/drivers/net/vsockmon.c
> @@ -97,10 +97,28 @@ static void vsockmon_setup(struct net_device *dev)
>  	dev->pcpu_stat_type =3D NETDEV_PCPU_STAT_LSTATS;
>  }
> =20
> +static int vsockmon_newlink(struct net_device *dev,
> +			    struct rtnl_newlink_params *params,
> +			    struct netlink_ext_ack *extack)
> +{
> +	/* vsock taps receive packets from every network namespace that can
> +	 * reach the sender, and on kernels or configurations without vsock
> +	 * namespace isolation that is all of them.
> +	 */
> +	if (!capable(CAP_NET_ADMIN)) {
> +		NL_SET_ERR_MSG(extack,
> +			       "vsockmon requires CAP_NET_ADMIN in the initial user namespace=
");
> +		return -EPERM;
> +	}

[Severity: Medium]
Should this check netlink_capable(skb, CAP_NET_ADMIN) instead of bare
capable(CAP_NET_ADMIN)?

capable() only inspects current_cred(), skipping the file_ns_capable()
check on the socket opener that netlink_capable() enforces when
NETLINK_SKB_DST is unset.

rtnetlink_rcv_msg() and rtnl_link_get_net_capable() only check the
socket opener against the target netns's user namespace, so a
NETLINK_ROUTE socket opened in an unprivileged user namespace passes
those checks.

If that fd is passed to a privileged init_user_ns process that writes an
RTM_NEWLINK request via write(), netlink_sendmsg() leaves
NETLINK_SKB_DST unset and vsockmon_newlink() succeeds on the deputy's
credentials.

The unprivileged caller then gets a vsockmon device in its global-mode
network namespace and can bring it up to sniff global-mode vsock
traffic.

Enforcing netlink_capable(skb, CAP_NET_ADMIN) via an rtnl_link_ops flag
checked in rtnl_newlink_create(), or exposing skb in
struct rtnl_newlink_params, would close this confused-deputy bypass.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-vsockmon-i=
nit-cap-v3-1-528f5f7a6bc2@jamessawyer.co.uk?part=3D1
