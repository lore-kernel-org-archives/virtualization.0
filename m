Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798683038;
	b=fLHTYCJp5ivYcrGcdS64RHzrMnC/qIt5WVDY/8jJgfx/sdJJAAX/NSswAAhVf8K14idI
	 YXvE6F67Mj9EEggvu8xT47kwHiTKB+oVWC82cQ+EtKXec5WUyTHUd699vQNnK4iBVSG5U
	 Fj4Zd9i5jvsCtVV60nsEhJ2aCdSAZUesJP5ibFxm/I4GBTfwkkTfcs3pDmpdgI/OpHr5V
	 IfYQlYqaipKLClLLvYNZXkVAa0q14Nrg7vyKl301i7N/9bH4s1+jXdSeuL6xR3pWRBSNO
	 2ZVaJSfLnmRPu1HfzehkopCRyst90TVv2jve0+082H3U0U19UVNHvmT0pKNzFeZRklw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798683038;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=pNXNSdgRb7SeKpzmtiUjnNLHU//G6IR0VXRichEiLw4=;
	b=eTovCYv91swXKPUD82Twf/YZrXuDuAAYtx5zJK0ueDyVwOHNTCd550od0UQP3WdiajBn
	 eHWhWTa3SkMim+Lp44XHpZYcD4POz7zOvdKj4u4W+pOiy1IvlH3HAIppIRSbws14T60/O
	 6eod8aTUYv+C/frJcUB34kP+R89SrvFBWJHImFRgSZYEEEpbUL9iTDTXRU2aFFTyc1izr
	 eGE66n2GLG853fSj4HcrhxXhdA3e15XlUomlkfhyBHDvP7OrWnYKMJtnLtzxsintIUUyS
	 KnWea7UVwRo87UMqpjTO4EO6SjQj+A117LZ0jVtRlslZLhkBtvLVlDXCCLmCh4du/YQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="P41vIV/h";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 272B2606A31F
	for <virtualization@lists.linux.dev>; Thu, 31 Dec 2026 02:10:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P41vIV/h
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D0FCD1F000DA;
	Thu, 31 Dec 2026 02:10:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798683038;
	bh=pNXNSdgRb7SeKpzmtiUjnNLHU//G6IR0VXRichEiLw4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=P41vIV/h5bapkPTgRSYHGkSy17i2vhdCzJWBQHeHbs6xxyZoBAE6LsC1Jcbgf7QBg
	 Qfk32dY8ojfYQXS4MHn51Jf8sW1N6359mCjVOmfwNF0Ba0Nkq1+n9woNQ0QcCr7TUo
	 zShj/Nm4Vlibss5ku1Q0X30o1Z4p/IQB53at//SSvjK3vaFrh4p4idBUIl3zKRJyZk
	 hWCNsl0dHzgT18P/KBpFG7K3m3MpuKHOJSLDOLmo3i1Vgso7qUwiJO21UaTBHwJ4U6
	 JiaxTtHrqSFxflvj5CJ8/5OAMa6WSq/vcIM3czk8kBdsVSmWBpczZJI72CHpSTMe+l
	 lYiMVEcMUnS0g==
Message-ID: <sashiko-outbox-293483@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] virtio_console: bound port name copy to received bytes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shawn Shao" <shawnq1@163.com>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261231020331.1225602-1-shawnq1@163.com>
References: <20261231020331.1225602-1-shawnq1@163.com>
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
Date: Thu, 31 Dec 2026 02:10:37 +0000

> VIRTIO_CONSOLE_PORT_NAME is followed by the UTF-8 name without a NUL
> terminator (Virtio 1.4, 5.3.6.2). When a name fills the page-sized
> control buffer, handle_control_message() adds one to the received payload
> length and passes that value to strscpy(). Since the payload is not
> terminated, strscpy() reads one byte past the allocation.
>=20
> Reject control messages shorter than the control header before subtracting
> its size, then duplicate exactly the received name bytes with kmemdup_nul=
().
> This gives the stored name its terminator without reading beyond the
> received payload.
>=20
> Fixes: c7109c72ab92 ("virtio_console: Use strscpy() to instead of strncpy=
()")
> Signed-off-by: Shawn Shao <shawnq1@163.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231020331.1225=
602-1-shawnq1@163.com?part=3D1
