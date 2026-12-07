Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796646926;
	b=5eq6cidRDje8fE/DDvA4Qh0JsVjX58I+8rbhgtJJA7ZEL9Xugj9BNjVIkM6V/NF7Ie1T
	 8BVCDmCXPQ3OUChJMgLEYQFt4k0LdwkR4hcYc005Ie9beKmoeW3mFM56mzEYWo254wDcD
	 0pSmShs0zp5z/iO1PqPtH7WokwtM3LFefbiyYTsSnjsY5vi8sg2YGBiVb0jotZkpct5XK
	 ysPPAeGUOCCn4ba0g8ccGaGr/5JCyeSlSOh3ZQ+eXHm2uH2V8Q0oChSQglhh0f9JjR+Ib
	 0qV6CrjtojJZoParN5N2B1P/RPQ4NfWtDZABRZHovIbFMWhgU/8xzw8c7nJbiXWtm/w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796646926;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=pdenO0/h2ipITawN37W/7wjSwiDpbAEq08xztmPVRBY=;
	b=IkEh2PZeEfFacYAUDKYA8IJ5usSET5LR0HmxOHD+CDXbq64PvPLIEF6uO2OC6WSqsS1G
	 nThd2Xt5JaTfqrxYibOWAFQG4r2cyfj+/Io3OiZ/EGde9n0IxpUdPhOyhB1/Nj54b3Gtn
	 XCY2aPlnR5Q34P4+4MRqquz5eKbsApeXiEfEa98ICRqo8Rj0/X3/ppFCq+OFMn1hoe8OP
	 wQQicRQTUPdmAuQqUtUDuxZBQhrVF6ybzBGo2NBc6lIuxoGthSE98UeFbzODUzDNgnqNR
	 wQVTYVhZ/jDNbMoZEgqTUOqW8T371ZnUbo5BLOp8Frn2J+Fr+R/Ds7PhVA3WTC0bWKQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SXs7RYjF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31534606A338;
	Mon,  7 Dec 2026 12:35:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SXs7RYjF
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796646925;
	b=ghlY0x8FQO/36o3PS8slP+J+dFL4P7O1Q73fW1KJzUpyGzO+e37S2Ynpmb8xj+3B7iJN
	 45Kv9mzhe0FWlVIWARE73QXjju8PYiyp3OUS9xX/qKXKqjhCGqGFEf2gDlw2TxcLpCqsb
	 x8uz+/+LowFJk+8Xinnkl0HISR2fVOfeLr/6Yytee9MKyumnkH+pjsijhColaLEqF6m5h
	 KGcdNDApmpVnIcgdO2FlhGoJ/kWnzYFeakEtg/T89lhYmCB5K30TvWMdGb4YlyMPjVjlV
	 5gWgFrWAK2S1oEihTTcKTkszTkd3dNaOoId0hg8jUbrS68hdh8g2vvhEOGltj/O7v0Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796646925;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=pdenO0/h2ipITawN37W/7wjSwiDpbAEq08xztmPVRBY=;
	b=muuWGV8N8bUpT7gGCH1muGa+NE6ME3Q817mwnoxsAA27mJa8txoxAousAdul8nZNh2Gt
	 weIqM0veKO1S3GEPIlwOo6vwLycFR+YpaeFwsEcCNACFUI7GrbZBhkqVMMmKWq6DgEIQX
	 FmcjvwZqJErLMp9+tvq1sG4IX7ZKdoGo+P9rAwnW2NruLZRpqZWMnGgJs3n033yzOc+ep
	 D3dkdud3LluPofCDXrkBA6Cn99gyJP5rIahUovnbaaxxdIpd2CbqmqH5+4qdu2+oV7jGR
	 cWFf3hrtZzV5o9AL0WRt3X7vNttrawJCcvATs2gHj/L46M6j1He6KsRbY2cO+KlmeFg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 70E701F00A1D;
	Mon,  7 Dec 2026 12:35:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796646925;
	bh=pdenO0/h2ipITawN37W/7wjSwiDpbAEq08xztmPVRBY=;
	h=From:To:Cc:Subject:Date:Reply-To;
	b=SXs7RYjFIrBiam5iDBIDs770vU461lskaIdsmZfrCZkJFHbJPdohI9li9WZTNxeRo
	 r8l0C+sb4+PV5KAi+4fYSdf+6AJBHaUe8LHnydScLig0+X60R5yOOQO7HA0ZkY04Wa
	 sFa8wWHqgUFS3PArHbz3uattVps7OzEXZX1XrVyoHYkb/dKdGql8phr93dsKfXO8vQ
	 MK6uuHqQdKzDM8tQVbXfCvptwvBap8k0/P1viwy1Dy83qeX0KcDF8Tivc/zg8B+l7L
	 mLFnpTMFQpKAHYTR+rhPDGj9Ot+cqyDnVnGJ0rpEjhYkbv6wa3bdB31FZTrsTBG4dg
	 k7v1Jf9mgijrQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0399450CD9;
	Mon,  7 Dec 2026 12:35:21 +0000 (UTC)
From: Bin Luo via B4 Relay <devnull+luob87709.gmail.com@kernel.org>
To: David Airlie <airlied@redhat.com>, Gerd Hoffmann <kraxel@redhat.com>, 
 Dmitry Osipenko <dmitry.osipenko@collabora.com>
Cc: Gurchetan Singh <gurchetansingh@chromium.org>, 
 Chia-I Wu <olvaffe@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Simona Vetter <simona@ffwll.ch>, dri-devel@lists.freedesktop.org, 
 virtualization@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: [PATCH v2 0/2] drm/virtio: fix teardown workqueue UAF and unplug
 BO leak
Date: Mon, 07 Dec 2026 20:35:19 +0800
Message-ID: <20261207123519.523-1-luob87709@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796646919; l=2188;
 i=luob87709@gmail.com; h=from:subject:message-id;
 bh=iYh4XJIFFvl7TrKYSFNsTiJFQ/PohJe9OlkhH+V0fn8=;
 b=TjGdA4Xt/GhbRQ5yJ/5KORxP4zkrba/hUaY3f9aHAUY0KD6/I7fKBN7Duw/85zHqB135DuwPS
 ncNEUVp8damC/UV9kypNMv4sSY4wn/hQGeOGkAe4JaV4HuDeQb7akvt
X-Developer-Key: i=luob87709@gmail.com; a=ed25519;
 pk=qac/JyfPpjPD91IsbcZY5AvHG2LdM5meIPeVzh4kuN0=
X-Endpoint-Received: by B4 Relay for luob87709@gmail.com/default with
 auth_id=1739
X-Original-From: Bin Luo <luob87709@gmail.com>
Reply-To: luob87709@gmail.com

This two-patch series fixes two device teardown and unplug bugs in the
virtio-gpu driver reproduced on v7.4-rc4 in QEMU KVM with KASAN,
Lockdep, and DEBUG_OBJECTS enabled:

1. Patch 1 fixes the teardown ordering in virtio_gpu_deinit(),
   virtio_gpu_init() error cleanup, and virtgpu_freeze():
   - Stop config_changed_work with disable_work_sync() before
     virtio_reset_device() so an in-flight config worker does not stall
     5s on resp_wq or access config space after reset, then reset the
     virtio device before stopping ctrlq.dequeue_work and
     cursorq.dequeue_work and flushing obj_free_work.
   - In virtgpu_freeze(), flush ctrlq.dequeue_work and obj_free_work
     and drain ctrlq/cursorq before virtio_reset_device() so
     obj_free_work never runs against a reset device.
   - Manage vgdev->obj_restore_lock with drmm_mutex_init() and guard
     virtio_gpu_notify() with drm_dev_enter()/drm_dev_exit().

2. Patch 2 fixes a GEM object array reference leak on control-queue
   submission failure paths in virtio_gpu_queue_ctrl_sgs() and
   virtio_gpu_queue_fenced_ctrl_buffer() when the device is unplugged
   or vmalloc_to_sgt() fails, eliminating the resulting
   "Memory manager not clean during takedown" warning in
   drm_mm_takedown().

Changes in v2:
- Patch 1: Move disable_work_sync(&vgdev->config_changed_work) before
  virtio_reset_device() in virtio_gpu_deinit() and err_reset_device.
- Patch 1: In virtgpu_freeze(), flush ctrlq.dequeue_work and
  obj_free_work and re-drain ctrlq before virtio_reset_device() instead
  of flushing obj_free_work after device reset.
- Patch 1: Add missing Fixes tags (54a970048296, cad6a879a7fb,
  377939b713ca).
- Patch 2: Add missing Fixes tag (a46991b334f6).

Bin Luo (2):
  drm/virtio: fix teardown ordering of workqueues and device reset
  drm/virtio: release vbuf->objs on control queue submission failure

 drivers/gpu/drm/virtio/virtgpu_drv.c | 21 +++++++++++++++++++--
 drivers/gpu/drm/virtio/virtgpu_kms.c | 20 ++++++++++++++------
 drivers/gpu/drm/virtio/virtgpu_vq.c  | 28 ++++++++++++++++++++++------
 3 files changed, 55 insertions(+), 14 deletions(-)

-- 
2.43.0



