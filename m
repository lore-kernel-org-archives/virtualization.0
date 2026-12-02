Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.57.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796218908;
	b=BkE15LhOTZ3Attpp+BmJvgj0EUlHtnxZ58CqOIelYwqXYoJgHKHAKlnfTAKYSOnsgpRY
	 OUjUksq1PZVJofzY2G2E6fD4e7GL6p6HWTw1QApfkvsQpkewMc+m8Gtkt18zt75nYFdoJ
	 lxgEkPMXB/MuWmte73fVfx5CeirsR76BqOZALkJtGaETCf8Xces42udwjQ6Dzt8UsFPCC
	 zwWD2Wm64colsYpgOxFx9JM1j9ONGtalcOzCqCzd/8R5/HH4te1Rsw6wTfw4QqIi+8JtP
	 RKKxSfLC+QsBEiaONa7I/AnlZrrjcMmjcgHBC464+xDgnrgDehSxfF/r+p0KkiN+obg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796218908;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=ztKCpPwZX3ovx8XyU2p/ZDXuh+AxSTZRnL4smx0qM5o=;
	b=CMSkrIjoLM0DKrezaSq0Wxidj3iVnS6tAc4dprM+F7r+PQp2HZqm6xi3FLzl/pkYSAx9
	 NqghlsF9Wo5ak22TOkvX7TdQDj5VC4TOLTSqrHJ2MMSGHr8rozRWlWswIragzGXbLn1qP
	 zC5L8KiGFbwMWEtHHiQCXokh7iZf8Swy7bL1DYKmpoEZeUrTyjP5FChmVYYdQDkn+x3QE
	 k2r7Oao0fWBhHxhGPvgT1MwWgqyuMP928jtCJioLqb35nfhyzhHIbc6pGyU1GZVLlS/aa
	 A13dvUwVLOhjjnbXQE61l044K+ebqOU0ALFPXq1Dgghal26hRO8h+ossQ6htPXsCzqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=T3tNRSzw;
	arc=none smtp.remote-ip=162.62.57.64
Received: from out162-62-57-64.mail.qq.com (out162-62-57-64.mail.qq.com [162.62.57.64])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CA47606A31A
	for <virtualization@lists.linux.dev>; Wed,  2 Dec 2026 13:41:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CA47606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=T3tNRSzw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1796218894; bh=ztKCpPwZX3ovx8XyU2p/ZDXuh+AxSTZRnL4smx0qM5o=;
	h=From:To:Cc:Subject:Date;
	b=T3tNRSzwk5ZbA/ZKWDXzCkQTRxTX+YCGaKVUxj9ITDqJ9lcShV/kCd9k0D6oihGqH
	 JAtxsAqKQmRsPdwW7GRkw25T7PSIbbdxaJBSPgOzZtN+4RhvVemih1/jCk8wOXlNWg
	 rCi9dkf1GZMulhsy2deop5aV7sTy9RrKneMKdW+w=
Received: from server36.. ([2001:da8:b000:6213:beb0:6a82:aae7:bc0b])
	by newxmesmtplogicsvrszc56-0.qq.com (NewEsmtp) with SMTP
	id A5E078A0; Wed, 02 Dec 2026 21:41:30 +0800
X-QQ-mid: xmsmtpt1796218890tlugjn4o3
Message-ID: <tencent_108E6BD0C2683FCD678A1B68C99A5CFFF806@qq.com>
X-QQ-XMAILINFO: Nx5J06Esz7r7ltC7lyeslrm//T1+hMymGy9JzksxJeAZf6uET4eE8R5Ml4kxW1
	 KxIbwRjdK1fj4NWzZaCLIwOYBCWMPeRCl9AwzmZxktjW51TgPg8pg+CoCDca0AogVSTG/+2+iIFl
	 XYGDK7wa3pD1q5odrRxdswhyZ1OmInXgpVqRxQ7sFKWAej8lZMQIOoZmzeBZKfRaTPWXGYgOPGjS
	 4iCAEQiGlfPhGgWtaQqgV84Rj0/YOS8jfc/nceWaxS4WIT+8MqdcRT4v00PjZe535RUydsLYtjOB
	 OAfXCKE0rV1T/jVTVlRc3mI/JVH6hIdfZofXvp4iaI2oJUlHBp2/zfuApinnZm802eMSffSJRx/J
	 KBpd6qFWVfTKaDRWL1NrhHCFwVIoB0L0/q0fGgYDBa2U6f6GKEPpsSEWjm8f/ZJFGb+51iUM+Pl0
	 e1t1IXToraEm+LMaqrUKqzttXR3i/xaNT4ED1sYPJ0RgS1yK8L8lNKqzcXaoaVlYlvLFvLZdObAL
	 4+Q1rVlJb+DjzeEjQl+YsdKeEY/HJtMwb2sdHDhEMPjV1NtZaaiwHI7yOhWTpxllzmdKwAA6esf3
	 5igObQ4b2QRMKBorTpW2QSEXnfdVyfWk4uPKyAIUvBhsoHc+I7j31jU13noyqAGJDXRk9iYXPCxe
	 hnfYjkg3r+c3LJHuwLYVc2usjTFLIqIgy3z6HDSmWSZHhnUs89uLde8IBIIDhPNbDabGc809WIZ9
	 +fV0VHWP0rV9o0efLnJurc7/++sYHnInYIoSWKrg8dAWE116ksnx9Qgguu6E+W7ThHfFe5pPxP9U
	 RT0uq4EjIZL16Dnh/KnToQkNoZuOu10Jaw7yKnGqTeM14IyBHbkdyFHsp6kRErbGkM6dDEDfs1Xa
	 Ka1DldPLHC26FOA6wVoHb79YvH4trbUw6rLgabds1/YBW5oK493pcXGntEVbZ0jlD38y0DWVAlx3
	 vGYz2282SypHau9EzpqQNB/kl6zkJHDggp7T40aSq8BrINRiJVm7BLUep2qnG7mDkXs6R7V5kmNu
	 YhedxHDtRtmgqJYSA4219Mw1Rz4UTKw4Rcw8H+PA7MM97Ufl+h0oIF3WbcMOC+GYwqBQinnga1sV
	 x+WgIr
X-QQ-XMRINFO: OWPUhxQsoeAVwkVaQIEGSKwwgKCxK/fD5g==
From: Syh-Xiong <1850029304@qq.com>
To: airlied@redhat.com
Cc: kraxel@redhat.com,
	dmitry.osipenko@collabora.com,
	gurchetansingh@chromium.org,
	olvaffe@gmail.com,
	maarten.lankhorst@linux.intel.com,
	mripard@kernel.org,
	tzimmermann@suse.de,
	simona@ffwll.ch,
	dri-devel@lists.freedesktop.org,
	virtualization@lists.linux.dev,
	Syh-Xiong <1850029304@qq.com>
Subject: [PATCH] virtio: Handle vbuf allocation failure in panic path
Date: Wed,  2 Dec 2026 21:41:06 +0800
X-OQ-MSGID: <20261202134106.2810523-1-1850029304@qq.com>
X-Mailer: git-send-email 2.34.1
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

virtio_gpu_panic_get_vbuf() does not check the return value of
kmem_cache_zalloc(),so a failed allocation is followed by a
NULL pointer dereference.

Signed-off-by: Syh-Xiong <1850029304@qq.com>
---
 drivers/gpu/drm/virtio/virtgpu_vq.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/gpu/drm/virtio/virtgpu_vq.c b/drivers/gpu/drm/virtio/virtgpu_vq.c
index d99fb9e326e8..0d7ae4447152 100644
--- a/drivers/gpu/drm/virtio/virtgpu_vq.c
+++ b/drivers/gpu/drm/virtio/virtgpu_vq.c
@@ -94,6 +94,8 @@ virtio_gpu_panic_get_vbuf(struct virtio_gpu_device *vgdev, int size)
 	struct virtio_gpu_vbuffer *vbuf;
 
 	vbuf = kmem_cache_zalloc(vgdev->vbufs, GFP_ATOMIC);
+	if (!vbuf)
+		return NULL;
 
 	vbuf->buf = (void *)vbuf + sizeof(*vbuf);
 	vbuf->size = size;
-- 
2.34.1

