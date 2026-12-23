Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797992058;
	b=BLK1bNBXzYXjiagOWYiqXJbNmNlFRVUk8vC2B8mHeRNxQ09s1NY5STsi7peO2Q3ZGKYB
	 6YJ35QDZoGp2vkc9f1Y0uY7KbLHTmIIIkjmnINLrFdMiOTE73jO7L4DSZriMZx8DltAtN
	 fpmR2V+yunBj/8lSQpIEGsV/JxHv+RA6hpDHc7/kCaMsvuPOs83UwiIS1HXMwggOPTfLY
	 9rNgVvEYOpRnQU+eM0j4GCK17HiuKspUs6SwXYVYccz9giARQtPWML9vEUl12cOU8I1of
	 hSvJ1fbT/fpDA6lUvFGCURL/zB5m1uqZqxBMw0Ym7npIb+9ICLQzhl9JCE/+JMtGaGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797992058;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=0qDo8Z9dQrfTfehBH4No7HUWIta5sHZGEBl0WLC3op0=;
	b=iydJ2cw3vAOAY1dQY2akz5woDrpzqU9TGaMniu2Insbv2XvvMobgs+h27wlrWgL5/ife
	 HCKQyqK3SMdMsBRJT03roUNdzAwwSwPmhFY3uBBetEyrdrNthCz5d9EwWlpu41wS2bodt
	 hLXi3lzreb6eQwcDMvel5hV0ms/IH2Xew7r+9B+PA9hlpAFris/8aFOtzVO5uGDA93wut
	 28tPh8dR9E9yskXUDGBJMfVRfipY8NBLA6WKCWWl8CQg1Zg///0L9cQDMrG/v328sHPyb
	 Tg5eWvlYinG94uWc2UGNFM/vOzncOUfud/cGeu0IeW91jKujX1jU7e9rfAdsynE/+Qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YImeMHOa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E5F9606A31A
	for <virtualization@lists.linux.dev>; Wed, 23 Dec 2026 02:14:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YImeMHOa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 23DA91F000D9;
	Wed, 23 Dec 2026 02:14:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797992058;
	bh=0qDo8Z9dQrfTfehBH4No7HUWIta5sHZGEBl0WLC3op0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YImeMHOa0GRQRI6TJy6gAUKgEgxJvsKfxTY5TdpauZ5ye7hEeD6muqyi3z1RyKvwX
	 r92KuICsW7rA+AsF/iTslK/16q6ascHuTxpmjPrnLMcFkcnwP2csRKNE6LkZaOI0es
	 KZj7IorzyGQzndt/W1tvGl0pf1nLKgA8bE2tcboq0QZ000RgPJ1vMZ65wT/zH387L/
	 Wy4UlmBxL1pU7aWjMmcGSUpvc6BB6E6z++drSqsPH3jd6k5wAE6zqe6V7r/Jd2B571
	 kkPjk1tlWZ6kfNOFLZhEmfgTPecIhnZIecPoslT9m2HU2inenYWhBct4cQsYPSZ6mf
	 bxaG/y8ayqUQA==
Message-ID: <sashiko-outbox-285257@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC] vdpa/mlx5: do not use a fixed Toeplitz key for the
 RX TIR
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Sawyer" <james@jamessawyer.co.uk>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261223-b4-vdpa-rss-key-v1-1-e4d3bc1a36ed@jamessawyer.co.uk>
References: <20261223-b4-vdpa-rss-key-v1-1-e4d3bc1a36ed@jamessawyer.co.uk>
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
Date: Wed, 23 Dec 2026 02:14:17 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] vdpa/mlx5: create_tir() shares host netdev_rss_key with guest
  VMs
- [Medium] vdpa/mlx5: create_tir() RSS key fixup cancels under
  rx_hash_symmetric
--

commit aea169e8ca145a844966728280ad63df68af5cd2
Author: James Sawyer <james@jamessawyer.co.uk>

vdpa/mlx5: do not use a fixed Toeplitz key for the RX TIR

This patch replaces the hardcoded Toeplitz RSS key in create_tir() with
netdev_rss_key_fill().

> diff --git a/drivers/vdpa/mlx5/net/mlx5_vnet.c b/drivers/vdpa/mlx5/net/ml=
x5_vnet.c
> index a175f734517d4..301efa8696a3e 100644
> --- a/drivers/vdpa/mlx5/net/mlx5_vnet.c
> +++ b/drivers/vdpa/mlx5/net/mlx5_vnet.c

[ ... ]

> @@ -1844,7 +1840,7 @@ static int create_tir(struct mlx5_vdpa_net *ndev)
>  	MLX5_SET(tirc, tirc, rx_hash_symmetric, 1);
>  	MLX5_SET(tirc, tirc, rx_hash_fn, MLX5_RX_HASH_FN_TOEPLITZ);
>  	rss_key =3D MLX5_ADDR_OF(tirc, tirc, rx_hash_toeplitz_key);
> -	memcpy(rss_key, rx_hash_toeplitz_key, sizeof(rx_hash_toeplitz_key));
> +	netdev_rss_key_fill(rss_key, MLX5_FLD_SZ_BYTES(tirc, rx_hash_toeplitz_k=
ey));

[Severity: Medium]
Does calling netdev_rss_key_fill() here expose the host-wide netdev_rss_key
to untrusted guest VMs?

create_rqt() maps the low Toeplitz hash bits directly to the guest's RX
virtqueue indices.  Because Toeplitz is linear over GF(2) even with
rx_hash_symmetric enabled, a multiqueue guest observing a few dozen flows
can solve for the host key bits covering the 4-tuple.

Unlike /proc/sys/net/core/netdev_rss_key on the host, isolated guests do not
otherwise have access to the host key.  Recovering it lets a guest pin flows
to a single RX queue on host physical NICs and co-tenant vDPA VMs.

Generating a per-device key with get_random_bytes() and storing it in
struct mlx5_vdpa_net across teardown/setup cycles would keep the key
isolated per VM.

[Severity: Medium]
Does the netdev_rss_key_fill() queue-spreading fixup cancel out when
rx_hash_symmetric is set to 1?

In mlx5 hardware, rx_hash_symmetric implements RXH_XFRM_SYM_OR_XOR, hashing
both (sport | dport) and (sport ^ dport) at 16-bit-aligned offsets.
netdev_rss_key_fixup_field() forces the same constant 1 at every 16-bit
aligned offset assuming each field enters the hash only once.

For any even destination port (such as 80 or 8080), toggling bit 0 of the
source port flips bit 0 of both transformed fields, so the forced 1 bits
cancel (1 ^ 1 =3D 0).  With 2 RX virtqueues, every consecutive source-port
pair (2k, 2k + 1) then hashes to the same queue on every boot.

Spreading also regresses for 8 (75% singular) and 16 (62.5% singular) queues
compared to both the old fixed key and a plain get_random_bytes() key.  This
also contradicts the commit message claim that netdev_rss_key_fill() spreads
consecutive ports over every power-of-two queue count.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223-b4-vdpa-rs=
s-key-v1-1-e4d3bc1a36ed@jamessawyer.co.uk?part=3D1
