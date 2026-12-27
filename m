Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798401712;
	b=vfNV0LIaQQh5h4V287qo3dcx3+4MY0Wgf0nm1FJvXHdXtfmy247qn21k2i2+t3tR2daP
	 bnakRCLPztQzW9v7w+TbMnW8h22NlIF0sFZbOMZvpAfz+VuUBiehw5G6BLDXunOMO9mlw
	 E57wPgUy9KCyoaqnzEJkPfzvpLVXJle/j0g/ls6xtE0Wu2i59Yh+Yc3dmy4ijr8e3i1MD
	 JU1XroCzYWWaNdQ2U0cziT3r+QiDVF0nSYGyLZkAznLTs5vuK84zHs6gtfEGfn10GQ3by
	 onAu/Wmn4ws+3dLGhZoTIj7gQBYBWlKELnztaV1G0DmEK7CzkCZpuB7fIOBEUrwP1Lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798401712;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=lsSnEObbSKWIk9mzgnb9SGaLN37XjBtLG1SRBFsG4x4=;
	b=4CZ7DaqB5w/JBgbTmWbI7PX4hwwyGbkLX1x+zwEiUm5kX9Q2NG4tHRYY33JHDKli+KK6
	 DbPdt5kWDCXsj/wdrDqabP1cp0bsYivkeD8MKfVqkfCx6WHmyBEfu6Cw6X9msmODO+bQf
	 gBXx7zl7EIlUF9tWuuXugPZCVpBaIjC7JW15MO4L6kK04FRMGLLsKB2iZCdv4UhrotaRD
	 UyEW00rsmfsWfViafMCH/romaS1H8IDI/V8urdIEvKJeiRx+fJG56beOIgGfjFKBc3jp9
	 IA/Jqh8yUKiLDyj4XEKK55Q83GfI07J52Iy6MF4EUcmJqCsCFnqOAs9POicsGLFKg0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MG9UZLOC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DF04606A31A
	for <virtualization@lists.linux.dev>; Sun, 27 Dec 2026 20:01:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MG9UZLOC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6B3F71F000D9;
	Sun, 27 Dec 2026 20:01:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798401712;
	bh=lsSnEObbSKWIk9mzgnb9SGaLN37XjBtLG1SRBFsG4x4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MG9UZLOCWFx6VQLoHDxqSOnr1qokmjsW5qFXskKNLsXN2NT2uWp8NWSXrALGU9hxn
	 V1HvPeal76YWksAkmd/pHqCwNiaTgK8CufAan0bJRXuFo26s5yCsjTu7+br8O5Y9yy
	 CsNSoTuqz9843+0VO6X4Tg82W+lvPALMnWo25FzZOfDAcpQBmP58cl6ERcSNacy5G8
	 wFp63th5ohGZyUvA6G8hsXfb3wvrECJHfOPhC2jvozfqtSRdQHkkiMaUfUXPo8pfyg
	 f+7R7CHxG7Ks1WLjMqcpGAKth5k4n16nOg1+IgMWpKVI8kDwp2JRT5w7BTsAwWabKU
	 iTbJ5eH5m1TrQ==
Message-ID: <sashiko-outbox-289779@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net] selftests: virtio_net: require a random MAC after
 feature filtering
Reply-To: sashiko-reviews@lists.linux.dev
To: "Harshit Mogalapalli" <harshit.m.mogalapalli@oracle.com>, virtualization@lists.linux.dev
Cc: "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261226200121.1605345-1-harshit.m.mogalapalli@oracle.com>
References: <20261226200121.1605345-1-harshit.m.mogalapalli@oracle.com>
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
Date: Sun, 27 Dec 2026 20:01:48 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] selftests: virtio_net: f_mac_test() breaks with
  MACAddressPolicy=3Dpersistent
--

commit fd0e3c17a881431d1c173e8a50dfd81d17fe3a46
Author: Harshit Mogalapalli <harshit.m.mogalapalli@oracle.com>

selftests: virtio_net: require a random MAC after feature filtering

This commit updates f_mac_test() to require addr_assign_type to equal 1
(NET_ADDR_RANDOM) via grep -qx and check_err() after filtering out
VIRTIO_NET_F_MAC.

> diff --git a/tools/testing/selftests/drivers/net/virtio_net/basic_feature=
s.sh b/tools/testing/selftests/drivers/net/virtio_net/basic_features.sh
> index cf8cf816ed48c..ec0bbe90b0eff 100755
> --- a/tools/testing/selftests/drivers/net/virtio_net/basic_features.sh
> +++ b/tools/testing/selftests/drivers/net/virtio_net/basic_features.sh
> @@ -72,10 +72,10 @@ f_mac_test()
>  	virtio_filter_feature_add $h2 $VIRTIO_NET_F_MAC
>  	setup_prepare
> =20
> -	grep -q 0 /sys/class/net/$h1/addr_assign_type
> -	check_fail $? "Permanent address assign type for $h1 is set when F_MAC =
feature is filtered"
> -	grep -q 0 /sys/class/net/$h2/addr_assign_type
> -	check_fail $? "Permanent address assign type for $h2 is set when F_MAC =
feature is filtered"
> +	grep -qx 1 /sys/class/net/$h1/addr_assign_type
> +	check_err $? "Random address assign type for $h1 is not set when F_MAC =
feature is filtered"
> +	grep -qx 1 /sys/class/net/$h2/addr_assign_type
> +	check_err $? "Random address assign type for $h2 is not set when F_MAC =
feature is filtered"

[Severity: Medium]
Can requiring addr_assign_type to be 1 break f_mac_test() on hosts running
systemd-udevd with its default MACAddressPolicy=3Dpersistent?

When setup_prepare() rebinds the devices without VIRTIO_NET_F_MAC,
virtnet_probe() sets NET_ADDR_RANDOM (1).  While wait_for_dev() waits for
the interfaces, udev's net_setup_link programs a persistent MAC on them,
which causes netif_set_mac_address() to set addr_assign_type to 3.

This regresses basic_features.sh on standard systemd hosts where it
previously passed.  To reject unreadable attributes without failing under
MACAddressPolicy=3Dpersistent, this could accept both 1 and 3 (for example
with grep -Eqx '1|3').

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226200121.1605=
345-1-harshit.m.mogalapalli@oracle.com?part=3D1
