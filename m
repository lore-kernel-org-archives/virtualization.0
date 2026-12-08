Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796752270;
	b=gq2VGEeYJWTce8gcbn/Mt7OKqGElwwh0Pk23ZXVfJeHLcAy4CmhqD9IUmrV1aI2ERGRs
	 5NJQ/S+2cZ/DHN74dwNWDmrG1v84XyC1j110Hh/OYfFmFflS5DcbEplWgOBG1HA+mZ5gR
	 86Fl9CSZI1/c3SDI+Dg3CWSuyh28f9t+KnIQaSBOXr0M63OgFjtOJNYFN+rfr/1YurqDg
	 rE0ZkFXnvgNRK7NRMydoBxPdsG3vHjdG1jzzh6PucPAsfgcq78mRJyrbP0UstwoISnQit
	 WM7zRRT+xI7aVOksNfukVCUoShpgzP4DWih5GZMDVLcIH+mwZNKCkzW7FgzT9PBhbew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796752270;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=k10KfiJel+gw3pShPNsq/IH6Ko8EPgutdvnLcETfjZs=;
	b=WE9Ekv94Az8xkgjoZRLEJhT62raTZWQb/gDVD4Y04f5PLH9bEHKUp56hGJVIDIZ3Z55/
	 4Ktf69oOcdaG2uYRIL1OG6KCo1IDRKGGI4m3YxBBRBIdZKzFqv8Vrs8ZlFeWk3BDKUMyC
	 LTZvQl8m/wm0j/THbYMzsWuPFrDj6LRBpZC3ORRJvKhfUCFNjJaoKYnqC/epk/qd13TM4
	 8v/IBuh2Pcg/ZzFOdiHzTouzjqZbsK7aJ9KKbKj4ofSwdIFu9OfNp4c2kzp+KA8OAeVzN
	 on5Sw9Fc1mQiLtyogrsB3LfpHo1zpz7R3Gs/K3Xcmo8ekFOR/CzOI+0bWBaXFFKu7MA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pkhfo2Cb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 046AB606A333
	for <virtualization@lists.linux.dev>; Tue,  8 Dec 2026 17:51:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pkhfo2Cb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 59F6D1F00A10;
	Tue,  8 Dec 2026 17:51:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796752269;
	bh=k10KfiJel+gw3pShPNsq/IH6Ko8EPgutdvnLcETfjZs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Pkhfo2CbygWE9YeyJRaWaJeprCoComhQaibrblcA8epirWDKFyA/I0YKTBwfs0M6p
	 /KIaQFnjWTXwSowlysqBeoH5blEgjAiUd0+ONwLkBHrIy8LWoadplACw9yA3JQiy+u
	 RSWOAi+bNl+fwt9KPEno0fVVy8JH5uKYDdZh97jg5Q43ZUYYy+23kU8OMBeOgeafQX
	 HqIXTqJSIVIipdZqlbR0lGSDDOkKttBzVebK7xP+3/9t1NmgS7oc/Z4msrhAAOuakf
	 czPncGREkhisU8n7MaDDID62ltiht6c/sdqokn2WVTxllSdGtlcsNu4RqBmSm5d7cK
	 M4XJTRXSzWInA==
Message-ID: <sashiko-outbox-257193@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC net v12 1/7] net: account for ingress-resolved
 virtio net hdr state
Reply-To: sashiko-reviews@lists.linux.dev
To: "Showta Ishizaki" <zakinko@snowrabbit.org>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261207.rfcv12.87594.1.zakinko@snowrabbit.org>
References: <20261207.rfcv12.87594.0.zakinko@snowrabbit.org>
 <20261207.rfcv12.87594.1.zakinko@snowrabbit.org>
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
Date: Tue, 08 Dec 2026 17:51:08 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] um: vector: raw_verify_header() exposes double free in
  vector_legacy_rx()
- [Medium] tun: device-wide atomic64_t rx_csum_sw causes false sharing
  in tun_struct
--

commit fe67f9e041f41759598340dcd588e9b781dc0176
Author: Michael S. Tsirkin <mst@redhat.com>

net: account for ingress-resolved virtio net hdr state

This commit updates callers of virtio_net_hdr_to_skb() and
virtio_net_hdr_tnl_to_skb() to treat only negative return values as
errors, checks the return value in the UML vector raw transport, and
adds a per-device rx_csum_sw counter in tun exposed via ethtool -S.

> diff --git a/arch/um/drivers/vector_transports.c b/arch/um/drivers/vector=
_transports.c
> index 786f6badc52d9..6cab3485d82c7 100644
> --- a/arch/um/drivers/vector_transports.c
> +++ b/arch/um/drivers/vector_transports.c
> @@ -207,7 +207,9 @@ static int raw_verify_header(
>  		);
>  	}
>  	skb_set_network_header(skb, ETH_HLEN);
> -	virtio_net_hdr_to_skb(skb, vheader, virtio_legacy_is_little_endian());
> +	if (virtio_net_hdr_to_skb(skb, vheader,
> +			virtio_legacy_is_little_endian()) < 0)
> +		return -1;
>  	return 0;
>  }

[Severity: High]
Does returning -1 here expose a double free of skb in vector_legacy_rx()?

For the UML tap transport (which always uses vector_legacy_rx() with
raw_verify_header()), a malformed virtio_net_hdr now takes the
header_check < 0 error path in vector_legacy_rx():

arch/um/drivers/vector_kern.c:vector_legacy_rx() {
	...
	if (header_check < 0) {
		dev_kfree_skb_irq(skb);
		vp->dev->stats.rx_dropped++;
		dev_kfree_skb_irq(skb);
		return 0;
	}
	...
}

The first dev_kfree_skb_irq() drops skb->users to 0 and queues the skb,
so the second call triggers a refcount underflow and use-after-free.
Removing the duplicate dev_kfree_skb_irq() in vector_legacy_rx() would
avoid this.

[ ... ]

> diff --git a/drivers/net/tun.c b/drivers/net/tun.c
> index ae05b1e58abaa..19647fa977757 100644
> --- a/drivers/net/tun.c
> +++ b/drivers/net/tun.c
> @@ -211,6 +211,7 @@ struct tun_struct {
>  	u32 flow_count;
>  	u32 rx_batched;
>  	atomic_long_t rx_frame_errors;
> +	atomic64_t rx_csum_sw;
>  	struct bpf_prog __rcu *xdp_prog;
>  	struct tun_prog __rcu *steering_prog;
>  	struct tun_prog __rcu *filter_prog;

[Severity: Medium]
Will updating a device-wide atomic64_t rx_csum_sw here cause false
sharing on struct tun_struct for multi-queue devices?

rx_csum_sw sits next to hot read-mostly fields (rx_batched, xdp_prog,
steering_prog, and filter_prog) with no cacheline separation.  When
tun_get_user() or tun_xdp_one() increments rx_csum_sw on accepted
packets, it invalidates that cacheline for CPUs running normal RX and TX.

Multiple queues hitting software checksum resolution will also contend on
the single atomic counter.  Using a per-CPU counter summed in
tun_get_ethtool_stats() would avoid both.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207.rfcv12.875=
94.0.zakinko@snowrabbit.org?part=3D1
