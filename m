Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798466639;
	b=OGRoFQH8Xb6vhmUfNYd7dxcAGK1AlLk+wYzVwWvMiDejiD85tsHx4jikEr+/sUHtiiZv
	 Iv8OkYwKyQOnxwVuz+TygWh8MabOrhvUYmFDTnxTtVwHxdQXhydKRDzl4XcUo+HjKsPTJ
	 HCmL1VRM48cclTA09RbwjTxssWoWBwwmqanR2FjFHtjYcORacbXWLRyGsrRQQurS+q1i5
	 Uj+hqPjn/psDn/aucw9ZBbF52sBr1PgLot8yOa3XhaNY/A12o24vXTC4+gy5+mpxXy2jy
	 J85EQTUomEORgPxEOz7tFXnenAx3exnVclpIo/R6rgC2ZGk5aXChvMTWYNYMrs1uTVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798466639;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=UliUyotl4O0PammrttktDIl5P+9L8dLp7tex4JMAAlg=;
	b=tydzmXP4q7pwKaEQT6EqMEidPztU9nLl0c4vFPoZJ+G1FhzCSNQS4vUgmPhqOVnfFYGx
	 SZqCAxf52vGSpwSyUXLEcfDEGGYmy1jRB42++rh2j/fbQup4QmMR9N9r7nBEk5kC3fTmU
	 X4K175wo+VwtrpMEqy2sis//DcEbI99hevHgPj9qawPvYNkKSyT1ejw5GMjs/Xhd9sogY
	 z5csmgUm0gteuu+QbMdVKg8ilyWmMpQfDaakopQXPHv7LGCviPCJjidj8ewQW5oCDUNQe
	 GwR/k1eUDOVb3JhW+o1GooZy2/HIVVnXib0zvaNAd7FIBFd+sbxRyeFcjsK3CuEzahQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="I/TOtdbc";
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AF70606A685
	for <virtualization@lists.linux.dev>; Mon, 28 Dec 2026 14:03:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8AF70606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I/TOtdbc
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bdd71a0288so31545095e9.1
        for <virtualization@lists.linux.dev>; Mon, 28 Dec 2026 06:03:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798466638; x=1799071438; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UliUyotl4O0PammrttktDIl5P+9L8dLp7tex4JMAAlg=;
        b=I/TOtdbc/966lxzWLAfDngUPI4ASxadOCzL5m2QZezkHyzuE5+GaHf8DMbrBtLCccs
         d/8hHB9ViWQsKghucYahGMRrBLeEZbfSESaR2hRT0i9LKGpDXwLDAper2hZH38g+hhYM
         j82lxOPnMnXq0g3QFJF6smM75GXmKZEt+pMTaFvinDe4DwihMNmorpHWIpi5UFGlGnW9
         sDGGgON4DYyOElksqBQ1iAEHdfBQbCp0XTCWDTj1BPjikHofhkD8GKKKxeRgLPXUvG1M
         EGINmgDMa0ndNM97uaOEy+TJky5OMKST4rkWHE8k3syPrL1WePHRBQbmjf7CBAIqrYcA
         8h1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798466638; x=1799071438;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UliUyotl4O0PammrttktDIl5P+9L8dLp7tex4JMAAlg=;
        b=PhiIQnYVyGiIfey41C0y2oYAe5/2TR25GhrkJmSSDnAWMRInRMsLJw5j9ErZZdHKm9
         QgcEooA3JZJO2ZEx2uVjwax7Ul5zfUe8wXfL3J3HyRhVKkAMngLDGTH/6zzKjDf5jsja
         IrF7hoYYyh0O/JGWzFvcIzPrA+yaMagUf+AWhE4l5W9j/Im6c8ag5kgCY5SN4ydvCM+Z
         2StQkQko09t6wFmhh1DKPwrjIm4r0gn0xzTe4vNrBHGO6hcSUlto0uWlzcszJ1Tz8RXj
         oRh8sfdqMfc+ocagn9R2MPsd9cy66mNmE31BRcjiKS+E+metGXYKN883C9XyOHcFydqj
         9TGg==
X-Forwarded-Encrypted: i=1; AL+hErFbPwZ0pdHY0d9SRWm3kShTdxIwsH0q9GNcitKmnTxGXIc9wa+oXNx6xff4/86J1fDlt3sdvDfnDcp6CboMhQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uHe0Oro9BFl8BR8bWiYso/YGviUyfZ3J62xYaedjxbufvlprkEO
	SdLvbf8fx/3YGIb6D13vDoUtQrOJydNOBfUlvJnTq+0veelzLHTIIpSL
X-Gm-Gg: AZFdTZfOeh5x2+utUhwntlAbvcalP5407eKRyIJtc93tcHesOEFMl/C3//7B8v7fqej
	OAeZtY5/R5+I2ChlNB4uJpj8R52Ok3DzXtnZdrRw6aQHzT1MRES2FvnTSt35xYNzp2E8RC04UBu
	BuZOZiOp7rvBLN41yUb5c596iEJwemGFjJK1TqOBWYFDW6NAemmVKJdDA7HqkJMahbLAHUIT+Gh
	B03CeXKXFxsbe1PTq/KHO1mTViswCkt8UYg3/glnLP0GFIEN6YAiTWcqQRTtEmd8H6NY6Grd6aL
	RIYpuym9QdCtL8lUJ3WJ9GESBKvJcy6sUj5Q9QYEJoJWb/QSM4kuDoZZPJxIAxk5hhFlqnb3KvR
	lTgsTCFY6WPhW44ZBkM1nPvDFJHvczSK+Gp3PafN+3H9kyLIdtqt3dRtwR/Z7DMgsQp2TcwUgxM
	FNZgwz8qH+5aDsLMFZ4G6D4CTKDcSvY5vr57m9bT+fq61nYDBODOKdvzGlJqhVoDftyM5eLcIQN
	IqsEPG/qfJb0IrYQniVx/IYD0HlXBXf3k40FlpiB5+MVafpQiu6uRmTrdtqkQo1+kTPXxCOp/TD
	Jvi0b321STnSY4zgSl6+UNfnQbVR4ShuGMLgewOaKHqX+GYG
X-Received: by 2002:a05:600c:a0a:b0:4bd:a2c5:1baa with SMTP id 5b1f17b1804b1-4bdcf8abc58mr328695165e9.14.1798466637628;
        Mon, 28 Dec 2026 06:03:57 -0800 (PST)
Received: from metepc ([46.197.184.18])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46d19f1sm320976525e9.2.2026.12.28.06.03.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 06:03:56 -0800 (PST)
From: =?UTF-8?q?=C3=96mer=20Mete=20Kaya?= <omermetekaya0@gmail.com>
To: "Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>
Cc: kvm@vger.kernel.org,
	virtualization@lists.linux.dev,
	netdev@vger.kernel.org
Subject: [PATCH net] vhost_net: do not busy poll a virtqueue without a backend
Date: Mon, 28 Dec 2026 16:51:19 +0300
Message-ID: <20261228140258.290752-1-omermetekaya0@gmail.com>
X-Mailer: git-send-email 2.98.0
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

vhost_net_busy_poll() disables and enables notifications on the paired
virtqueue without checking that it has a backend. The ring addresses are
only validated when a backend is set, so vhost can write to a ring that
is not in use or was never validated.

Skip busy polling if the paired virtqueue has no backend.

Found by Sashiko. Reproduced in QEMU with a backend on
the TX queue only: used->flags of the idle RX ring is overwritten without
this patch and stays untouched with it.

Fixes: 030881372460 ("vhost_net: basic polling support")
Signed-off-by: Ömer Mete Kaya <omermetekaya0@gmail.com>
---
 drivers/vhost/net.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/vhost/net.c b/drivers/vhost/net.c
index 2adfe3678f76..0be4981a344d 100644
--- a/drivers/vhost/net.c
+++ b/drivers/vhost/net.c
@@ -566,6 +566,11 @@ static void vhost_net_busy_poll(struct vhost_net *net,
 	if (!mutex_trylock(&vq->mutex))
 		return;
 
+	if (!vhost_vq_get_backend(vq)) {
+		mutex_unlock(&vq->mutex);
+		return;
+	}
+
 	vhost_disable_notify(&net->dev, vq);
 	sock = vhost_vq_get_backend(rvq);
 
-- 
2.43.0

