Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798570919;
	b=Cf3ZDPIQ5hYoYhf1p1EghcrZECHhlkGRnDiK5zl1THRso58X/9v/epsP7aqcI1ad1QzQ
	 h8O+0yt63IHxKH+iuGppY78m7kS0qHg/DyPfvtdamPiJmR1eUZvksxEUhd2do6OassbTs
	 a4Gt8c0DqesEBcsbL0hqV4+VuI3B4BDduqEpPFaNAjMD4sqSS52vNaF7nHYFCSK3Cnndz
	 9BFxQq8K7Wi54Ko6zpJEheljBg1rOBDzAPd7DNvh4iehmzlnlYcdfdW5dTT8o3PD0e6s/
	 FAvBS3JmK6yt8Giu2eMEpifGcpd7iq3UUQoZZfx7Hw2S/81QGVwRkg1rtU98W2exUGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798570919;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=fwIfdAXpLsocXUfsbqV3kpkVWI5bOoFM3iMlcs+8Smw=;
	b=lDMIsSJHlbadEH7nOrbby8r4PM1T+GE4oPXXaPHka9h1lUAnTtILSZFKZmObGgqAwod2
	 XoU5HJNX4VPRGlZfq5kZJ0lr+9+FQwSUSFpJ6ydyOXzJHopJVmoK4X0OYzzHn86vivZ7t
	 NMNX6CmhFaS5ohK9Izhu9GdDGd1ybnzNczBpgmeBz+NCQqUkHjC9jqpwO2bFQZ/XfU4eJ
	 PiYSO9MEt3S5FoP6BSkfUk4Cy6+jmt1aoVTp4LLHlf7dt/5CYbXXNtODxpnPj81hEpbax
	 ZPTuy6Xjh+Tul5zGZjEMYyzZRjREZek7O9s8MiqH6WwEkrMaqiHgEat1+IKGRN3sW1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N668Pasj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA3B2606A31F
	for <virtualization@lists.linux.dev>; Tue, 29 Dec 2026 19:01:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N668Pasj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 229031F000D9;
	Tue, 29 Dec 2026 19:01:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798570919;
	bh=fwIfdAXpLsocXUfsbqV3kpkVWI5bOoFM3iMlcs+8Smw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=N668PasjWKjq4RIYaoOUWNvAl7ZU+GYcQfdN8zwfc98bv3CBH2CbuFPUF2HEeJrt9
	 mcdwECuwepUBcXccbS4JkhWkztXAJpB5/OCxcBpkqbjbR62JAyKhJQiACOGxtxg5Yu
	 osstwvA+U4jrBfjgivEcoScJENx5hpHkIVsl6R/P9heUmpNjIsMZ9xhXXPVLfDR09i
	 y0ArIVgd2hW2Cu3SSQ10+RwkEJcP3degBKidhNn2ZJYMMd+0PfG8wFpc8JV2Yhn4St
	 PrffnGhWGw8j1/OLXmHIt1Oq8oSXv1vCC/vW/0806XR8U3LQ4L1o0B223lU83ZOKXg
	 KljKVy35JjUiQ==
Message-ID: <sashiko-outbox-291959@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 0/4] drm/virtio: fix failed resume and suspend races
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wahid Khan" <wahidzk0091@gmail.com>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261229184237.3310076-1-wahidzk0091@gmail.com>
References: <20261229184237.3310076-1-wahidzk0091@gmail.com>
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
Date: Tue, 29 Dec 2026 19:01:58 +0000

Sashiko has finished reviewing this 4-patch series:

- Patch 1: no issues found.
- Patch 2 ("drm/virtio: stop the queues before deleting them on..."): 1
  potential issue (1 Medium)
- Patch 3 ("drm/virtio: release the suspended state on unbind"): 1
  potential issue (1 Low)
- Patch 4 ("drm/virtio: fail ioctls with -ENODEV after a failed..."): 2
  potential issues (2 Medium)

Detailed reviews have been sent as separate replies to patches 2-4.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229184237.3310=
076-1-wahidzk0091@gmail.com
