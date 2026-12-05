Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796443312;
	b=t/ms03fim4d4KPy1KYvTf8eoMqZF+278K0aklALWkiCe1ORzCeGqmlQg0xWQaFRRv9gK
	 e01ORaBHknsSqkkKi8FIRSm48UbXZ864DODo5jwhp6rFrfb2oBInEhJ1hUhg1OMPGNHBi
	 pyZHK7tZN3x1s0YfEYNFY9r28Qu9oQ5CTsD5ZZuhq5jMFBHn6vcf0SIpZ9OUpW2QarLgV
	 7JPRvxQwF1O69QulKQa84b0mXRVvtZorbMAGZOWFWudBdiWBn38+l75LoexP2a6eU8HsL
	 h0+/hr2/2pbZTxmbqlZM8CqE95/JECkaA13TRAxLXXLog1a6VHd71cfXFxLwFf9lIng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796443312;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=FK/bUf37QoMZ1f4CHF0KpNzgl/XDHABv6MzfaRd9WXs=;
	b=yZzGVuqBo4ppOhDxm4hgudy57fqtz7DupiO328ApLj3H5l/7ivJWt/WeDyDs2jNFKpQ8
	 bPlGTZlKzVSmTailjFg7e0ReEXZ4HjPbrmM6/nAEkSZ0bdg7+jAdrORG8YaQ8hMFUWc1u
	 8UVBh1iJjkaEtedn6CGx8/XrQaIdbOlGBW8KgnI8i0dod0VxiaIndc+JWrsMsMh0X0XTz
	 Tgwv6TvNG8otF7foeVKTLA73zCAqcoG906UM2I3muAhTDXbfMAZWiCkHNKLTXhOYwOiCI
	 Ev+GmFssK2X926t/yK2T/YyCZr+7wLIAfBkoqq5f2OI7qEuUsBKZr7Iz0YGJF7BDCeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EAUB+nCE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71243606A32D
	for <virtualization@lists.linux.dev>; Sat,  5 Dec 2026 04:01:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EAUB+nCE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8A2521F0092B;
	Sat,  5 Dec 2026 04:01:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796443311;
	bh=FK/bUf37QoMZ1f4CHF0KpNzgl/XDHABv6MzfaRd9WXs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EAUB+nCEt2epRhPg4kYG+G8u1I1wyI09e8TfCBg6Iep889pMvSS2KzpbDxlrdaq/w
	 NxAdpDj9TsqhYHAUhjJowMxCFvsxCuLs3nDAjBt8pCgUOAyoFFN+fqXOcbGe+7u0y9
	 g0787EkR7gaW7Xgw+CyaECUg+FcY4nYk1XhAgtfvydC5W/bnrQ27lX0Xd6JXuNtvyS
	 sfati+1Nbb+IypWtgX+Pld4g9kwLwm7jygRgboIerC3+hNOWxa1bD4IzOE+ZbBKZtQ
	 6/de7EV0PZ2praGzG4RrDdDKA9fRKuqSWGRBAcewnidl/N7XfC+dXQvqzorift/ErO
	 xsZX2D3OLO46w==
Message-ID: <sashiko-outbox-251038@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC net v11 1/6] net: account for ingress-resolved
 virtio net hdr state
Reply-To: sashiko-reviews@lists.linux.dev
To: "Showta Ishizaki" <zakinko@snowrabbit.org>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261204.rfcv11.99731.1.zakinko@snowrabbit.org>
References: <20261204.rfcv11.99731.0.zakinko@snowrabbit.org>
 <20261204.rfcv11.99731.1.zakinko@snowrabbit.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sat, 05 Dec 2026 04:01:51 +0000
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] tun: device-wide atomic64_t rx_csum_sw causes false sharing
  in tun_struct
--

commit 565eda5d8ee04fb6c73d9fb10982bd2d4103c120
Author: Michael S. Tsirkin <mst@redhat.com>

net: account for ingress-resolved virtio net hdr state

This commit updates callers of virtio_net_hdr_to_skb() and
virtio_net_hdr_tnl_to_skb() to treat only negative return values as errors,
and adds a per-device rx_csum_sw counter in tun exposed via ethtool -S.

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
Can placing atomic64_t rx_csum_sw here cause false sharing on
struct tun_struct?

rx_csum_sw sits directly between rx_batched and the read-mostly RCU pointers
(xdp_prog, steering_prog, and filter_prog) with no cacheline separation, so
it shares a 64-byte cacheline with fields read on every RX and TX packet.

On a multi-queue device, accepted packets completing checksums in software
(such as non-TCP/UDP packets with VIRTIO_NET_HDR_F_NEEDS_CSUM) run
atomic64_inc(&tun->rx_csum_sw) in tun_get_user() and tun_xdp_one().  That
dirties the shared cacheline across other CPUs running fast-path RX/TX queu=
es.

Using a per-CPU counter summed in tun_get_ethtool_stats() would avoid both
the false sharing and cross-CPU atomic contention across queues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204.rfcv11.997=
31.0.zakinko@snowrabbit.org?part=3D1
