Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798569785;
	b=kJdHO1jDKhnVLq/08XKUpe3KEh6xB9/SeBakRS+iF0Bls6YGFwvQe0ceD0dCePrILeqi
	 KCM2uhEd6OqfxqE2RPNleiHaFBHigvxvI5mMB2ZD3gN/8CRLVC+wUVbxewqDMfx8qY3mX
	 sd6iHWGYvd72oYp4h04h07NSvZ3Px6s0JLyja9lS+FRJUZZ8wyxBWLe6X3dPlQLnuBdXD
	 89IElmrOTvg0ZCYG8jJp1wE2UbzxV3E4GpWqtuSwG370rIYEQfnMB1wQeJClO/J4U07fz
	 7K4+w6YusLzc57VWV0d38WbJzZIlopJ8A9v2OnuAhLWTBbYvGNcItnpovBz9GCL7R9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798569785;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=v2A633SkHX3D+x9Mwx2b9jF5JFB8hHitNl8bhW4q050=;
	b=o9+nSvBXwzCv6csLPuCJ7WWT2Qf7va1n3gDgFb0esjuNkN4EDxwagsuMFVyany8+HavT
	 xNkLju9p3TqQK7qXaGmaQooC0A16UOVMGyELlbOP3O7OYwvYPS7quqXKEDyqyaQskSwEJ
	 8KClpFsHKhol6wbkdGcrdqQv57VDlzmIVR4iV3y8CWIaMIndQbAhCFEKuZojy96otDl0o
	 fAlswqF6mQC1QYEg6X2fPwyVmbMhxFO0Fo/34F0MmkjUwFQoyPio3awZwV8HTLI8RURnW
	 bgpYGue6bBBi5kHDFHhThJnn6dwLFmR7tx5UflWQVi4P1ktFg/a3tb3d5TBnnb9YXsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uod2VuGl;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B39C606A682
	for <virtualization@lists.linux.dev>; Tue, 29 Dec 2026 18:43:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B39C606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uod2VuGl
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso11667315eec.0
        for <virtualization@lists.linux.dev>; Tue, 29 Dec 2026 10:43:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798569784; x=1799174584; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v2A633SkHX3D+x9Mwx2b9jF5JFB8hHitNl8bhW4q050=;
        b=uod2VuGlMzjmp4X1OC+FWTmeLJAUwnG0DFJDGQ8sHrxZTBFlSrGYR6AU81VBKc8LH+
         jwJYYH+RP3xd0RwXEmhFS1JqdmMIKENuzHSs10Zjo61TUdeZgX2Z4s3GKOMD+efcm03G
         vT92uMrZcWtgFvTzXuG+KKet0IK2z89yzVEncZJreWjpNX+hjKmfq9k1WyffJa+yP0vz
         a6ZnqGU3DZSPJfY7wlLvSDjgNYIT8kxnKjGOYhASLjXbRou0m5inlLSt3Prt3Hj/ASMQ
         is9O0nwULF/QLKHbpyhQt5tL97AXzHrK2p+Pg8BsU/x7v182JNiI8H5p40+Xmj9Ccvsl
         z7CQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798569784; x=1799174584;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=v2A633SkHX3D+x9Mwx2b9jF5JFB8hHitNl8bhW4q050=;
        b=a3vyf0vXtAjhC+a8R11s8EwRL6/ctMoflQlgqFKsSyd3I9m7SJwW4B0a3HKe3kLes1
         v4qBGlvmTIfSVC1HVWskBv7yJnF9qCewGTExnoB/HTrCaE9HST2rr+8L7NNcPdygf28E
         JCWE6+eoWii++frLz/dHw1jws7TCp9ShQkOlbF0AKpISug+U21qCGfu1IxMniDbCsAQA
         XOZoruhfcPnKBnA5jvttl1ijbZWF+vX3g20uwloGpwBx7N8/vwbiYoHaMLFhABhQYBU8
         MBqhuWrdffEhPJOUrs9qumLivEWOl4XjlqMKeagbe+r6Zz+BdOXVqtjdSSu9l7bBf5q/
         FwUA==
X-Forwarded-Encrypted: i=1; AL+hErGF/zH3bJzSirOzQXG+NFvWaBgNFkX0xEhJOBdEF/4j8Esow8Xja1Y28FyYRZAPNI3tWEvw/nbfcPMWKQFk7w==@lists.linux.dev
X-Gm-Message-State: AB4q+uGqzk3drn0zVNJCyVkpAWd9aTTv/cr4jAP4hRuCrY8FhlgZAPBh
	nQafCXh28A4HIxRjOZh1o+5EFrnIkZTyMy+PyqJqRKlaAgsue4TYvaZi
X-Gm-Gg: AZFdTZcHy/y/97mq1tOCTFZQCOpp8Pqe1TsHpZMVOvnDAHWylOp5z8NnvCIXerPVNsL
	0YFRnERzTlILWH5xXHb5V1CJjd8kjqjlJIPlNiWA4tRWXaEPC13oU7nc4aVq9kVY4ya/s6bhOE7
	2bTj+eNFsiwQCrqm9t6oOYwBjq/PSTLekSr+H6UDcTllQMSHst/pUGOoNCMGJKxrBhpmLcCH3Vm
	jVOx3DGcsYaZR8os02xRsQbhrPGZesaqGTR1PtPtq/9zl534srj9ncBFqw32ff0PdpqEdYebJOw
	tA+FDMnq+POaBRV9K7M/3fowzT3XV93Ig0BUk2DSxVQ+7UA0/smWgoY1NSHbog0OMQwiUa5Z0iv
	/saBOyfyICkkCTpp4ynGMtPDz5XA+YSc1Iri2vpsKUmxZJnREZw4IW/qe6Vfm7VccXg9QNdkCiH
	lm6GVCEnM9JHXXbMqtF4K8Ipr0B1RJ3abWkQX9tySZf3AG8JLpFcW+W3cXcyzLZsIfvbpdZsenL
	po7roVwxvJLWKOxJS15pBjWHm2caiYBHgH3YwVfexnC0NZu0l5G4d+HYxhTRmfX0JSqJSvxo7BB
	hCeBWn4U4+YHurPkATqL+QM//MEs+Js92I9oL6h5xe8sRViS6MEVO00QT21gVfLU20mrzv0g3bj
	l1D76zmOam6RH
X-Received: by 2002:a05:7300:1913:b0:378:314:4042 with SMTP id 5a478bee46e88-38b27893b4fmr37570719eec.14.1798569784219;
        Tue, 29 Dec 2026 10:43:04 -0800 (PST)
Received: from anon-laptop ([2401:4900:8901:5abd:e8c9:f171:1951:c115])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d4f4535c9sm22381291eec.5.2026.12.29.10.42.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 10:43:03 -0800 (PST)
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
Subject: [PATCH v5 3/4] drm/virtio: release the suspended state on unbind
Date: Wed, 30 Dec 2026 00:12:36 +0530
Message-ID: <20261229184237.3310076-4-wahidzk0091@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261229184237.3310076-1-wahidzk0091@gmail.com>
References: <20261229184237.3310076-1-wahidzk0091@gmail.com>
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
it. The state holds a reference on the drm_device. If the resume fails
before that, unbinding the driver leaves the reference in place and the
drm_device is never released.

Drop the state in virtio_gpu_remove().

Fixes: cad6a879a7fb ("drm/virtio: Freeze and restore hooks to support suspend and resume")
Cc: stable@vger.kernel.org
Signed-off-by: Wahid Khan <wahidzk0091@gmail.com>
---
 drivers/gpu/drm/virtio/virtgpu_drv.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/gpu/drm/virtio/virtgpu_drv.c b/drivers/gpu/drm/virtio/virtgpu_drv.c
index 09b0d1bf5ba..969cfb0a7e5 100644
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

