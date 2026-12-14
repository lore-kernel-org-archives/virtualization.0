Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797233162;
	b=4j/fXCbXcyaOjdJ/+yqEmSyJ1InUd7SySO7/DOUEme6tuwGOK/ryGVfRGScdkXRqPnV1
	 GLk4IV6IK99MI0STamsZ40bv/wtofkNjmHQPFC6rzU95duIGWcBZZX/90v9aIBcs5f1JZ
	 LlDSdpOFR5TPcio+iYiLHEHM+peXwu2PJkdGx9yRFMMMea+GQEK6EfkczaiIqDXX1AoAi
	 dx+CVLwpBmq5qLrazLIxrt+fdA3jgqupe9qMXxWrrWmbMJnqJHg4Tx/MTVjFIaqAIKisk
	 ZMylZT2cYnl4T5W3JplrafMgdtic6T5wsuPGrNS2iUy96gR0Lit3pXci6cnpOF5Inpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797233162;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=aGOANlOA8vFXGdRa6PptIlV6tMEI7QrG8RnrZegktGQ=;
	b=sXxEX+4pqTSBT3GvfjAhDhnYw2Zydw3t2t3BR13/i5qHEBnpiY9Weh155IvSzxgYbMGH
	 FnaRrcXPxr1IegUkIQwdYLC2M1phCJ0IGsZxCVJAqH5PMLgRpEuYisnAeCB4dCxrm1ogO
	 XLoBa8UVpuztqWGCIFUJ1CwSDSIMl8rMCkBz9x250PpCEdMl4Npbav4TPFjY5mj4a2JRk
	 CHq4ZD/eS4mE7LpE4AYeBuNFo/8PRSWJQGStGnmsTcWJNf++fuHkoVYIgbq1/50vFlOMb
	 QGVMTPHGAUn5JG4uYS9nlOVw2BHoUwi+J4+kxHkatbj4saub6ll/B7H5kEgPOJaXEtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B9yNT4Jm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FA36606A327
	for <virtualization@lists.linux.dev>; Mon, 14 Dec 2026 07:26:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B9yNT4Jm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C9C141F01564;
	Mon, 14 Dec 2026 07:26:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797233162;
	bh=aGOANlOA8vFXGdRa6PptIlV6tMEI7QrG8RnrZegktGQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=B9yNT4JmIcaGzlK098vDGoK3tkAYs2DotaBoM/2vdnv5T/kUpO4UWLdBs7e2z4Dp3
	 mkMKQwE1mKmOWhjmyvB/pRRkhwJHdnvfZmbNphcWUXFNnAFLxgZBrr8ycPogWNVaX9
	 sOhtLf+6qEQJ2nbpog906tfRp58uieDYfUoHrLU6RnSaLr6Y/YKyghpwyYgOSEZFdl
	 z+60ZLT6MT9PjI++2GzpwibFkXmDvk0KB1dZPhmcTtf6QZvDcEbSLAMsXQGNTsSCPt
	 S+VRKX57rSDxN6SRFfUQlxbrxU3Af71wbNfivaeV3wB4J76nT6fQcLGna5EPv4Zn5s
	 5RMKOUjGo1d5Q==
Message-ID: <sashiko-outbox-267976@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] vhost-scsi: reject data lengths exceeding U32_MAX
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jia Jia" <physicalmtea@gmail.com>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261214071041.14946-1-physicalmtea@gmail.com>
References: <20261214071041.14946-1-physicalmtea@gmail.com>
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
Date: Mon, 14 Dec 2026 07:26:01 +0000

> vhost_scsi_get_desc() sums buffer lengths with iov_length() into size_t
> fields. vhost_scsi_handle_vq() subtracts the header size and stores the
> payload length in u32 exp_data_len.
>=20
> On a 64-bit host, a 4G DMA_FROM_DEVICE payload makes exp_data_len wrap
> to zero. iov_iter_init() then limits in_iter to vc.rsp_size, and
> advancing past the response header leaves an empty data iterator.
> This reaches sg_alloc_table_chained() with nents =3D=3D 0 and triggers
> BUG_ON(!nents) while vq->mutex is held.
>=20
> Compute payload lengths in size_t and reject values above U32_MAX in
> both DMA_TO_DEVICE and DMA_FROM_DEVICE before assigning exp_data_len.
>=20
> At the BUG_ON site, nents was 0. The observed stack was:
>=20
>   sg_alloc_table_chained+0xae/0xe7
>   vhost_scsi_handle_vq+0xf97/0x1857 [vhost_scsi]
>=20
> Fixes: 09b13fa8c1a1 ("vhost/scsi: Add ANY_LAYOUT support in vhost_scsi_ha=
ndle_vq")
> Signed-off-by: Jia Jia <physicalmtea@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214071041.1494=
6-1-physicalmtea@gmail.com?part=3D1
