Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796102815;
	b=LHur1N41OtJjtwDsjfaSGoloAdl9w2LvuWwghCXArg1FpN+cGf6J/qu1whwL2mtcSuRq
	 XeVGQqJqvt/hpYO01xWjS2i+udpHych7VGgyYN3JU/dIWfQZn+C4SRQlir1jhjS9b947N
	 4zkh891TOClSDol1MY12dxdPwjun84p5rgwzvqLI+bn6VM5dor/ge73vodd1a0TASxH27
	 kWvTw+c12WBW42dK7EbN6L5J+6NjfFOSldiHulUrV0Thhi22YE1enXiH6JhakR7Vsd9Di
	 JbBDDioPOGZ46lHvfr7xlgvTbRGkFPmGavKR7m0ofeqe6gMqRY+XCSuXS+FYo4Yc5Gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796102815;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=FqudOfnARHzFA7M629ETmZ2GzYPv1yL1xkM5v+P9eyQ=;
	b=0ARi0/6f1lrfgpmvDWul5uadwT8KGk7KgijEW294w767XFAHUfjNBMa7m61Qq2p5XpVT
	 zkAbZKDs6yaRU0blgFEbmFZZPY24zPnCSMA9uO9g7Jxynq9Nq/348P7XQIgIqIAtIIq6v
	 yV+L4nJRrO91X/Nr32Mdqv5d8aWW/anZEe1qdEznXLM4XBumoJtwRjzQ6L/N27yukgKf8
	 qgNA42ukGHYhrw1Zf342HN11UwQJ1yd0BVfiHwyyLYMOSH8Vx1RAoVIg2ZOUZkWqPeQ1q
	 7XaE5d1LHUqU97T9xdAvETLeHHZwz34/fcec4qiiu7JAz6o9IoH5PwGX1ixHKfBZheQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WRAmUFre;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EDFA606A31A
	for <virtualization@lists.linux.dev>; Tue,  1 Dec 2026 05:26:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WRAmUFre
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 33E401F00893;
	Tue,  1 Dec 2026 05:26:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796102815;
	bh=FqudOfnARHzFA7M629ETmZ2GzYPv1yL1xkM5v+P9eyQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WRAmUFreo3xSUY7u2m7vk4Dy/4TQW9OyqNh0PpO+rXg34DZ2a/8FhKgO8ycFaF8RB
	 ID35ql9g4QPEJZUq/+CUvwJkmLPQx0b9zMuLLCKmHU0RCi9gF+YvAG4Sqhj4xzflYh
	 dKNOoCVbQsSLpLIsFaOkv8mqO0PfdJ7CgbKL/KkSYyZseCjaK3JOquH+DPAgIam6W0
	 gZJ1ppSTpJ17TRFnN+nzA25rv8X25BLPi7uraLRKlqFZLbSm+B/qXZkx3qf5cZFhx/
	 7ecBxZkOfPXNNbqKt5Z7B4plV0NwANyrK6wz5z9MDZf9KrIWSFOBQ5Qj/XyWxL4gHn
	 Ga+rz2UMVIhCw==
Message-ID: <sashiko-outbox-242591@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] gpio: virtio: simplify with cleanup API
Reply-To: sashiko-reviews@lists.linux.dev
To: "Peng Fan" <peng.fan@linux.dev>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261201-gpio-virtio-v1-1-3038754e9b26@nxp.com>
References: <20261201-gpio-virtio-v1-1-3038754e9b26@nxp.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Dec 2026 05:26:54 +0000
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list

> From: Peng Fan <peng.fan@nxp.com>
>=20
> Use the scope-based cleanup API to replace the manual lock/unlock pairs
> and the goto-based error paths:
>=20
>  - _virtio_gpio_req(): guard(mutex) holds the per-line lock over the
>    whole function and scoped_guard(mutex) covers the virtqueue add/kick
>    section, so the error paths can return directly instead of jumping
>    to an unlock label.
>  - virtio_gpio_irq_enable()/virtio_gpio_irq_disable(): scoped_guard()
>    around the disabled/masked/queue_pending updates.
>  - virtio_gpio_irq_mask()/virtio_gpio_irq_unmask() and ignore_irq():
>    guard(raw_spinlock) with direct returns, dropping the 'ignore'
>    variable and the unlock label.
>  - virtio_gpio_irq_bus_sync_unlock(): scoped_guard() with the
>    raw_spinlock_irqsave class.
>=20
> No functional changes.
>=20
> Signed-off-by: Peng Fan <peng.fan@nxp.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201-gpio-virti=
o-v1-1-3038754e9b26@nxp.com?part=3D1
