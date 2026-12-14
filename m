Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797233066;
	b=e7vPaLXktlYIuiI6stPVXfiSRTNcc+3YtlSnSnkvljPKXqic7dO/vBmGXFV74tEg7OoI
	 yG55VpmCiKFlpZlLwNS9Bqp293yMPRTEsougpw0yVB5qwO0Mxo2Y1N3MlZzTMQhrCWGlG
	 NdBmRpGOB3FkIU72oLBFd6P57JDxj0eoBsc6QAa+MV28NRHDgFn2czqHfkfpkQ5q3n9nN
	 X0dvHyN2bUII8AcLJ1vz+SipP49xP6wox+DP6VWhQxCsEGzIbvjcy0lurpyNNItZ9IiMr
	 0pILKOdUwNTxBVA5ImZreAD6k8JQkj6POKLy0UXdY/OxyGxyRo6FbRgsWtfWxtvhAMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797233066;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=RrzHzyIHTTSiv3zXuk+pAUyIeMSmWBzWDubXX4LcsVE=;
	b=cZgLvDbzZq3fLs8nxkqa3cUibIi3Tc6qrMXaBmJD9qJBoINkEAkMOSndyEESDuLs96wK
	 yZcbdgrdT0J1SRcwMnqzMvzyFEyxk4KtLnGsPauXoB/pflOC584xH6yKkzcLw7N0ZAp44
	 2iyM4uF5oB7KmF8gi4JB8qB5JHxbIIJxor+ehDedYPXv8zrZUhUFCJm7XlXj7q0gNeU91
	 pbwQYZHC5a5/2+Jpgxw5fh78WY1jLH6qn48Z2R7QbZuEU7s/bvxgidM0VLr51DDo2zxif
	 jqgbNKodrzyGwnU/Zc9qAQ65fI9wFeQ86aAdtYTS65afABaRDbTMoaqFzUx3nZl/KRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eyCYdUNF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7810606A31D
	for <virtualization@lists.linux.dev>; Mon, 14 Dec 2026 07:24:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eyCYdUNF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 243361F01563;
	Mon, 14 Dec 2026 07:24:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797233066;
	bh=RrzHzyIHTTSiv3zXuk+pAUyIeMSmWBzWDubXX4LcsVE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=eyCYdUNFAAkTaStLSvlOLQlyspTnYtOBwkN9MnQq1qxODT2VSDjWbFOhQAY1dLhCw
	 yk+f+oYxbYieswennOJ6fpZII52qx4j9X2M+80AW8rC4gEmWbM1EBAUm2opb6bLSom
	 a4vN/pJWMPWpeRtgHpaloy5C5UeE3AGyR3H85qSDSeoJvpJxTK61zCO0Jzr9p1ju68
	 8Ip3/vg0c9fWhXFxYR5D9/JKzQE6Jv79vk71W5KJ7XiHvF5gq552JNrRehn83si2Bw
	 0Z2P9dXT4Sv0OUMmXdjySQm9NZ6CjcuuqXeI0WjtBWgtuRa+JiWsSSUUwZQ/5b99ZD
	 UwCBJoXTvO8xQ==
Message-ID: <sashiko-outbox-267972@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] vhost-scsi: avoid empty entries in the bounce SGL
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jia Jia" <physicalmtea@gmail.com>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261214071312.15129-1-physicalmtea@gmail.com>
References: <20261214071312.15129-1-physicalmtea@gmail.com>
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
Date: Mon, 14 Dec 2026 07:24:25 +0000

> The misaligned I/O fallback packs data into bounce pages, so it may
> need fewer entries than the scatterlist allocated for the guest iovecs.
> vhost_scsi_copy_iov_to_sgl() still fills the entire table, allocating
> unused pages and passing trailing zero-length entries to the backend.
> With iblock, those entries trigger a warning in bio_add_page().
>=20
> A 512-byte WRITE(10) split across 257 misaligned data descriptors
> completed with response 0x00 and triggered:
>=20
>   WARNING: block/bio.c:1052 at bio_add_page+0x1f8/0x3e0
>   Call Trace:
>    iblock_execute_rw+0x3f5/0x7d0 [target_core_iblock]
>    ...
>    vhost_scsi_write_pending+0xe/0x20 [vhost_scsi]
>    ...
>    target_queued_submit_work+0x56/0x160 [target_core_mod]
>    ...
>=20
> When the bounce buffer needs fewer entries, reallocate the SGL to match
> its page count before filling it. This also puts the end marker after
> the last data entry for target helpers that walk the list with sg_next().
>=20
> Fixes: 5ced58bfa132 ("vhost-scsi: Fix alignment handling with windows")
> Signed-off-by: Jia Jia <physicalmtea@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214071312.1512=
9-1-physicalmtea@gmail.com?part=3D1
