Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798467672;
	b=cB+BnDQU5hIR4T0dLVC+BA1jneyf8eFyZxme3iAS0LMHzlCCDF0zENCeai7KFH0TPJMz
	 NoroIesTbb9fXaNSnlDmTXFc1tGV2tCY4jEbGzA6X718+UhyYRyZ1H3EdwjEVziuvjS0w
	 qGEV94BxnTVzaLReBz1ib00GKmf6ISiLJ605lEveqhQB5TpYfplxMp6s5fpQcWoynT+N+
	 9EAww3RUmSphGyJkkUEbN/da5YRGoK/qcnvpsbXzx55+q4u4X/pveg5CKnXxs+mJS5sJg
	 BStV/JhKNW1NhLh8kKU3RxHG/eEnOpa9wl3vEo4rcVMJ77mFrIbm9HG5nRzkxpDn5Ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798467672;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=S4EfApA1tJLNZcnSuyX0lZ63vz+kvX6wB5WnCGZBS/c=;
	b=u1pMue1KT/j+XWGC+XjF70P1fowumCvfbYK99mgnVGFgFfGgKF2EpGt4H7hMynPNYoqN
	 gAEPwqBOOKQVygI6OUZGG6FP+SAO8oPzqXSD7QSjJBE8zhaSbMBq87a22FdoxT5o/XrWA
	 QHwR0fF8yPh5eCvYWEu7NqAK53i+Ll8ftiOdsHCLR7R0UD82niq2f8Fd6rWf/wzIRluHp
	 8S6POaJb1IbyvFtNgxnZDiJAaIk+X+nhwdmDlSEtpgkZKGK+LrqZtmAHqPf8dm2r6OE1s
	 LxPjcDz9kptRgaDrc29EpxaPk0vmlfd6AzncuiaUp1bIywdx89z/1HQaWb3+bw5AxGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iwgC8OJf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BD7F606A31F
	for <virtualization@lists.linux.dev>; Mon, 28 Dec 2026 14:21:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iwgC8OJf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BAB6B1F000D9;
	Mon, 28 Dec 2026 14:21:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798467671;
	bh=S4EfApA1tJLNZcnSuyX0lZ63vz+kvX6wB5WnCGZBS/c=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iwgC8OJfV+eUVzYDWMG0iI4QUYMNC+wkk2OwoZ06RR3/nmnEmMMG4Ma0o6+Ulf4CN
	 iJ67EALAJHlBIVzkHuEyE8LDzM+P6sWQ3IitiEYiqgKlobusVpH3JvdgCD/UuXNWuo
	 u2Fw4FFSeGWX7cOWJ7dDpBIJxOCVPQwpbw58aLaoO0tbtyj9dq8ENGDEiqPhoFKT5z
	 wpKZ9V8GjMzYkrmE7qtHzq6QUYY7A8MZ4QGv58y7uckzKD+/v9rEjOhRye4dFFmqBC
	 Os1tNQWJrNqs/E+hnMWhrCgzDvqEoCNAkucb0/r+g7FB+/YKXjy7D/MnWdO5/AH60j
	 Z8K6tZ1joj11w==
Message-ID: <sashiko-outbox-290523@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net] virtio_net: fix XDP frame_sz in small buffer mode
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?w5ZtZXIgTWV0ZSBLYXlh?= <omermetekaya0@gmail.com>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261228141159.295215-1-omermetekaya0@gmail.com>
References: <20261228141159.295215-1-omermetekaya0@gmail.com>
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
Date: Mon, 28 Dec 2026 14:21:11 +0000

> receive_small_xdp() passes the full buffer length as frame_sz, but
> data_hard_start is VIRTNET_RX_PAD + hdr_len bytes into that buffer. The
> frame is reported larger than it is, so bpf_xdp_adjust_tail() can grow
> the packet into the skb_shared_info area and build_skb() then panics in
> skb_over_panic().
>=20
> Subtract the offset from frame_sz.
>=20
> Found by Sashiko. Reproduced in QEMU with a program
> that grows the tail: the guest panics without this patch and passes
> traffic with it.
>=20
> Fixes: 9ce6146ec7b5 ("virtio_net: Add XDP frame size in two code paths")
> Signed-off-by: =C3=96mer Mete Kaya <omermetekaya0@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228141159.2952=
15-1-omermetekaya0@gmail.com?part=3D1
