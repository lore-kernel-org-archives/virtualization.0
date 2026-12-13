Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797170848;
	b=a7n0y1n+CO5f1RSwxFnZvv21mHQdWexG6SlasL2IGd7abJ9hZS2qF1My4x2s4kIx3PjR
	 b02CwR7HofJcHjYjbbOGN423LTZpoZSuXxNHJEXVSmpbNLVEPPc2jfEVG/5HZf3NDFHxs
	 mf4DE8DggNMP9na8XvUuFt9RoBgHOUZPdLB4+QRLobgYb238tLWGaSkMKP98Pqw8njGbl
	 WKykW6Nh42K8XBZS5h8FxSeooTy9PkMM61n5D/5U3hC/aayxGVPLj6s0ZcsRabHOIru6Q
	 UBg+GRVZYyZA1JYY5t+nz44P833SL8RSpBWh9W/Tvn9TaMBBjBY2OyGhpP02UzPsODQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797170848;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=GwQQrYAFl3gAgEEfOYLWMfGq8g0tw8oSaCqqgAioXso=;
	b=tv/5IWJNuTfpReQ+tYQLULM76vxwlyXOjMplAVrlymgGitblIX8xT3tUYtPul7eQYE/Q
	 PNtgRoECLUnZfSv+6TyF+1q10HPCLjGA3dpSI4jAii5n/CEmZxRLHTlVWlxAzRDpyIqQc
	 cJXTfTnmw3OJnCrUsFItKpXsxGl/CiJ2T4zQB8o1JvwDU+WWbG5pSPbd/6msP2RjxeBwV
	 0bJ2YT0KbklUMaKR1jzYxJAXr+q7sTAQXxroXjvk3ZRSkfNmi3iNLNRq6KCW9slKQD+2b
	 zB3DDPB0oT6ueU+IVUHAruD1IyOIgTuf5FgBecef7AxUx6o/JpoXYxOtXQazeEaHLKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oo6uFWCh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40113606A33F
	for <virtualization@lists.linux.dev>; Sun, 13 Dec 2026 14:07:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oo6uFWCh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C15BB1F00936;
	Sun, 13 Dec 2026 14:07:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797170847;
	bh=GwQQrYAFl3gAgEEfOYLWMfGq8g0tw8oSaCqqgAioXso=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oo6uFWChWjNieKmSIUNsbu7nq5K9BzcXUjEzLZQK3/XXYCG0s21FI9Fsq8nFLPyly
	 KDnksJGwc4btm8013p+BUgrEgcd3oYl2fFVmCRz3b+wjWBQL0m0OGQlz7zBYz/PDej
	 1Fulj7IqbkwVgHliCM/Imw4qQKtkULF7+TZh5eRL9p5EqWpcrWQ9Ubgnro9zbNh2/7
	 1H4mcu4vtORSltIex//T7rzf58ePFXzwO8d96pvhHSSW1dorNt+Qs0VEYYsf0KJEjH
	 xwiJhDqGjLKAXpqyfLQvQ/Qodn5VsBG51tEdiGhvhiU7ROJ04xvtgJmyMrKZLygok4
	 IO8goH1aog3kw==
Message-ID: <sashiko-outbox-266849@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v2 0/3] virtio_net: restore the receive filters and
 XDP on resume
Reply-To: sashiko-reviews@lists.linux.dev
To: "Haishuang Yan" <yanhaishuang@cmss.chinamobile.com>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261212140643.47640-1-yanhaishuang@cmss.chinamobile.com>
References: <20261212140643.47640-1-yanhaishuang@cmss.chinamobile.com>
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
Date: Sun, 13 Dec 2026 14:07:27 +0000

Sashiko has finished reviewing this 3-patch series:

- Patch 1: no issues found.
- Patch 2 ("virtio_net: restore the VLAN filter table on resume"): 1
  potential issue (1 Medium)
- Patch 3 ("virtio_net: keep the XDP program across suspend"): 4
  potential issues (4 Medium)

Detailed reviews have been sent as separate replies to patches 2 and 3.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212140643.4764=
0-1-yanhaishuang@cmss.chinamobile.com
