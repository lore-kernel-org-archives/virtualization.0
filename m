Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.54.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797851690;
	b=GAFWFqIehwFzWYPEppSGmx7lY+9T3UCTXgsovE417I2j/JJOU/7yn6J5lRAQ+oIh7rQw
	 Sws7TN2TM08nc7JTMGmWwoq+gszgtK0aYH1I4bSA6k0RipJq0T3q26xQvshEe2iEUWGlR
	 CFCe2i3y9OBdtRkprSHbWe4hSdWGUafuSrgSXS5SYEPpx5K85fiBElSpiz8hVw+COqqTi
	 jf7vIJPt5Mb3EvIc5dhTk7xNzhcPzQTysArIAVOQtt6atWjp57mw8hYm+7m2ZTYiroRqB
	 egqa1TUJS549JqMi1rmrIu14SrGQu2i+ktQMk2LSmGyucj9gpek7j32Co75+pxHsSnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797851690;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=gzft3aUEGcbChbEMzSopBegLK3E3GuXx1dp/4P71HgM=;
	b=HapXXfQoqRIaXWd70SbgLJH+kjarWz7WJjHIDgxcSpEfokQlf7TVYj4z5fULQXtaKPPg
	 6Nd9a6qRw/na5rPsSxiRs5Xb+jk9GRCuprw2bwqd/zyzwJTLxgb/N6oJ+iNC814NYQW90
	 FKPnPg0fVqABVjoN3YGGrlA8Fn94GrRkjn9n0kAwnVGAAkYllSQ9g7VexXJLD2A9BtDmn
	 pu37j82H2mmEBIR96x+v9QwZUYZJWzjl/fdYTASFBKG45UovBS+mX6ycbQ/mhB+T225G/
	 GwolJBm2KJ0zwvzzYZl9nh4vy8+WPxX2KSwLJvHxiYetQS69CUm9Hi9L/nOQvtX8FpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=snowrabbit.org;
	spf=pass smtp.mailfrom=snowrabbit.org;
	dkim=pass header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=Yn2UOaqq;
	arc=none smtp.remote-ip=182.48.54.220
Received: from bambi.snowrabbit.org (bambi.snowrabbit.org [182.48.54.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B0BB7606A33F;
	Mon, 21 Dec 2026 11:14:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0BB7606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=Yn2UOaqq
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id EB78BC9358; Mon, 21 Dec 2026 20:14:48 +0900 (JST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=snowrabbit.org;
	s=bambi; t=1797851688;
	bh=gzft3aUEGcbChbEMzSopBegLK3E3GuXx1dp/4P71HgM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=Yn2UOaqqFu1DdNvlPE6jwa+fyIMQ/CANzdhbqW+WhM1NFkxDJo+cmlyFYqfE0bqt9
	 l66Ke0iZ2K5u4s3oSHID5ednsXNxu4WLallIQF6XzfNl8ksvJuRMWs0o1o1RO+Aswj
	 Htk300SWviT7lPSPrd+++fu5tO01GxA4DIazgYSYsf0+2kMsQsad76iiZdt5KR5xfU
	 NvVpwNEfvXtYesYwM2LdS2KkIMyJEwCe6eLPgESIfpt7gSbaUNWIqM/6HRQRybOtqf
	 Vhqr6yhcITEz6tBP+qKJAVVNNbpmMlejGGVBqJE3z9p0KTPEIqGDmkuQd1G9819FdJ
	 Zp7nkHhLdZqnA==
From: Showta Ishizaki <zakinko@snowrabbit.org>
To: sashiko-reviews@lists.linux.dev
Cc: virtualization@lists.linux.dev,
	"Michael S. Tsirkin" <mst@redhat.com>,
	Eugenio Pérez <eperezma@redhat.com>,
	Showta Ishizaki <zakinko@snowrabbit.org>
Subject: Re: [PATCH RFC net v13 08/10] virtio_net: validate checksum metadata behind NSH headers
Date: Mon, 21 Dec 2026 20:14:20 +0900
Message-ID: <20261221.rfcv13-reply-08.zakinko@snowrabbit.org>
In-Reply-To: <sashiko-outbox-260782@kernel.org>
References: <20261209.rfcv13.71530.0.zakinko@snowrabbit.org>
	<20261209.rfcv13.71530.8.zakinko@snowrabbit.org>
	<sashiko-outbox-260782@kernel.org>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit

On Thu, 10 Dec 2026 10:19:22 +0000, sashiko-bot@kernel.org wrote:
> [Severity: Medium]
> Can virtio_net_nsh_l3_start() ever be reached when has_eth is false?
>
> When has_eth is false, virtio_net_l3_start() only accepts IPv4 or IPv6
> headers based on iph->version and returns false for anything else. On an
> IFF_TUN device without IFF_NO_PI, tun_get_user() sets skb->protocol from
> pi.proto (which can be htons(ETH_P_NSH)) and passes has_eth as false.

Thanks, it cannot. I wrote NSH, IPv4 and TCP into a tun device without
IFF_NO_PI, with ETH_P_NSH in struct tun_pi. On net 6902a2bb708c the GSO
packet is accepted. With the series the write fails with EINVAL, with
patches 1 to 8 alone just as with all ten, so this patch does not reach
it. For a packet that is not GSO the checksum is completed and
rx_csum_sw goes up by one. Through a tap, with an Ethernet header in
front of NSH, v13 accepts the same GSO packet.

For v14 virtio_net_l3_start() takes the protocol from skb->protocol when
that is NSH and there is no Ethernet header; nothing in the frame tells
NSH, and the stack goes by the same field. With that the GSO packet is
accepted again, and the other one keeps its partial checksum.

Showta
