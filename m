Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796575882;
	b=GhjXv4I62+pwplUKyAieeU60uKp3paKwe1kIYuJCjCFbZ/OoH5bQfMpiCzJvJvdeeQNR
	 rHdZt0c63zdBjygyVJtIcl4DDi4Rtm3BMq+URaYKCtx3HSIqXouoEMP8gv4WK5NcEkMzl
	 22mjpDV5nnC+pMy5IWK4Kp6Dkes57QtJ/ojGwY6DgBLSwCZER34/4CnYlmZ85v7jEM1sf
	 mNAi8GY5Mj9jqa5658vb/EM1iEMNSQSxTM0tgF18XkMeOpByWeKXUqNsM/kqmV6Q8Gf45
	 5I3vGEC9NF3CT4/sithH40zbwBWBTa6nSauSlvQ43yT6nGe6zbuaM9qeR/YMmR6PtCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796575882;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=dUAlXhJL/p3gAc68OF/xeLhMm0Fc8UCiWxiDNdYQYLs=;
	b=Uek3l2Y3vtH3W0LoMQqtNUdHJJ0S9PON/lDhujyPV7pKb2LpieogGm+derPZpHbdNcwW
	 4c2cHj+s6wjpLpn6jFkEK2I6oFyiUPFekup+FK5+YTvdDC+ePEyWSSrDbz6/ZUmE5bzTv
	 zJ6ohEGCLLuhhF1ObF2X9k2D/5Jg+v1kmL1DTMzSGdPSX6NvKyEfzeDgzx3I/B2wGW/0l
	 f0gIPJ1qBji49kr425V+imQ41UnYPrAJewWuOgiC0w+W9ZJI7ISfVo7vQ1quyqi8W5H84
	 7bducoa7J+4Wnzj6uCJ7rxiJqIECJxFU+BqktJnV3mzvyWdfL+/Dv6Vgf2KOLJiykNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V8rD2EOT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 531C9606A32F
	for <virtualization@lists.linux.dev>; Sun,  6 Dec 2026 16:51:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V8rD2EOT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CF81D1F00A07;
	Sun,  6 Dec 2026 16:51:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796575882;
	bh=dUAlXhJL/p3gAc68OF/xeLhMm0Fc8UCiWxiDNdYQYLs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=V8rD2EOT3wthuwSkr0AR+b1hzQWL9TpGNS9+I6PgJ2N2ocusjeMUyl8SIIpZO0mx8
	 C8s8kxf4GDzkkKsgiLI6ZNCS1CNwWtY6fj7hsmyzQqwHjO2cJF9nY6Ro4BXLQzxB0L
	 IdUKItzExJHXAY3wx9P920Fy2h9tM8K2GFP6r25UjLId/AiMyo448gDikd77YEMtH/
	 IBFyfYOExtiBfJd9FVtsCxTXibm+3Dz7tOlON+JuwVET4aE7Pj0rsFMyzjsKrRsP9I
	 TueekmjOYvqQFd3OKagR8/heo+CPKmZVORe25ygj4OymtfRBPd3VTdSomZm/Jf65KB
	 PimbO8kVOc7mw==
Message-ID: <sashiko-outbox-252567@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/2] bitmap: add bitmap_all_set()/bitmap_all_clear()
 and use in virtio-mem
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alessio Maroni" <alessiomaroni0@gmail.com>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261206163641.430682-1-alessiomaroni0@gmail.com>
References: <20261206163641.430682-1-alessiomaroni0@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 16:51:20 +0000
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list

Sashiko has finished reviewing this 2-patch series:

- Patch 2: no issues found.
- Patch 1 ("bitmap: add bitmap_all_set() and bitmap_all_clear()"): 1
  potential issue (1 Low)

A detailed review has been sent as a separate reply to patch 1.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206163641.4306=
82-1-alessiomaroni0@gmail.com
