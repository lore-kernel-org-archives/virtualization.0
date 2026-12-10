Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796897965;
	b=Ojv5HMTJ1Oo8r4ZVHiVqK3D9cEMfSHx5LBpWkeqwWqPpdsZxYHaQnHymysTvLMaaD9wg
	 NmQXJHcLyTCNvqV7aAOPix1q65EoUu5ZcRPSqBnpVqH21mLDNKUmRzBFBqZRkGbpcIY+A
	 li8YVRZ04vJFlp8fIw7E9vvyNIerts0i60x6c+Ree7nYSsnE0YznS+Od+t/TwCjiwu4wX
	 lEyAVkmEtLN9NvPiEQ4CuzEaJNE0tZzMtSKf6OVnnzjnaYJHYrk61U00kVME2bsNUgIyh
	 3mW9N+Jn/7cv+6li+BWq7usbTdXWiGJpdwwExmvNHneVyPOz3upwcjlJSOxj4Mfz+wA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796897965;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=D9zNYLa/sshss340IkmXFYmGyKgjJ64JZFb0+56LSRU=;
	b=WhX1DBBDnr5Q06mMpMWesximoSTgyHfwf6C6ynd0D8e705gsWOkktQXP4s8/Fnkp93gx
	 SYYItZfjAxrcKTks5J5aN2L+rMCWvU+EEeFj3VqKTkW932mr/KksU4loKvES8jPef7A9u
	 ogKPwSaI2pJf/ne8Sx9c+R3KtUsux9AEiWtc0H3qotRHQLGfvpijJeGRmH68Y4tPB9jPq
	 WcKAVJmtHudpJPh/B7ulAnlXK8gc/If+ecKlcfYcdmQKypUmXFUjCF8tHiIArcZSayYOq
	 P2sz0GvQMYpU50evMqBi1WYa8l7oQjsgXcHIsY0flE3HYWkjmNQLIGbAQtcPFq3TEvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LYdRcDP4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8408E606A336
	for <virtualization@lists.linux.dev>; Thu, 10 Dec 2026 10:19:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LYdRcDP4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3306F1F0092B;
	Thu, 10 Dec 2026 10:19:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796897965;
	bh=D9zNYLa/sshss340IkmXFYmGyKgjJ64JZFb0+56LSRU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LYdRcDP47OmCyp9fxxPBFwyC0bduDn1sAiDF9py4Y3gBLKO3Gl65if1QoxPkgRZNu
	 bYAX3wxYNVyuzaOIAOo79nGWRzw4MnTQPq8nWv02y0/UGgZS5hmqZx7Z+P3pLGEmxR
	 0CCxIogz5LUj9IlNnJy1rA6VL4n/Y4pqH7NMl1xWrBXNU4VTE14+U3jgjmJNrjw5Hp
	 D9ItZScQJQdt0eendSY8wxb0ZRflxeanwJuyg93t+i/4wnUBymQZeTmAdYJ6f5v4NY
	 1Fp2IeIenD1PyxKorhgD6dDrYh6q/WfFbFdwb/mvrqaPXfvkW9VZoOLKhkzFrAirx1
	 LXzXUpOKUDmlQ==
Message-ID: <sashiko-outbox-260785@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC net v13 00/10] more virtio-net csum hardening
Reply-To: sashiko-reviews@lists.linux.dev
To: "Showta Ishizaki" <zakinko@snowrabbit.org>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261209.rfcv13.71530.0.zakinko@snowrabbit.org>
References: <20261209.rfcv13.71530.0.zakinko@snowrabbit.org>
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
Date: Thu, 10 Dec 2026 10:19:24 +0000

Sashiko has finished reviewing this 10-patch series:

- Patches 2, 3, 6, and 7: no issues found.
- Patch 1 ("net: account for ingress-resolved virtio net hdr state"): 2
  potential issues (1 Medium, 1 Low)
- Patch 4 ("net: resolve uncommon partial checksums at ingress"): 6
  potential issues (6 Medium)
- Patch 5 ("team: wait for senders when the device type changes"): 6
  potential issues (3 High, 3 Medium)
- Patch 8 ("virtio_net: validate checksum metadata behind NSH he..."): 1
  potential issue (1 Medium)
- Patch 9 ("virtio_net: check inner_nh_offset against VXLAN and..."): 3
  potential issues (2 High, 1 Medium)
- Patch 10 ("virtio_net: accept the inner checksum of plain encap..."):
  2 potential issues (2 Medium)

Detailed reviews have been sent as separate replies to patches 1, 4, 5,
and 8-10.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209.rfcv13.715=
30.0.zakinko@snowrabbit.org
