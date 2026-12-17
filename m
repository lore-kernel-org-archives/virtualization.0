Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797490232;
	b=vvccsoBNBdIGSKYv/pg1707fE0HtnG1M7lNL18TtO118jf2oAs7Fs9taNDjOILUrKV+8
	 zfya5LpByPPSLUDNetks+7CHUqMe9jPWGyjI/Ip0aD6+yyIMP0EuQhES2EMB7WVQKltpr
	 NO1CttgGsq29pt98tw6SQz8+BqBZrFM6ul3DCfMwLPNnu9crVNrQUzntMNdPx/ZD3L2SS
	 Qyjvg/e63Ujulw+irCVVXwmpUVXr5QcIc8mFeqItPBE++EvYw4D8RQic+qlebgLhjrkBe
	 rm+c8+lzBDCIkdTfM9ii2VziK6WK8FTgBb2A6T0vboCcRvtmaurZDBcoaFJVgXWuCig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797490232;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=2Ik+4brl3DSv8iWrc8j4SbHfoWrtgodPj1Zyj3fcpbs=;
	b=NYtxS42rTitfGHFhTdKOrTzDJh8F7UX9URYuwWYijBPxIcXqykubJuPXIcAWAMsUqEpX
	 z2iOtoqyPyWZcFKo8DKy6hUTw4gkhhSrHNwj5XavZShkZjivWXDm1pdDagQ2guP9YGERA
	 gVIE+duBwvtzXvcaIRSddKpy3S9cNhc17pEJE6FkQmd2qFnbT4O+O9Z298pjwUTNX+IUL
	 /ef3Wh50yZ9ADoyGJ17Es+3a0bWE3I9fWv+YdNDpQ7S2t76O/zMbhWHzyWyJ6egEt8Y0W
	 eIEZWD9uSOpTNV8I9lh6QxHrVt3W1dNfzGyE1oyd4KknDSVRXDDaSY+nW7w+lcXMySA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="R1pF/EXt";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10191606A31D
	for <virtualization@lists.linux.dev>; Thu, 17 Dec 2026 06:50:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R1pF/EXt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BA3681F01564;
	Thu, 17 Dec 2026 06:50:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797490231;
	bh=2Ik+4brl3DSv8iWrc8j4SbHfoWrtgodPj1Zyj3fcpbs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=R1pF/EXtuTLYkNKtKgpbmZEkKnXi5o1/8kYaaQQmQy3xPg5zbXFxwoi1/twDU47xd
	 W6+JoquH4CmChny1n5Sllci6gqtOrjIATI2XdeQjvucyfnqJTb2Zbx9tHfa69wt+Uy
	 TF3uEPS0ur1nmeMw0HnpsDzggSy9Y738jxTqqQISmMGPSNOuGDAsPEyA6FTftAzaYs
	 fSGpuGdjATT3ovrQzroyLln87MXjWcxl0ntALKwucEYx19NtSX6jQujuu8lQVDEkCF
	 PgaSMKYwkZw9vZ4oc9XejpW8YFqbNmHoMlI3tBDnF39heWcrFjim6wqq+U3EGcLmKD
	 Jonq78GvkAUug==
Message-ID: <sashiko-outbox-274627@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 RESEND] drm/virtio: bound execbuffer commands to
 control queue size
Reply-To: sashiko-reviews@lists.linux.dev
To: "Seojin An" <love09010224@uos.ac.kr>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261217063731.14404-1-love09010224@uos.ac.kr>
References: <20261217063731.14404-1-love09010224@uos.ac.kr>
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
Date: Thu, 17 Dec 2026 06:50:31 +0000

> DRM_IOCTL_VIRTGPU_EXECBUFFER accepts a user-controlled command size and
> copies the command with vmemdup_user(). For a vmalloc-backed command,
> virtio-gpu maps each page to one SG entry, then adds a request and respon=
se
> entry before submitting the chain to the control virtqueue.
>=20
> With indirect descriptors negotiated, the driver accounts for the chain as
> one free ring descriptor. An unprivileged render client can therefore
> submit more SG entries than the device Queue Size. A sufficiently large
> split-ring command wraps the indirect table's u16 next index. The device
> then consumes a chain different from the one constructed by the driver.
>=20
> Reject command sizes whose vmalloc page count plus the fixed request and
> response exceeds the actual control Queue Size. This execbuffer check does
> not depend on the ring layout and applies to both split and packed
> virtqueues. The driver creates one command SG entry per page even when
> [ ... ]
> Link: https://lore.kernel.org/all/20261126080044.2898223-1-love09010224@u=
os.ac.kr/
> Suggested-by: Hyeonjun Hong <hyeonjunhong330@gmail.com>
> Suggested-by: GEONWOO HAN <gunwoo9643@uos.ac.kr>
> Cc: stable@vger.kernel.org
> Signed-off-by: Seojin An <love09010224@uos.ac.kr>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217063731.1440=
4-1-love09010224@uos.ac.kr?part=3D1
