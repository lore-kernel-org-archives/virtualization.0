Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796173688;
	b=cT2qkyIPZosFRYRryuPyntIJc+mHPykGheIjuUyffFaTzx87G8WInKjst3LuDzAT/YG6
	 gl3QjUzHNEwgoPU4I/nG2vB/5rwwbwN9K92Ut5CpvHUwgmUGDtKo3CH/nHWnbNc1U2XdD
	 CFBV3jPpCbOeEZ+4VwY4qHRvINHu4E1otWN8JkcgOd3fjh80xDZPeMwkRi9xkQbL2QlHs
	 43cSpaE3Ayyc6Dr/uHrTI+muFEY8Hl0wMKuEpc5mbfxVD3RmDLxk80HX6FbH9n/9rKOgp
	 knNqoQ02f5DjH65shU8Es/s4Nc6k7mpNsvPrycuHnc4cR+YEScEV82f5nvqEBxwohZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796173688;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=V1cDX/n9AiWmYjfnOSAv1J2wpzj9r9SiWuASCo3IDSA=;
	b=OJ921SGHJPfFj/2XONudfxaSt9rKt9BaFyQikuQWTpgvsCoEssfMEf0ZP3yXf00fRWrF
	 v9dBv4GD0xY6Q7MtQhvomsS3PPHUa34C8BRFEI2NGYQdZT9hkjmFmmNKkGQdafQyhRSjA
	 zcoDx3yNhxkM6AEtq/JWFjhrfP2ciyT3rUBJV024PhS41hazCvviBaki5mxCAQoXUEiBq
	 miS/TBIGh/fR/t3SVSRfco/hVGSumO52Pp6Zxo89029ghtsHh2M0iKeT7h35iFZlX0DgV
	 VyEfK4gIuLWteQUbSPXhQ3KEpNFS250/VJt0qsr6YUSE1vLomPSJY1xW8BrTmTo2sdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LmfLNFh9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8290C606A684
	for <virtualization@lists.linux.dev>; Wed,  2 Dec 2026 01:08:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LmfLNFh9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3FD991F000C1;
	Wed,  2 Dec 2026 01:08:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796173688;
	bh=V1cDX/n9AiWmYjfnOSAv1J2wpzj9r9SiWuASCo3IDSA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LmfLNFh9MzuGfBUra3+jPOMTKTdQe+QmrjU6sJIiUgHtwIjF7i8XhOP5eZX9h4C2u
	 +lJNWIV7JCQpIlYDs5cd+LU6lIgqlzX160L0ARVibdI6oLJmakzsjIBQbTWxqsHw28
	 Kr57akkkFOv7DlaCkRvkpV6NRCps0Kis6hy+uBznsKjdSLp5A38QkoEBI/DACJWCQa
	 UDmW23UfZrA8cYPxQzkycpWOsrE3YYEK5UC5zeV+g6TsvNZHCs7muK2zgcIpMYjBny
	 ysdbF2EOIHycFejT5Daxyp/jCZPX2rur6MgFyhTRYhdYsuaywJIeB78RaHR3yGMBxB
	 al/f4mWphbEhA==
Message-ID: <sashiko-outbox-244572@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v8 0/7] vsock: assign the guest vsock device to
 a network namespace
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bobby Eshleman" <bobbyeshleman@meta.com>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261130-vsock-guest-ns-v8-0-5fff852d325b@meta.com>
References: <20261130-vsock-guest-ns-v8-0-5fff852d325b@meta.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 01:08:07 +0000
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list

Sashiko has finished reviewing this 7-patch series:

- Patches 1-3, 6, and 7: no issues found.
- Patch 4 ("vsock: add a netlink command to assign the g2h devic..."): 2
  potential issues (2 Medium)
- Patch 5 ("vsock/virtio: support guest device network namespace"): 2
  potential issues (1 High, 1 Medium)

Detailed reviews have been sent as separate replies to patches 4 and 5.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130-vsock-gues=
t-ns-v8-0-5fff852d325b@meta.com
