Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797306289;
	b=ig6o4Gy9iZesf+qgmteJ8w4ELlx4RBVQzrukmOSWKb3lCv8baPdwKrwQbeBkkOM7ENWe
	 Kocaj6byiwTK8vlXA/7FD9o7fHMfy90dXxizHHT2FFHgek9A3ouYa9jE2H+TpQU9wygEC
	 DeimRdR7Gh7e0S5cR90xLk72kI+/xWQk0oKoB6cA24lA+2mgTIyoZV2krqkdla8HVYvqE
	 ZQ4fN6OzfwZ9JlpYwYWOlApOwIFalrAM/CKe0GACS22n2LbjE1zGPZ56umh6FgYo07MqD
	 oK5Y8OlJ4tnksjqeXYwQzISXxR5lUo79P+nTw/MrpW5wsFDmbqXMtbie4fd+arjUuCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797306289;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=KoCqPQeUUGh1xAx1iO5F2dRlN7nL9iWr2+VxdUlFx/Y=;
	b=dfPNLMrhzzr46JynzyZap7M+bspbhqVWL78Bk/3SDrJoJ5wzWEKSLkRB3JX/zYJGVLNO
	 6Cs31O3RXW0q+wzughe5AskT8oqfXfSJXKFCUi1iIXY76l4BWWQz3IBfyJpdzRn1kUODn
	 4czKLgHKW25WQvKCLVKh4BdBswWYcGRLvKXv8afoI3y3tZPYcRF4lrywfkw4nVhqNFQdH
	 DVOrgGt8DezQ72GkpqHNZw69QpjHRU7xiNo4ueY02Frj4aoyWxIRe+3LXpM47p1UBqtbm
	 r56gCslmOt/lpldmgaQIiYpNPg9JdwLJ9Ial+tLpD2qUx0V7YDvzFws/vQnLOhk5ybQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hylkXTAN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 775FB606A331
	for <virtualization@lists.linux.dev>; Tue, 15 Dec 2026 03:44:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hylkXTAN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 03AEC1F01564;
	Tue, 15 Dec 2026 03:44:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797306289;
	bh=KoCqPQeUUGh1xAx1iO5F2dRlN7nL9iWr2+VxdUlFx/Y=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hylkXTANVVS0BZ5+Iac6Y+MAf8P/Q1UDdJTtAy+FkZ0AiUvQrUjvgV1PiY+IzHlit
	 AVG8ToZhna8p+8MmXZIHDNzvaQnmihaPtmM/UfILRnTG3ZSe1Rp/CGCjTpjKagHYfA
	 vm4bj+rHKit2Ok+QjMyR54sVKDrSUt6KYNaV/IwZPhHYyksJwoLn173DJZWBs49Y0p
	 OsC0zhFtH0dG2ss8dC5+3JAwqgjiSSDtaqN9trZOn1e/6TbpPV+NcNISFs0YY6HNVr
	 jFw4GXf1vLTTQn3CdoYu8No2PSHxvnoJLTqpmnatSe4h5aF7DcBn8YrGiXmAYoN7Tp
	 mfvHcp+4ojBLw==
Message-ID: <sashiko-outbox-269945@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/virtio: Scan out RGBA-ordered framebuffers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Cong Wang" <xiyou.wangcong@gmail.com>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261215033511.583109-1-xiyou.wangcong@gmail.com>
References: <20261215033511.583109-1-xiyou.wangcong@gmail.com>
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
Date: Tue, 15 Dec 2026 03:44:48 +0000

> From: Cong Wang <cwang@multikernel.io>
>=20
> The primary plane only takes XRGB8888 and ARGB8888, so Android's DRM
> composer, which composes into ABGR8888 and XBGR8888 buffers, cannot
> create a framebuffer and shows nothing:
>=20
>   drmhwc: could not create drm fb -2
>   drmhwc: Failed to create AtomicCommitArgs for frame composition.
>=20
> The device has formats for this byte order. List them on the primary
> plane, translate them for the device, and check a new framebuffer's
> format against the planes instead of a list of its own.
>=20
> A dumb buffer that is not a blob has a host resource created as
> XRGB8888, so refuse an RGBA-ordered framebuffer on it. On devices with
> virgl, where dumb buffers are not blobs, the plane thus lists formats a
> dumb buffer cannot use. This is unavoidable, since a plane's format list
> cannot depend on the buffer, and dumb-buffer clients normally use
> XRGB8888.
>=20
> Signed-off-by: Cong Wang <cwang@multikernel.io>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215033511.5831=
09-1-xiyou.wangcong@gmail.com?part=3D1
