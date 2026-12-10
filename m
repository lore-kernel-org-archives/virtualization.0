Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796897961;
	b=4ebXrZ696aOrBD2rtX/Fipq22Jj9m90InByO6kUZg6/wfvTZNisPDS6bOsU6GdjinT4W
	 HYYeC6V18P0ncBcs1u2roozvdX/OzL75T9dNswQ7lCRhiDS8+05HXuwOArOENp4v+/1y6
	 C/Vvi1Hf9ZFiw4Bb/uIQ5ZU6V/MiL1hRVzBAiIKQqxY92x/0m0ANVsRxNFP6AKnFxXBHG
	 qoIqr0AAXAqfQU3pEJzdyK51UxJj86BbB9Z7gkK2/ZhTIA7ALdKZoFZQhtizt3cV7u2TY
	 MBjT/tibylVsSofJzAeRO9Dz/E5yeg/gg6rDq56bofAAxNJtOqTyOys48DcO8OU6v/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796897961;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=uylV1d2kxG54fzrKarvrQ4DabFf1kk6kzKKlzkSNeE8=;
	b=xdepwIM6A6hYqulz17ti9BVTJPP7WqMzYLumLAYXo8jcF5E14Or7aoDtRKy1xj3XuNI1
	 aSTb57g8vsvavGlSZ3LVo/jUXjJldrtcSt1PNmJVsQppcYC6779o4FdHWOvPNQKI3re3h
	 976qA+b5+wMHNIoKlm25rYlP0SPa3x8IozBdJpWmEYOXuA6qVaRzVodKRNyiL2+sI5807
	 ei1ioidHDdku8QLtxCCDeWz0GpgW9Hj1Iu0ypqDMo8YK6zLKxsKTNryA+bTkkPbhGFShF
	 OxHvwZgVsFKEDX/lgeTadPK18u37eS1Nlzc3xab1weFGXUIx9oYTpg/IkQm0djvCeyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="gM2p/Yzo";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA55F606A33F
	for <virtualization@lists.linux.dev>; Thu, 10 Dec 2026 10:19:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gM2p/Yzo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6AD571F00A04;
	Thu, 10 Dec 2026 10:19:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796897961;
	bh=uylV1d2kxG54fzrKarvrQ4DabFf1kk6kzKKlzkSNeE8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gM2p/YzoqBzRX4OMzFU8pBBLZTezKbu8SVi9CjtiTJZnEW744VX30ci2u1k9F7rE2
	 ACB438hByE8OMuCQlRmrStC321cqAOYzoNrhesyCJE2Ft6V1JJd+ylwuPflP0062Pg
	 gSuDbSmtqrrJ7vv76U6Itnoz1wZRcl5/YUc/9kqV403boyz/2j40w3fW6Urh5uyXUu
	 w6JxsQSbxayxxxoYqbu43Q8FNlF5aMS6Beb9Za9Mc0wDRQkXAfr0ICUo7zxTFm+BJX
	 3ZVtcmS67RrGXqbSp+UjfUY2lLZUoxqOrTkcrApx89HbFRe4rIeMcIepbAfzGjhuOE
	 BPGiH7L9R8myw==
Message-ID: <sashiko-outbox-260775@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC net v13 01/10] net: account for ingress-resolved
 virtio net hdr state
Reply-To: sashiko-reviews@lists.linux.dev
To: "Showta Ishizaki" <zakinko@snowrabbit.org>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261209.rfcv13.71530.1.zakinko@snowrabbit.org>
References: <20261209.rfcv13.71530.0.zakinko@snowrabbit.org>
 <20261209.rfcv13.71530.1.zakinko@snowrabbit.org>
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
Date: Thu, 10 Dec 2026 10:19:21 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] tun: unmarked concurrent read and 32-bit wrap of rx_csum_sw
- [Low] um: vector: undisclosed skb double-free fix in
  vector_legacy_rx()
--

commit a89f5c8687fd4da4db41c43982bbbd1a900b4348
Author: Michael S. Tsirkin <mst@redhat.com>

net: account for ingress-resolved virtio net hdr state

This commit updates virtio_net_hdr_to_skb() and virtio_net_hdr_tnl_to_skb()
callers to treat only negative return values as errors, checks the return
value in the UML vector raw transport, and counts positive return values in
tun as a per-device rx_csum_sw ethtool statistic.

> diff --git a/arch/um/drivers/vector_kern.c b/arch/um/drivers/vector_kern.c
> index 021f14780b45d..232e0006a1f78 100644
> --- a/arch/um/drivers/vector_kern.c
> +++ b/arch/um/drivers/vector_kern.c
> @@ -879,7 +879,6 @@ static int vector_legacy_rx(struct vector_private *vp)
>  				header_check =3D vp->verify_header(
>  					vp->header_rxbuffer, skb, vp);
>  				if (header_check < 0) {
> -					dev_kfree_skb_irq(skb);
>  					vp->dev->stats.rx_dropped++;
>  					dev_kfree_skb_irq(skb);
>  					return 0;

[Severity: Low]
Should this double free fix in vector_legacy_rx() be split into a
standalone patch with a Fixes: tag for 49da7e64f33e ("High Performance UML
Vector Network Driver"), or at least documented in the commit message?

The duplicate dev_kfree_skb_irq() on the header_check < 0 path is a
pre-existing bug that was already reachable on GRE and L2TPv3 transports.
Silently bundling it with the new tun ethtool -S counter prevents it from
being backported independently to stable kernels.

[ ... ]

> diff --git a/drivers/net/tun.c b/drivers/net/tun.c
> index ae05b1e58abaa..529022aa6e874 100644
> --- a/drivers/net/tun.c
> +++ b/drivers/net/tun.c
> @@ -211,6 +211,8 @@ struct tun_struct {
>  	u32 flow_count;
>  	u32 rx_batched;
>  	atomic_long_t rx_frame_errors;
> +	/* Per CPU: bumped on the receive path of every queue. */
> +	unsigned long __percpu *rx_csum_sw;
>  	struct bpf_prog __rcu *xdp_prog;
>  	struct tun_prog __rcu *steering_prog;
>  	struct tun_prog __rcu *filter_prog;

[ ... ]

> +static void tun_get_ethtool_stats(struct net_device *dev,
> +				  struct ethtool_stats *stats, u64 *data)
> +{
> +	struct tun_struct *tun =3D netdev_priv(dev);
> +	u64 sum =3D 0;
> +	int cpu;
> +
> +	for_each_possible_cpu(cpu)
> +		sum +=3D *per_cpu_ptr(tun->rx_csum_sw, cpu);
> +	data[0] =3D sum;
> +}

[Severity: Medium]
Does reading *per_cpu_ptr(tun->rx_csum_sw, cpu) without READ_ONCE() or
u64_stats_sync create a data race with concurrent receive-path updates?

tun_get_user() and tun_xdp_one() increment *tun->rx_csum_sw via
this_cpu_inc() without holding any lock shared with
tun_get_ethtool_stats().  A plain dereference of remote per-CPU slots
triggers KCSAN and allows load tearing when ethtool -S runs concurrently
with packet reception.

In addition, because rx_csum_sw is an unsigned long, each per-CPU slot
wraps at 2^32 on 32-bit architectures, causing the exported 64-bit counter
to jump backwards by 2^32.  Using u64_stats_t with u64_stats_sync would
avoid both the data race and the 32-bit wrap.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209.rfcv13.715=
30.0.zakinko@snowrabbit.org?part=3D1
