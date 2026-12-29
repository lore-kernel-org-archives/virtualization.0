Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798577493;
	b=ZHpogFsC4TlZevDR4/rPHjIiKNKqq1tGWxLVPDiysAZlIM8p2Kbn8PtOnKDrTvEeuI0w
	 tgRaPY+tPE+IP3WxLUkOKJ81bJ7Ed7ewg3F+EOQb6OeU3UI8IX2OOLgrBlL2QT8Mvi/m5
	 aRyNd8xkk43X9Op8cODBmySk3Bsm9SxDNEEr+RK/mXruY/GSDXvgsOgFe7gF4B3kwzwhZ
	 Ip7uwDwc51GAKxI7ATg2ZUaMK0gox0LOaBdb1CCrxn+t1AgdZPCJC0GRiBrwwPmI4gu5M
	 2uBLN745QHQmaC+vww482triautFxsgiBrnKnvsij9j+vXhRfnfT23qutgNmTD4gOGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798577493;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+yU0Pc/qXaUXRBBNyYaoqPh3kaKkcxvyFVFVN3FT0Ec=;
	b=b5AaPIvuyxMcfnYr0DKmKqxRhuMiQ1856/yXPHCNkEf3v73AKVNK6hWO6l1Sx6O5XhJH
	 RkPufifZ+z1kxZXbRjhdX2lZ8cu7hhiQs5XPlzsXVF3OHfTonylDOGmkJFvVMAxpkYHwA
	 0NjVFNyRAYxrK9eJh+aTo58MoHqJL9TbsywgOrIGqvpjLyhFKwva2V3XLu+rUSGqVKPi0
	 Xdf3pqvsL5yyZGK1Zog95s3T0OOBd3LONTkXspuhWrUbyiKb6CipGIdiVo5WZBmPpRXIt
	 i9UtP2j+MgD5I9x7GKhHxOjWgNCs6DsfIKgHiGH23IvRexSne0R9nkp+5xofi6RND8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nVItKdw3;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B09F606A686
	for <virtualization@lists.linux.dev>; Tue, 29 Dec 2026 20:51:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B09F606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nVItKdw3
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38a2a394335so8677668eec.1
        for <virtualization@lists.linux.dev>; Tue, 29 Dec 2026 12:51:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798577493; x=1799182293; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+yU0Pc/qXaUXRBBNyYaoqPh3kaKkcxvyFVFVN3FT0Ec=;
        b=nVItKdw3nJdDZ35jNm/RJBrd6ArHQNsSjzQ8GoPeZ6KWRPtKSctl1DrR44RVlfS1+R
         aWP8cLRlv4XWGLvGPygr5/WY6Fzg7Wt+r13nCn4dI/VeLp4dkS3DppZHKduLh4OJpdBU
         UM9bDa3AOVvF+bYwLaiNxJK7CdQbVrwZiDKW7tzVi1ojrGj/EesCSp6BTWTayrDqywou
         k7TL7saSzSLIcFM76g6VT01aZ2ZHbrddzxH0R62M0aBvRy3b76swy62HfNCot7+Xj2CS
         wh4P8IW/gux48CNbhUsCLpkVJyh6aPNQu7SC/7Vj1V5FYGLDIKeUf9b+SXMFq2oR5uo3
         uPNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798577493; x=1799182293;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+yU0Pc/qXaUXRBBNyYaoqPh3kaKkcxvyFVFVN3FT0Ec=;
        b=MrbQqXxX0dVoeOMy+FBZKJjBn3K4cV/DXzWsd+K3m1zDMa/el3Ovo95uKSBg8oR9qx
         D0HSZopeUjaURmAZetji4MbPnZFrkxEtPmt0pIdohJ2ZgyQsFzP/WbZAcUReCCElBt3V
         wrjm26j/QyXkB1M8j2510z6e1DM8Rjg/nndQ5Cg130zp0Cc9zbVDixw9rlSdoh5GMvVL
         1xNXNTte8HGWkN56PGLe9qTOanVWmpr02RqBMTVRqOwUPmp9bDwPHa8x5g7rjcssYMaM
         l+iCP5gV2A4Co/qHOMLhVA3up23w6UI3ptAepcH1+XZWdC7RMXtz6Q9MgS7/fZA3j63l
         7muw==
X-Forwarded-Encrypted: i=1; AL+hErGJJAI6olIzpJI1fkQY7K/PGpP9BtuXlLB5l3jRcS52H0soW6sSa2VEZR+JHBaTDoRWGrONv7+pO96zGa+6EA==@lists.linux.dev
X-Gm-Message-State: AB4q+uFPSt6PLug+ti3GoftrmQCzjezbMt68Alr7a3zvQKUwzy7fg6T0
	5rrtgLqeSxZKhAl8PzuC8Z+aPJdxItdVuBar91cPa1FjgAxlasnHYWnA
X-Gm-Gg: AZFdTZdGuI2WlALyrNyzXWgnYSUzADeO/QWSVvF3HnX9E2njMqwbf8326ljaHivadGC
	lsd7wva6ymMu/v+xmNnvaLFy3x8UbcKF9ZRBcN35Zm3iSDsrOO4hyibFcu+eAF6bs9lEjHHa7In
	b/4NhQCd/XRJ1KH4n6W0TVv82qzZoyGIbClO2Xwvm35sU+mBfuctvVQM6cZiCRP5nhY0FAgp7Vd
	QsF/dPurdnlgGbOWzKWFIrLk9Um9j/RbQ7cY1raaaMSZWOqCUBX8hatXKUogwfxCcn0s1dB8mvK
	IpmDGX5gKNV0geDkQzZQt17jG7gyVkQ0OsRJcqXISx1hk7FW6/ggHCpU9wbUqfiGOM++IZGA1OI
	5miCXpOkY22W4Ivq9uH3r21wB3+BJbVgCUGV/uM8Qkz/dHCO08vVyAewaddvTx3HQUfqCylVL9r
	WBynQRriREDBkaZJBt9rK/5rx+TZ+7gb5Ea254gdLCVLZimvlwCJTzKxTvsP88aCT4VItMCBtza
	SvfrJXRT8Bb6hhKvAQQ9hhIv4Qh0u/HO241nU+WJdHPt3S+yuAnvIztq9FcEN398wgrkNdTACpK
	oHT6FXsE8f9LfrtzlVauL9ffokQiqSilcUGrzFsu9T8rHJZtxG3r7tRUDbhwuWFI26XuphIeKZW
	HL9wbtNW1Bl8H
X-Received: by 2002:a05:7300:2d07:b0:38d:1577:6877 with SMTP id 5a478bee46e88-38d15778dfamr28570734eec.12.1798577492501;
        Tue, 29 Dec 2026 12:51:32 -0800 (PST)
Received: from anon-laptop ([2401:4900:8901:5abd:e8c9:f171:1951:c115])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3eff0d06sm33117185eec.17.2026.12.29.12.51.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 12:51:32 -0800 (PST)
From: Wahid Khan <wahidzk0091@gmail.com>
To: airlied@redhat.com,
	kraxel@redhat.com,
	dmitry.osipenko@collabora.com
Cc: gurchetansingh@chromium.org,
	olvaffe@gmail.com,
	maarten.lankhorst@linux.intel.com,
	mripard@kernel.org,
	tzimmermann@suse.de,
	simona@ffwll.ch,
	dri-devel@lists.freedesktop.org,
	virtualization@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Wahid Khan <wahidzk0091@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v7 3/4] drm: release the suspended state when the device is unregistered
Date: Wed, 30 Dec 2026 02:21:05 +0530
Message-ID: <20261229205106.3376485-4-wahidzk0091@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261229205106.3376485-1-wahidzk0091@gmail.com>
References: <20261229205106.3376485-1-wahidzk0091@gmail.com>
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

drm_mode_config_helper_suspend() keeps a duplicate of the modeset state in
dev->mode_config.suspend_state until drm_mode_config_helper_resume() uses
it. The state holds a reference on the drm_device. A device which fails to
resume, or which is removed while suspended, does not get that far, so the
reference stays and the drm_device is never released. virtio-gpu does this
when it cannot set up its virtqueues again.

Drop the state in drm_modeset_unregister_all(). Both drm_dev_unregister()
and drm_dev_unplug() get there, so this also covers drivers which do not
call drm_atomic_helper_shutdown() when they are removed.

Fixes: 4e076c73e4f6 ("drm/atomic: Fix potential use-after-free in nonblocking commits")
Cc: stable@vger.kernel.org
Signed-off-by: Wahid Khan <wahidzk0091@gmail.com>
---
 drivers/gpu/drm/drm_mode_config.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/gpu/drm/drm_mode_config.c b/drivers/gpu/drm/drm_mode_config.c
index 0d814424c69..c7680061ffd 100644
--- a/drivers/gpu/drm/drm_mode_config.c
+++ b/drivers/gpu/drm/drm_mode_config.c
@@ -76,6 +76,15 @@ void drm_modeset_unregister_all(struct drm_device *dev)
 	drm_encoder_unregister_all(dev);
 	drm_crtc_unregister_all(dev);
 	drm_plane_unregister_all(dev);
+
+	/*
+	 * A device which goes away while suspended is not resumed, and the
+	 * saved state holds a reference on it.
+	 */
+	if (dev->mode_config.suspend_state) {
+		drm_atomic_commit_put(dev->mode_config.suspend_state);
+		dev->mode_config.suspend_state = NULL;
+	}
 }
 
 /**
-- 
2.56.1

