Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796897963;
	b=gaqskLZaKrPfHr3jMB6NFnmGuw2Sg0aVzjL3fgFdPO9t4sFz9r1M4gEieSCwxmYpvn2K
	 xna3UWXEAJOSWANzw3K4p5rJdrrOhhMvk+s3gN3FvitY+kL/w+HiqZ0KsvCfBW3gAsWce
	 f8lHV+1IfmEpWCim1Mdq90+IF2LUSsaMn4R0L4HXRCq2WV6PM3NsCng+e0QHoZpCmZg6a
	 5yWg81xtiEXr03TuT7raI+UAFahOC136GDn/WgyABjn5Xm/u7b6DlP3S0LfAbGVebWC3z
	 DXxKrgvqcWxw4D30PbOZ0uSRGNu63dXTXCqEY9GxYT7M3I6uunbm5gX3K3WuPQWeNjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796897963;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=VGpvCaOPaVHJ9Aud5GnMt0NzZU5w8Ygqe3wXTkyuwZY=;
	b=mDskDrwZyr+dN84EqlIEh/yxCzG9HkqMUacv//Kqix70NYY+YfhiWDDwagQnoskUYfoe
	 Y6RlAH0fPBhWIDQQj6iSNXCSUqiodQVUK5VmpEpLimIwX8jTV8++Vf8hVho5NH9aICrBL
	 gTCA05jMj113/P5s4poNbXSBBlOL8wmWjhs2gZaEEqQyugfpyR0T3q0unqG/CeflOO9gK
	 7G3pwRdu5hm+xeFsF+4l2oAoKijLmL2nQH5Ij8QykgQNs/avYDXsDKRUitYJyZEkWjQ7m
	 poKKcs7xHzhPXyn0S/GstJpFT5YdWiWf93iSjrMbqrapIwm23Dt6hzODbaIIplYjLlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aaVTP6cV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2CB5606A33F
	for <virtualization@lists.linux.dev>; Thu, 10 Dec 2026 10:19:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aaVTP6cV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4D4EE1F0092B;
	Thu, 10 Dec 2026 10:19:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796897963;
	bh=VGpvCaOPaVHJ9Aud5GnMt0NzZU5w8Ygqe3wXTkyuwZY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aaVTP6cVYpuevENAQfekrUQ8M6cmBpJecc0q9qcfy5MCd6Yt/YTMbW77J2G390kbh
	 1BCpm4p3VBbsplC2c+fDWAm3MMPhDHEoI8UxCCV0cM8zacvZj9Hi+9ubOV+118nvue
	 ngTY15nSxOZ4fCwCcaPkll8Mig8lEpGYrEo9TbG8oxhlJCG5q1QjtwBIFKD3we/aP4
	 fHDCP+g+eiqP66ROaziN0BgPbx32O2+ILdraVB1vy+UecY6D+Nv9tfmWwlXESg/+mm
	 3zkdUxN2I7oiUGE+Sk4aTGbKyeQX2O6BYRnd6ivNnhEYr092z3vmNzdfFyblWeKTHu
	 XSnS4x+tY8AUA==
Message-ID: <sashiko-outbox-260782@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC net v13 08/10] virtio_net: validate checksum
 metadata behind NSH headers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Showta Ishizaki" <zakinko@snowrabbit.org>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261209.rfcv13.71530.8.zakinko@snowrabbit.org>
References: <20261209.rfcv13.71530.0.zakinko@snowrabbit.org>
 <20261209.rfcv13.71530.8.zakinko@snowrabbit.org>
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
Date: Thu, 10 Dec 2026 10:19:22 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] virtio_net: virtio_net_nsh_l3_start() unreachable when
  has_eth is false
--

commit 41fbc68f971bd91d7e2071f918aec2e7ed3e537a
Author: Showta Ishizaki <zakinko@snowrabbit.org>

virtio_net: validate checksum metadata behind NSH headers

This commit adds virtio_net_nsh_l3_start() and calls it from
virtio_net_csum_partial_ok() to skip NSH headers before validating partial
checksum and GSO metadata on the following IP header.

> diff --git a/include/linux/virtio_net.h b/include/linux/virtio_net.h
> index f002c556004c5..972f5f773f8bb 100644
> --- a/include/linux/virtio_net.h
> +++ b/include/linux/virtio_net.h

[ ... ]

> @@ -284,6 +317,14 @@ virtio_net_csum_partial_ok(struct sk_buff *skb, bool=
 has_eth,
>  	if (!virtio_net_l3_start(skb, has_eth, &nhoff, &proto))
>  		return false;
> =20
> +	/* Here only: virtio_net_l3_start() is shared with the UDP tunnel
> +	 * GSO checks, and a tunnel GSO packet behind NSH is not one the
> +	 * stack segments.
> +	 */
> +	if (proto =3D=3D htons(ETH_P_NSH) &&
> +	    !virtio_net_nsh_l3_start(skb, &nhoff, &proto))
> +		return false;
> +
>  	return virtio_net_csum_partial_ok_at_offset(skb, hdr_gso_type, nhoff,
>  						   proto);
>  }

[Severity: Medium]
Can virtio_net_nsh_l3_start() ever be reached when has_eth is false?

When has_eth is false, virtio_net_l3_start() only accepts IPv4 or IPv6
headers based on iph->version and returns false for anything else.  On an
IFF_TUN device without IFF_NO_PI, tun_get_user() sets skb->protocol from
pi.proto (which can be htons(ETH_P_NSH)) and passes has_eth as false.

Because virtio_net_l3_start() rejects the frame first, valid headerless
NSH GSO packets that nsh_gso_segment() supports are dropped with -EINVAL,
and non-GSO packets fall back to software checksum completion.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209.rfcv13.715=
30.0.zakinko@snowrabbit.org?part=3D8
