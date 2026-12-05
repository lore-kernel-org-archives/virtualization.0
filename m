Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796443312;
	b=YopfUWYx8cagC2uWjdVh2QQQtdCFB2ckLODAPeoCADOzPtajhrl3D3yg+To49OB1NBdE
	 1+4WcmLEOmZRybt7n49UXzdPcsZzX+e92Ll/xZRc0ScfFzkV6XAsUWDcVVG1rtGGWIt+L
	 jl8ubs7P/LRgNqsAlrx2yoldwnP40xs1yoIiNAp4h1rDx0yj5nGO2uQG1TnBSqyRX/U8L
	 HFaI3nNJufD6ON9dvdx06I26669jcsionzbumoH8j19xE41U9Bm92eav23IlDNns24Teh
	 Vxm5DVcC+NAuny0kd/PB1YhkMagH90UTQ74r4LNDS+QhF9epFoxR2dvB09ZvHATC9gA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796443312;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=8VFgcRPG1ffqy5X+X+h04M3YCxvAbP74r6TPAE+SToA=;
	b=F1em7U5QpzESYfDbzu5nsIyPSakwFsDDQHgc7+1/aYIrxyysurW2+4L3dzT2NRLmhJu1
	 Bl8Cmz61HaMJu0l102wYRdF5QzqYQnmp7DHPYPZA43jsHIv1y+/N4wG+Yfc7iJiIEJklk
	 nZ+q1U/JzVtUI5V0Qx/1vKYXr7odzzLM8ZfzG2KLjNY3AEl/Z0Fb3DXIuZvSgSF/AgaNy
	 uHtiJ0+Ik1XP2OZjh6YQSAi23JMv/G1cbso4WcN7OyS6kPjtIydws7BHI+dhrCfXzYaza
	 W/YsZDrDLEiHNlv0OVh1SVzouOQDc/XmXLR8BIePQ1IhbG+QGbIsUD1/g0kmucoPr5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="AytPL/00";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90D38606A32F
	for <virtualization@lists.linux.dev>; Sat,  5 Dec 2026 04:01:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AytPL/00
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 393A21F00A07;
	Sat,  5 Dec 2026 04:01:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796443312;
	bh=8VFgcRPG1ffqy5X+X+h04M3YCxvAbP74r6TPAE+SToA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AytPL/00FrVhp2bEt2pMvsNH3ZV7sKTYwX0GupPJQjER3yuFT5+cXBcuOaCX9YHc+
	 a9YMjuJGEbETuxKGF12aiQudmDVbZi9kBAdzNqAgcJwyPdOKIaSEuyuvlM0I4Bnqkm
	 0RbdMaT9vfd545iLThCleZ+z1xCZRN5jv5z2VK4PpqJ7mnXhbMZZCdOfTqkjpI7s//
	 p8RHlr50oWF0Tk/Yw+xde3aMR26AlTq3HMqUQ34O0OUyKvppHx+EX5eFPoY5j8zBdZ
	 1ILgOI7v/8ES62pdpi7PbdVuEG1Rpct3l3OqETxaUFnzWyNS9Q2wIe8PTKnj7ip7ut
	 9x7Iz5/BI1RKg==
Message-ID: <sashiko-outbox-251039@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC net v11 2/6] um: vector: trim skbs before verifying
 the header
Reply-To: sashiko-reviews@lists.linux.dev
To: "Showta Ishizaki" <zakinko@snowrabbit.org>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261204.rfcv11.99731.2.zakinko@snowrabbit.org>
References: <20261204.rfcv11.99731.0.zakinko@snowrabbit.org>
 <20261204.rfcv11.99731.2.zakinko@snowrabbit.org>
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
- [High] um: vector: NULL skb dereference in vector_mmsg_rx() on
  allocation failure
--

commit e31f8cf054920da38ad1454a853c93da403fdef4
Author: Michael S. Tsirkin <mst@redhat.com>

um: vector: trim skbs before verifying the header

This commit moves pskb_trim() ahead of vp->verify_header() in
vector_legacy_rx() and vector_mmsg_rx() so that received skbs are trimmed
before header verification.

> diff --git a/arch/um/drivers/vector_kern.c b/arch/um/drivers/vector_kern.c
> index e902e78c5ff67..828bd61995b86 100644
> --- a/arch/um/drivers/vector_kern.c
> +++ b/arch/um/drivers/vector_kern.c

[ ... ]

> @@ -989,6 +989,8 @@ static int vector_mmsg_rx(struct vector_private *vp, =
int budget)
>  	for (i =3D 0; i < packet_count; i++) {
>  		skb =3D (*skbuff_vector);
>  		if (mmsg_vector->msg_len > vp->header_size) {
> +			pskb_trim(skb,
> +				mmsg_vector->msg_len - vp->rx_header_size);
>  			if (vp->header_size > 0) {
>  				header_check =3D vp->verify_header(
>  					mmsg_vector->msg_hdr.msg_iov->iov_base,

[Severity: High]
Can pskb_trim() dereference a NULL skb here when allocation fails?

When prep_skb() fails its GFP_ATOMIC allocation with vp->header_size > 0,
it stores NULL in *skbuff_vector while leaving iov[0] sized to
vp->rx_header_size.

For IPv4 GRE, build_gre_transport_data() adds sizeof(struct iphdr) to
vp->rx_header_size, so an incoming packet into that slot can satisfy
mmsg_vector->msg_len > vp->header_size while skb is NULL.

Before this patch, packets rejected by vp->verify_header() went straight
to NULL-safe dev_kfree_skb_irq(skb) and skipped pskb_trim().  Moving
pskb_trim() first causes a NULL pointer dereference in NAPI softirq even
for invalid or unauthenticated packets.

Checking skb !=3D NULL (and mmsg_vector->msg_len > vp->rx_header_size)
before calling pskb_trim() would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204.rfcv11.997=
31.0.zakinko@snowrabbit.org?part=3D2
