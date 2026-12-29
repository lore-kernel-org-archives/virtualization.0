Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798584726;
	b=ta53H6+gIOCwoMhXuD10jTehKJuih7webSLy9cUpr7UbvbXz7TxA3kZhZzQSfca/szRn
	 aQOOPYR9RO85DjJWUEF4s4ApZ1vXIRiQ5XWjGEzwto7qO9A5ndRjz4oORAMmfxVgab+J2
	 NQbYsT3emb4555HH6RQ4Bj9lLHEFOwXTY4jWub9AyS/TQ101tQENrvz7EW9sqXKfQCglp
	 Q58q+UWGbnYtetgISC1HqMigk8Jza1Yxu3cLWk2ArL6ZJEXOa2Wmk9P6Tr7b/errw6SUI
	 gLNGgRm3EYKljv4/8H26IBd02YCLZ+KSgd54EgrKMcRwsJdCCyadeV31hCVfjiKf0Fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798584726;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=shQF2plKHZZxamtKdNkliVfauPF77pUQESceMMMsyRA=;
	b=VYGnzsV1c7FWAseQzNWdXnPIuV2nFPaQpblES7Bt3oLd38TtwdaIyFbBIb/pBO0KtwZ3
	 N8DfTtbO+CYbEhz1CrV2yuo5nxV9baAgmxg64dNA6zNZG3PbOSFgv+SNcZDWW1PtMQYjK
	 NH1E7xgwbypUGrLmza2SynjNr5Df9sTixki2nYmyAIwApYH6Xj3OATBd319BMhEGgQcQh
	 xjSLtubLZtQrblyW7F7pE/snmYvs95/dpJgxjyau9kvAr0FhNWVDEJsniB06wqMrXAX05
	 TA2zRIwaqEKnmN7QJ6CUAe4cLCKKG38crrCZIAMCS424PCKDcAlesqKpyAAntd9aiFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y6p7VV2q;
	arc=none smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA57F606A682
	for <virtualization@lists.linux.dev>; Tue, 29 Dec 2026 22:52:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA57F606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y6p7VV2q
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-ce3ef8368d2so3870591a12.0
        for <virtualization@lists.linux.dev>; Tue, 29 Dec 2026 14:52:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798584725; x=1799189525; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=shQF2plKHZZxamtKdNkliVfauPF77pUQESceMMMsyRA=;
        b=Y6p7VV2qCK3Ozl/nmd5nw47eKiftEWH3PJgkFDnFw+HBONZ6BV8YI0ukC4QRoc1nmF
         5goEtNoaxir1WaxmkNgwoTv2vIcY5WxsGICmLwz+jDGe95Bqb7NEMrQfyDN7LldWm7f2
         9jpV7KI/6+ZBHxnyEkLLy3hUsAv9ZmtaDz32+fYEMUEhyPmE/lH7w9YTdK4HbZJrlsOH
         k89N4uDmyqq/QiFVhWyLVyU8Crv+YjZNC1WQZUbIYbMcGshY5Cx5O09vrOs8HVt0N6xN
         vCCgrexQ7SH8OtlbMoXtBpGEc7YUBP6KWq8QjAZJdQ3ivREA1wRgWXi2mbKW3Lg0s8pZ
         3GoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798584725; x=1799189525;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=shQF2plKHZZxamtKdNkliVfauPF77pUQESceMMMsyRA=;
        b=cFQ2Mn1F3M3Kf0Q4dwn9ov/Ydky+0+l1t8ESBWc9oUyVOaagcK7L0z1NvCjG+eMNqr
         kDwAe3bAh1PNvmni2CBZPqxI/mQ4tCSWLdcwWwTq6h/9Yx347wHqvePE6esGaUS7zJt4
         EH0J2TGtoyC3KeTkS+GUri3Z1QIjlk+65xjDY9vOzU2ZDUxPSOUwlTYKLEC6yvX/G+eq
         1N/jsFunBB62W9hXzlrJEr0PGDZnVrWrKpNSNuMuzJC8LZUi3a5BcFdRqNMQFHsRXJaW
         FuJxXdFwAlsHMn/2Qcfu04Uu1RxsB/mHamwZg2hWeqy8TlqMJN5TVxjEueAblhfQNJmN
         3EDg==
X-Forwarded-Encrypted: i=1; AL+hErFXqVB47FKIeg2ZO7/5aq5nYUv+T7g2atRlU8GCftpRgfpofAka0rq90WEyjjgey1kp6WEWRxcRS9P4ioIgPg==@lists.linux.dev
X-Gm-Message-State: AB4q+uG3kIvbFAPaX8rfiC3caEdj9veDU5v5WR2P3Xoeb9BcAaKoyhK4
	wh3KxKjOjXbotIQdg/OOkLy2Ivwh5hEnhDseQ07EJH3suXj3IjwDqw4X
X-Gm-Gg: AZFdTZcV34vdaxqh5C1KqNshTwmLIMacOc4vusnxtUOkoJiIVQUSi6F1j2BwNdHj1ie
	YONXnGIsaKSH3yWb3j4QQMWMe0WStwZSbOK2kflikGrKVDdtR0tl6Ko5D9HJteaZEJy2BX8eHJK
	J0AJ0yoTIRTRkChWyvuiP2rzd6kvObSDdKdGSIwhZs2Vw00vO+IC/hclIC5yCLUEg1zYi3C5TK7
	Cf4DrL5uG6fM1B5l0BMK5mQFwyoy8vbAa/nF1pUcqO9nY7Bvj6WQyYArrcVUp5IxYvBLLcp2WTo
	AlLhWzK3ZoqQ6NcJuEKAZuAhWr1HnD+UJZvcMSsqKsIwM0fQfQPz4ByxcRKhP4qI+/y90jehXIt
	sEwV3sCLRbwNB/juWmc2Brip6eT5LPeujXxxYJhKrYxK/xWXrOzsE0MQR/oN6AWl893ouCZfgAs
	Sg0RWzW5xr0JKNBS7kpo8zxhYyiDkUlWx8LBWBI8wBYLSCi6SOuwu3O54fBchhziYS93/OzUAQO
	DE1blLCBhItE9fAOhPN/AARxbJodJGC+Wvjvz3iKA2HuakC1RgxzyLeunLfdChioUBD1jcodG1o
	SwvXFOLACCieAUykUcdtmql2jdrsJXgZspjTROB54FS66TWYCpieBvLM3CbTukC1d3hfdl0aONd
	pEfAnkhpQHenm
X-Received: by 2002:a17:90b:5346:b0:3b0:a7b5:c044 with SMTP id 98e67ed59e1d1-3bbbaead3b1mr12266853a91.1.1798584725008;
        Tue, 29 Dec 2026 14:52:05 -0800 (PST)
Received: from anon-laptop ([2401:4900:8901:5abd:e8c9:f171:1951:c115])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb9190443dsm47483088a91.3.2026.12.29.14.51.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 14:52:04 -0800 (PST)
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
Subject: [PATCH v9 3/4] drm/virtio: release the suspended state on unbind
Date: Wed, 30 Dec 2026 04:21:38 +0530
Message-ID: <20261229225139.3461470-4-wahidzk0091@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261229225139.3461470-1-wahidzk0091@gmail.com>
References: <20261229225139.3461470-1-wahidzk0091@gmail.com>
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

Drop the state in virtio_gpu_remove().

Fixes: cad6a879a7fb ("drm/virtio: Freeze and restore hooks to support suspend and resume")
Cc: stable@vger.kernel.org
Signed-off-by: Wahid Khan <wahidzk0091@gmail.com>
---
 drivers/gpu/drm/virtio/virtgpu_drv.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/gpu/drm/virtio/virtgpu_drv.c b/drivers/gpu/drm/virtio/virtgpu_drv.c
index 196003a57a9..1eb8154be0b 100644
--- a/drivers/gpu/drm/virtio/virtgpu_drv.c
+++ b/drivers/gpu/drm/virtio/virtgpu_drv.c
@@ -142,6 +142,15 @@ static void virtio_gpu_remove(struct virtio_device *vdev)
 	if (drm_core_check_feature(dev, DRIVER_ATOMIC))
 		drm_atomic_helper_shutdown(dev);
 
+	/*
+	 * A failed resume leaves the state saved by suspend behind, which
+	 * holds a reference on the device.
+	 */
+	if (dev->mode_config.suspend_state) {
+		drm_atomic_commit_put(dev->mode_config.suspend_state);
+		dev->mode_config.suspend_state = NULL;
+	}
+
 	virtio_gpu_deinit(dev);
 	drm_dev_put(dev);
 }
-- 
2.56.1

