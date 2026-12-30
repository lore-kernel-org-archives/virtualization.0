Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798591328;
	b=f3XKxtE8EtTikSpVvKIWF4bHGizJlZVq7UHs/Zk/wB7lacVm3OMUlkyL0NweDg9TnwM/
	 HlBlIMmBl0ywR//ftjtwv2wr94Kp9BlD2P+9ivM30V4iAlg5SdraQE2CTBUvF9IG4y4oP
	 g8EaC3UPCbv42C+K2wYz8XKZjOYVLZy5BWhdaPM7PY3bOfLtmjvNev9y2zcl+C9PnywDd
	 LTO1KqONZEppYJ542COWSfizUqNvyNbhe07/sWrG2MlvVhvc2ZlsZHr8WLLtB7H+5eRps
	 2pdKFnvshk6nOwsUPvMjo3LkNiWDHxzxWlEjsLBW6Z4W7HhtSSYgMQTSsrTL2kMXNcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798591328;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=aSGAKDO3tkU3zXZa/Y1uzKf7rbn8qEjRJqNx8ASdPjk=;
	b=4LxhYZOZMLyQgxENPpv15ZJGGWMwkd2jrU38eNriuRMGWg5esXMpD6BAU3Pch7LnLCfE
	 y4L7ZznlNtx3N3DZuhME6MDxWufxqcVVSE0voy30gYbOF3iizvoExQf6PSrBPiXHPL9dv
	 JavatyYkMGUqUKW1G+QK8XJEEjTAHe6XLJMXedMs11UnFc2AYjJJSNH1Xgpvog6eORHJE
	 luf1ForDTaWGOluLUig6dKZcYiUi9Nnr/amW79YvjtxqBCByuaxpFEYlCcjRQaP0sET5u
	 4qKEs7U+IaJobTRa5+1vbvwYjfxu81/Usz/b9OU0HEpcsKgVXL6gAGOcV0uROI5MBag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HS9KWKtc;
	arc=none smtp.remote-ip=209.85.215.177
Received: from mail-pg1-f177.google.com (mail-pg1-f177.google.com [209.85.215.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D89F606A335
	for <virtualization@lists.linux.dev>; Wed, 30 Dec 2026 00:42:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D89F606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HS9KWKtc
Received: by mail-pg1-f177.google.com with SMTP id 41be03b00d2f7-ce23d98e37cso2372871a12.0
        for <virtualization@lists.linux.dev>; Tue, 29 Dec 2026 16:42:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798591328; x=1799196128; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aSGAKDO3tkU3zXZa/Y1uzKf7rbn8qEjRJqNx8ASdPjk=;
        b=HS9KWKtcwqkYeVDbLZ/hAsSlptKmaMwM09OjS2SpEs+a57vQRSsmLvjg4dMuZGpDeB
         X+j4dGIaMPzH+/I8EouEOqkLaz8h3GKaXI0Xlnunk1kufhEJgsKGz3lz5BGP+I70F/95
         INMsAjI+rziSOPZPriuCmOVedcpT6ylvI2+1XVhO9ZBuJ4hio50Atlv7yJYf3zV7aAMd
         FncgJivLA7iFE+tJyOZeqKtGCiStBW34DbfUlYIOIBUQJO1Ejii2sCkH/qsedzoi7cQA
         C4R5ZYEwwcA3+CpCxQlhx9laN6xkGx048ONSIe7p0XY+zWprtCZA6GTbbtq1rMR84qtN
         IDaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798591328; x=1799196128;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aSGAKDO3tkU3zXZa/Y1uzKf7rbn8qEjRJqNx8ASdPjk=;
        b=w5Tn+O5JG5SwRhBqKOSlRLvK6RzHDhk0/lj3ygTo99CIYgH5pVYJgpLEPhEhWqcnEf
         1w3utBf66+jVdDSrNN2MR0vgbQfT19ZABarOa3WOWAfHlduGt590wjEjSRFaZVYj1pLb
         hc8mtTF/Mrh3NMo8uFO8vy3NhnnvSUCLLjUOn7UIUC2/lpN3R3Z8wp/HCxLwm11Qw9hp
         FgAz9v9PR7HDuQMhk5gnUvpBFNIWZUx76yqdtzYYOtQ1NjGrxOVbtixEHymFi3oFq+aG
         04hJbJxVqhRF1x+kcdCwEUXWoS+WfAKO8bwskit+4RPEuoT+xzIeMan2ySsGGt6Ck/Y1
         8Oow==
X-Forwarded-Encrypted: i=1; AL+hErHZKmoUflpH5xREW/iSBdvfDYb717zq/MT5l9hKUS6xLrW4+rGF5+PTs8Gw+zp+qV3ACwN+giW2PqYaspicEg==@lists.linux.dev
X-Gm-Message-State: AB4q+uHodUSe5v0DsqXcqKy0qNWV+IrEgsdSz94GfyEJ/k8Z9LrFxCIu
	Vt7BtPxDydtJH8CJ16Aqc8/pj/2Fj8h0/2/2LcV2kjoztLHel7PTCcpo
X-Gm-Gg: AZFdTZf7mQ0gIOBhMXJfKUWgpBrgpaxf90IsNZJYHRi1hoHJ9tlSTm2SVwmNZwiEY+F
	fSmIMPhYwRsIAa1PgRTWcOxq7V05uDypENftMl1jamTgPLG5ewhld0K+mYsXyjl6lIVCqBsDetl
	S4owCZ+j7eq8iWwyJ/l7wxjfcZonKe4OE7H03uZlaZP2kyY/53xPxmezOh1GTdKX9B1Fx8TrBsH
	S/Gn0JGuveMaCThMjIMmUqmvEA2FmJQje0av58gI82cNS5+apldwFAOTdfD6uR57VjiWHJiaV6A
	uVhFKbGRhwexKO0snFE5P7wc50Lt6hTsxGkS6Z2kWEJDAJ5C6VJS976p1F93BvWV+nPvICOi7K8
	9QaVGeup80oYL3xxg9BLPzmB7oGMJXixwmCQElDEYWkLzYhAh3Jk0pAIzwZJ+IgbooR+AN73piy
	kXDKrSW5H6xhsq+88gFuv3OtBa/Bl+/6MtFsAEh3ZQQqvOfpcCzd4Vitat1VCrsNwrs9E02io1C
	W2l5e9t2J84K+T0KmR9SGRvs+WTzA98n3/9uCktB1ypI60jB8G1sELShleEHgDa/eZ/xbzKuLlg
	iAxmWFXmJ8t0fJY417g5rTqz4DqWMEzXw5A9HBLTyArl5UwOyEzN0riopzbT7shlBHxncUM7BPY
	DvqIGbEIBmD6F
X-Received: by 2002:a05:6a21:8203:b0:3e2:8f64:e500 with SMTP id adf61e73a8af0-430dda185a2mr22285719637.62.1798591327538;
        Tue, 29 Dec 2026 16:42:07 -0800 (PST)
Received: from anon-laptop ([2401:4900:8901:5abd:e8c9:f171:1951:c115])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce4a0993963sm2669604a12.3.2026.12.29.16.42.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 16:42:07 -0800 (PST)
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
Subject: [PATCH v10 3/4] drm/virtio: release the suspended state on unbind
Date: Wed, 30 Dec 2026 06:11:40 +0530
Message-ID: <20261230004141.3556022-4-wahidzk0091@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230004141.3556022-1-wahidzk0091@gmail.com>
References: <20261230004141.3556022-1-wahidzk0091@gmail.com>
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
resume, or which is removed while suspended, does not get that far, so
unbinding the driver leaves the reference in place and the drm_device is
never released.

Add drm_mode_config_helper_discard_state(), which keeps suspend_state
private to the helpers, and call it from virtio_gpu_remove().

Fixes: cad6a879a7fb ("drm/virtio: Freeze and restore hooks to support suspend and resume")
Cc: stable@vger.kernel.org
Signed-off-by: Wahid Khan <wahidzk0091@gmail.com>
---
 drivers/gpu/drm/drm_modeset_helper.c | 24 ++++++++++++++++++++++++
 drivers/gpu/drm/virtio/virtgpu_drv.c |  6 ++++++
 include/drm/drm_modeset_helper.h     |  1 +
 3 files changed, 31 insertions(+)

diff --git a/drivers/gpu/drm/drm_modeset_helper.c b/drivers/gpu/drm/drm_modeset_helper.c
index cca623eb23e..d78853668a1 100644
--- a/drivers/gpu/drm/drm_modeset_helper.c
+++ b/drivers/gpu/drm/drm_modeset_helper.c
@@ -22,6 +22,7 @@
 
 #include <linux/export.h>
 
+#include <drm/drm_atomic.h>
 #include <drm/drm_atomic_helper.h>
 #include <drm/drm_client_event.h>
 #include <drm/drm_fourcc.h>
@@ -262,3 +263,26 @@ int drm_mode_config_helper_resume(struct drm_device *dev)
 	return ret;
 }
 EXPORT_SYMBOL(drm_mode_config_helper_resume);
+
+/**
+ * drm_mode_config_helper_discard_state - drop the state saved by suspend
+ * @dev: DRM device
+ *
+ * drm_mode_config_helper_suspend() keeps the modeset state, and with it a
+ * reference on @dev, for drm_mode_config_helper_resume(). A driver whose
+ * device can go away without having been resumed calls this when the device
+ * is removed. It does nothing if there is no saved state.
+ *
+ * The caller must not run concurrently with suspend or resume.
+ */
+void drm_mode_config_helper_discard_state(struct drm_device *dev)
+{
+	struct drm_atomic_commit *state = dev->mode_config.suspend_state;
+
+	if (!state)
+		return;
+
+	dev->mode_config.suspend_state = NULL;
+	drm_atomic_commit_put(state);
+}
+EXPORT_SYMBOL(drm_mode_config_helper_discard_state);
diff --git a/drivers/gpu/drm/virtio/virtgpu_drv.c b/drivers/gpu/drm/virtio/virtgpu_drv.c
index 196003a57a9..d2f3c36eb0e 100644
--- a/drivers/gpu/drm/virtio/virtgpu_drv.c
+++ b/drivers/gpu/drm/virtio/virtgpu_drv.c
@@ -142,6 +142,12 @@ static void virtio_gpu_remove(struct virtio_device *vdev)
 	if (drm_core_check_feature(dev, DRIVER_ATOMIC))
 		drm_atomic_helper_shutdown(dev);
 
+	/*
+	 * A failed resume leaves the state saved by suspend behind, which
+	 * holds a reference on the device.
+	 */
+	drm_mode_config_helper_discard_state(dev);
+
 	virtio_gpu_deinit(dev);
 	drm_dev_put(dev);
 }
diff --git a/include/drm/drm_modeset_helper.h b/include/drm/drm_modeset_helper.h
index 7e3d4c5a7f6..68d8b977492 100644
--- a/include/drm/drm_modeset_helper.h
+++ b/include/drm/drm_modeset_helper.h
@@ -42,5 +42,6 @@ int drm_crtc_init(struct drm_device *dev, struct drm_crtc *crtc,
 
 int drm_mode_config_helper_suspend(struct drm_device *dev);
 int drm_mode_config_helper_resume(struct drm_device *dev);
+void drm_mode_config_helper_discard_state(struct drm_device *dev);
 
 #endif
-- 
2.56.1

