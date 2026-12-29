Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798581228;
	b=LhRddrU4hvt5fJGb22fcNJ0eIvhwowgRc6fKUGWImIfK04jKdfZLdvBhbWb37LPboYsk
	 NW3FfLZjfHZFqTGzeBAeJk4YIK1/VvXf/pcNyUMrh+jmCwBn+5rl3QWDZNpfMo+0eY1Mt
	 J59EAMOJK0jDqXmR7iFrx+edZb/Qb4JzQ7F7dndxicVfsQrc0LhR2GPn15OnkwkWK+Kzw
	 xR5AXSjlw1MHLTpAQwOEHkm3OycWzfv8gHBFsuMbXMUsfEjyJc8XmBLQLHW7W5TP9wp5l
	 DnGWtBvIfYE9+vsrOcQn/K2aXAUhfUbEKlwO8u1vEbjrXooXTMalHLp3V28Lu7zrBfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798581228;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=McDqBv/nLdVnwFo0HxUwpazxgEOryXRH2HF+FjvRzAQ=;
	b=fhUQl2VNunJE3kJpJ9uHHdu1O8h97UtWX6H6ZUwvnnGbFAFRTeEsbUmVI1VhBfUSCZ1M
	 3qSo3Img85UD2QZCRrHRvWNOLEwLid76u5jCJ0TD30iI3uY/LAq5hvIJeCnliVDXsLAfZ
	 KYYZyMptmBBa24eUNxJMlGy+4B9yM5puO3OjEIfi8uiiTz9VmVeebjJV3D53xJNE1FZet
	 sr3O/r+itu0lZfbExJ1dmREgq9TLHokiNV7cYhhgOqpvOFlVZ7skbgK/32y5qdRc40tM0
	 qHD4DB742Q3wIH/2rxrWJx42ttvRuleAlN5w0Ao+HGLfpDBDomk0dUixqhACWN0Rx4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Cg+fWf1v;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CFF8606A685
	for <virtualization@lists.linux.dev>; Tue, 29 Dec 2026 21:53:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CFF8606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Cg+fWf1v
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38a2a394335so8729067eec.1
        for <virtualization@lists.linux.dev>; Tue, 29 Dec 2026 13:53:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798581227; x=1799186027; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=McDqBv/nLdVnwFo0HxUwpazxgEOryXRH2HF+FjvRzAQ=;
        b=Cg+fWf1v2SDQSg48znj28zIMHGZL2Nq9n4eFf+t8CcnLiXwfyQG0zyqCeFV6cANG5b
         v8j9f4dM6jwwe6svRlzVJc+30Ptg+paXWEWG/H2IPe4kUDppCL+8/eqQGH9N6qHdSBwO
         UmbRbrRmZO5VxnVsCdO4SUfPF9ApKqfhuuCFewhERPY413QAbsY2tKGFOLIST2r5WrTK
         fMO4tF2O+or0XUuVnmB6SZT7qd9oArR5hWC0jHm9BjZfp997EakKLEE/rjyimZG/TZre
         C+RTUeHM5pxIQmWgIKaD8b2/g8QCjWtqUDgYvL1PQV12TYDscXgPhgJAyjyfjaRfgzfT
         kShA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798581227; x=1799186027;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=McDqBv/nLdVnwFo0HxUwpazxgEOryXRH2HF+FjvRzAQ=;
        b=ps8jwvVgxp+0HmumwFTyXq88ZZW1dQjTd7zZcdmxeQN50H2TkV7b4PGKbdfhxYuMEY
         P2FFewn+QRH1zzH1K34y0awR7LmBNvbpAjHEPaGyrinSNCnrSzHz3xnHeiIFnHPBqrwG
         CE1z5gryif5YdEVtGRDPbk3l1YaaitFoDHAR0ZJpsJ9wdroZ4SjvXyMHeRfljEoaUSg0
         jEGa0Uyl+dedmiR+mQyYzTh5oFIbFZ764nkEjM+xWZDveUDX93uoBvSgyADQrG+43WLk
         ekr/tQEUgdZp5XKQ9GHanZpiLQaBFD+/8wAqNgPihpHheujwGmxNdHiIDQlz+UUa+RjS
         K4ag==
X-Forwarded-Encrypted: i=1; AL+hErHlk+gcm7rwlTPEc5OYHVjkGsJbvHjI8Yw1xd7vaQpIFLl/yZet1JIddEnLXjnZco9lA2mrL8QEVGmSFMGjaw==@lists.linux.dev
X-Gm-Message-State: AB4q+uGhU0zVzKWtA7/xj095KbdAmQ8ezelxXIrQbUvQFtoMJ4hw8on1
	rKtc9B32xXRjyP8o9hheUf9s96cLCO02PXuIUgacep5j3nu6JT4BFHbt
X-Gm-Gg: AZFdTZc2yw03p01ep2kugvyU9Ae9+VPoBpeYKl+qWl0cBmPJ/O+v7ni7mqhxdRzqUN2
	LMNyrTdQJqWh2aVYByTBNBiGSwa+VPMvfQP9SgZzrpWKpv/zrDIqWIEuK8g18fXS/Yg9xjulhx8
	D5YnwSxO9s0TP8NA8RIBl54dPaleQUgkREkNjmhFmK9kaYGy6lwuqpUdrGXtdmFaSVp0/CrTyhh
	NXeuva2tKi/DEMAIrbGfp+5QzGQPA9vpEuc75xqEV8ZJwfByeXr6DmtsSkfUH2S3awbKyf7tmVJ
	qQ/PrfOIdYGlZxgqTk0dxEOLLPVnWucz6jovHIefv7tk/BqFxXYHjlyOtHCh7uG/TpnOPgFIWeC
	gM2b4Fvprmfl0C06uyPv6OOL8mY0+etCYIvJF3cLZOGgBJefn8CKSRie8nivoJaoYiuhTLXWkrE
	X0zQysG1TRnrAu0jYEOSWjMOE5E8yw4wX0jLcGKiVwUZG0sZAL4SBqzSezIsWDT67khonO1H8DK
	w2KPFZ/BpcIrDgBvPQTBHGRAblhxr/jrw/4nInLJll6UwbTYKrkPTkMF4F7bvQHQf2T//rdp8Xg
	Pz5cPV3Aca7YWMM6ALkywmEsYvTDRy8Ck4ppmr3LWyRJCGZx2rrYBfuM4fgpiFRDugobj4PSTm3
	bgnVoFK9Ewca/
X-Received: by 2002:a05:7300:6d95:b0:38a:45de:f6e0 with SMTP id 5a478bee46e88-38b18231d6bmr34519969eec.6.1798581226405;
        Tue, 29 Dec 2026 13:53:46 -0800 (PST)
Received: from anon-laptop ([2401:4900:8901:5abd:e8c9:f171:1951:c115])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d1f6b7ad0sm66359840eec.12.2026.12.29.13.53.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 13:53:46 -0800 (PST)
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
Subject: [PATCH v8 3/4] drm: release the suspended state when the device is unregistered
Date: Wed, 30 Dec 2026 03:23:18 +0530
Message-ID: <20261229215320.3412961-4-wahidzk0091@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261229215320.3412961-1-wahidzk0091@gmail.com>
References: <20261229215320.3412961-1-wahidzk0091@gmail.com>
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

Not every caller of drm_mode_config_helper_resume() is serialized against
unregistration, so take the pointer with xchg() on both sides. A suspend
which runs after the unregistration still leaves a state behind, as it
does today.

Fixes: 4e076c73e4f6 ("drm/atomic: Fix potential use-after-free in nonblocking commits")
Cc: stable@vger.kernel.org
Signed-off-by: Wahid Khan <wahidzk0091@gmail.com>
---
 drivers/gpu/drm/drm_mode_config.c    | 10 ++++++++++
 drivers/gpu/drm/drm_modeset_helper.c | 11 ++++++++---
 2 files changed, 18 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/drm_mode_config.c b/drivers/gpu/drm/drm_mode_config.c
index 0d814424c69..ec786ff6a9b 100644
--- a/drivers/gpu/drm/drm_mode_config.c
+++ b/drivers/gpu/drm/drm_mode_config.c
@@ -72,10 +72,20 @@ int drm_modeset_register_all(struct drm_device *dev)
 
 void drm_modeset_unregister_all(struct drm_device *dev)
 {
+	struct drm_atomic_commit *state;
+
 	drm_connector_unregister_all(dev);
 	drm_encoder_unregister_all(dev);
 	drm_crtc_unregister_all(dev);
 	drm_plane_unregister_all(dev);
+
+	/*
+	 * A device which goes away while suspended is not resumed, and the
+	 * saved state holds a reference on it.
+	 */
+	state = xchg(&dev->mode_config.suspend_state, NULL);
+	if (state)
+		drm_atomic_commit_put(state);
 }
 
 /**
diff --git a/drivers/gpu/drm/drm_modeset_helper.c b/drivers/gpu/drm/drm_modeset_helper.c
index cca623eb23e..bf28cad7ea0 100644
--- a/drivers/gpu/drm/drm_modeset_helper.c
+++ b/drivers/gpu/drm/drm_modeset_helper.c
@@ -24,6 +24,7 @@
 
 #include <drm/drm_atomic_helper.h>
 #include <drm/drm_client_event.h>
+#include <drm/drm_drv.h>
 #include <drm/drm_fourcc.h>
 #include <drm/drm_framebuffer.h>
 #include <drm/drm_modeset_helper.h>
@@ -238,18 +239,22 @@ EXPORT_SYMBOL(drm_mode_config_helper_suspend);
  */
 int drm_mode_config_helper_resume(struct drm_device *dev)
 {
+	struct drm_atomic_commit *state;
 	int ret;
 
 	if (!dev)
 		return 0;
 
-	if (WARN_ON(!dev->mode_config.suspend_state))
+	/* drm_modeset_unregister_all() takes it too, when the device goes. */
+	state = xchg(&dev->mode_config.suspend_state, NULL);
+	if (!state) {
+		WARN_ON(!drm_dev_is_unplugged(dev));
 		return -EINVAL;
+	}
 
-	ret = drm_atomic_helper_resume(dev, dev->mode_config.suspend_state);
+	ret = drm_atomic_helper_resume(dev, state);
 	if (ret)
 		DRM_ERROR("Failed to resume (%d)\n", ret);
-	dev->mode_config.suspend_state = NULL;
 
 	drm_client_dev_resume(dev);
 
-- 
2.56.1

