Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239906;
	b=uJHWhR/V2jdfgPYoWiDBj65Ln2Dc/kGb7ni5GEsXFZK4LfHttCuYfShm2HARxaKxg3Kb
	 xG/bWkVAeEwPeaClQhanOqia5fwr8EubcSn1AaG3lXxZbXzEcOfBdRxmDz0BdJplcPkqH
	 MLwomx3SnRu4WmHENIEXOorwS4K7PYVqYQ2ZdwQUD0y0cs4EzmBN3yOTbMp1ffgY1Trwv
	 sDz0DGfi3D6OlqBkdjK3nl2iOMdoo9MZxeqFkkffUQWpqG3zh00prgGYhYzOfbjRNqiH8
	 wktph9ybgtn5toMWE+zVYTIrT6gNipAMWBQMb5yzRwCgAKZQq0qkbHqLCHOmkFMowZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239906;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=7ec9CN/v39uwbIJdtHWFZ7tzgDvv9A2VoFXKPJ5lWzI=;
	b=Z0+5rX5nykcabiiJahc/RcBBxAWwBAGK0VW24kMSoK2YQ6RUInxW8yNWUn+ZyLi37iBL
	 BSLg2tu83Lyfy8kxDV+mWE5hY5attuqyeY6Rzsan3KTZQeutKRnlKD1FbnBrMy0zQuPTY
	 ehp/N94HJk+vbhN6yVoBsdgOww1cie0u2qmZVZMALP9UD6m0o5U9VIg34FMxY2tCGFQHM
	 HqePIiB0e0FbP6hEgcV+Vug3y9KD1GW18SNrpv0SCBtyVY4C8iTS/Og0ZXTqgTUQySLqn
	 Y5CWMfHQpIPOjdCFtIPpAXLivrTBDI31/yQD9CjdNS3CshWFSc9B1Hl0OYC+xIP95gA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AJtH7865;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FCCD606BF4A
	for <virtualization@lists.linux.dev>; Mon, 14 Dec 2026 09:18:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FCCD606BF4A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AJtH7865
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4c3f0acc1easo2103476f8f.0
        for <virtualization@lists.linux.dev>; Mon, 14 Dec 2026 01:18:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797239904; x=1797844704; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7ec9CN/v39uwbIJdtHWFZ7tzgDvv9A2VoFXKPJ5lWzI=;
        b=AJtH7865Tx6K+nbJnId4a3yEtQ5r+d/X7NPy304XfX/ks1SmVsMkLLWH639BxOqlhi
         Q3uk4bmrzZglgvGy95ydntqxTC+Ieud5wVdt74Zv1kDAVZ8LkJQRnsDXBSrziaJ9FvZY
         WiSjJnIq7srwl9al+l4omMSq8TsqIHPPIzBkrCGDzpQk/PRzclnwSTkzr0g6tzUqkW1e
         GecJAW1dD5sHHg94ykJ6gZuzWcGfyKf9mC2L0qsYWCRUvsjovDEBSwSrH+Y7rI3S/dXy
         RusRWeGorIwxoJc/Nb5QQBhzz47nSRWU7K968o+kvsWReCPw+E7ZT5CdIuqztCP+hCVX
         eNkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797239904; x=1797844704;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7ec9CN/v39uwbIJdtHWFZ7tzgDvv9A2VoFXKPJ5lWzI=;
        b=XLp3RvFMXs46a0aY1vbFzaWNgGvQou9Y3qavSGykl7tlccp7dDBKsGEvlSl7ST8ZQu
         5AUDsuvigGqu/UYUY5ACDIsk1VU6oSWJ5YAmw01tCWg9nInEzMY9MFG6fxB8nQs/tA4d
         bk01fAREU4ZWgwP994HsbWJMqFK85mBjefKr0ldoBMqy1AOh55/PpPlz7J+zrWdh9+p+
         eUjru23bi3GScUAhG8fsZdr4ApPFzW76w4wgE6qQWjZq6GMz7A7QHti9q128w4CUR118
         +e9593FHGr1+1qJGGusvyhvrFWsG92P7cWM1e8cQo0Z0a9Za0Q/+8S7GQ2VOq9BA9tTs
         Sb2Q==
X-Forwarded-Encrypted: i=1; AL+hErFcgNgOO5keuniiobzoqQ8NJErkC516vju8qJn0fyPPNhusU+v8K2u2PwBJJI5Ho+ML89GbLdMNoWc1/fCPQg==@lists.linux.dev
X-Gm-Message-State: AB4q+uHOJEb9eOilHFtb26IWpWWltbGqJn5LCKAC1nrshRcDJ8CwuoCe
	8rTwXenbBgRVoQEANJOhkMnSbUU8bt+CRb16zoiePz6EMuluj0h2nbkB
X-Gm-Gg: AZFdTZcVs+CAkSZGscgrG5rtYJ9QHCC4KrIQ9kAhakkRySdYF3RI6s4LBYpFP7Ysc2Y
	p8vczjhqj+/pljS3P0TMxtU70oZaueKspep5bSDpSrM9CR9NZ3TTjYUBzHxEDIdonNo34xkIEi7
	OpbhIaRSsSVHYB8mnBCfgCfv3/gY7FsX9jYvMWu0UCY7NuWoJvapcLpGJRRtHaLipQ0HigfrIkB
	wXdI2ZFns9+9Q07RLBGDLTDulxY/8XgVCuatdgkx5UJJTPDCzjKqLAtmPug3HViDppqm1ch4TOM
	2hyDjJFXMI46qu5tyQdLh9tcfcU4/x7r5+PElNCmD3LHZ8Y0ZBdVJjJFXOyA37i5kfhAJiR6SFX
	OxTibsHH6L/gQ4VCLtEEjqd/Ngkj2uyVHXwjLJgu30rqCXVH9yxaJkM7n/IH7dOASuKPH/+3em/
	soM1giRPD2BWEn3NBSQ+leMdsNSMCao6qxWxt2wTk2Fq5m/MsYinxtU4HSsbp0Uk1w2Xa5SyxL6
	JKujGLoXvDAV8O8EqcnPd7YOGQ8mUSYaFMcYQOyFqeefG4VKkIccwxr/8p/+pZULn6qOkW9WqGG
	eDaoL7kD+0FLUUSSUOEPziLmPq3rkTheqzqUUQtvCxN+Lmqdx4Y/fW1Id/rHlgdxMo2XLs3VDFc
	mT67UpYmAm6QH+mTbXBz5oDdQnsFs7vNGysNGcg==
X-Received: by 2002:a05:6000:200c:b0:4b7:6dcb:e909 with SMTP id ffacd0b85a97d-4e4b71019b9mr12058366f8f.8.1797239904358;
        Mon, 14 Dec 2026 01:18:24 -0800 (PST)
Received: from torre-GIGABYTE-B550-AORUS-ELITE-V2 (212.pool95-21-2.static.orange.es. [95.21.2.212])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64cc9cff1sm8789159f8f.42.2026.12.14.01.18.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 01:18:23 -0800 (PST)
From: =?UTF-8?q?=C3=93scar=20Meg=C3=ADa=20L=C3=B3pez?= <megia.oscar@gmail.com>
To: Dave Airlie <airlied@redhat.com>,
	Gerd Hoffmann <kraxel@redhat.com>
Cc: =?UTF-8?q?=C3=93scar=20Meg=C3=ADa=20L=C3=B3pez?= <megia.oscar@gmail.com>,
	virtualization@lists.linux.dev,
	spice-devel@lists.freedesktop.org,
	linux-kernel-mentees@lists.linux.dev
Subject: [PATCH] drm qxl increase qdev->release_count is missing
Date: Mon, 14 Dec 2026 10:18:10 +0100
Message-ID: <20261214091815.82054-1-megia.oscar@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Due to the lack of an increment, qdev->release_count becomes negative
after Log Out from WM.

Fixes: f64122c1f6ad ("drm: add new QXL driver. (v1.4)")
Signed-off-by: Óscar Megía López <megia.oscar@gmail.com>
---
 drivers/gpu/drm/qxl/qxl_release.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpu/drm/qxl/qxl_release.c b/drivers/gpu/drm/qxl/qxl_release.c
index 06979d0e8a9f..ad95f682ca01 100644
--- a/drivers/gpu/drm/qxl/qxl_release.c
+++ b/drivers/gpu/drm/qxl/qxl_release.c
@@ -279,6 +279,7 @@ int qxl_alloc_surface_release_reserved(struct qxl_device *qdev,
 		info = qxl_release_map(qdev, *release);
 		info->id = idr_ret;
 		qxl_release_unmap(qdev, *release, info);
+		atomic_inc(&qdev->release_count);
 		return 0;
 	}
 
-- 
2.56.1

