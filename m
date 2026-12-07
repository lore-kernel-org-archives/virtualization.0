Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796623784;
	b=huIJ3XsuJlwNHvMMLnITT/NR5cNH39axDbkLpOSw6yM5YwRs4Lh9k0gtLwS1LAhIE12J
	 or5YIVYm1ep78j5VqLEdpH3vSd8rS11cRPq0ADYpeHk2brHlP7gM4hyg8DRKUmJwkJUfQ
	 ZNyNzCPdZGhbijFpvV0zvO3zYbX10aRfbyghwnUA1pzN1cq2pSKOgB4FIpL1/UuBd/JQH
	 jP2kyLBPEXGAEilSxgA9s09Iimi7mTqEXkhdp6QXcjTlx/R7BNlGXbu+8q/CktiGLPu4h
	 zwRbJPqWOyKPA2VSGJN5Dw/NtKFS2vUcLMTpJDGvdynfdkSmoGoavl2natN1Ip2PCYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796623784;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=AlCYvMIEhTKiQAigYh1uAwdlNp6aYMmgsydhraA+u2w=;
	b=JZvihgkUeEwqiLm02GtrkcWK2W8jd9uvOX1wXRZ5e5p8nQskzhivwhgiy/pXIznawgf7
	 jsNwsEUnCzIiXYBZqo4SAASRFnXZN0yOhnKWB50Lr4LBXrrT9TQ9d6z9sWVYBz+HnKhp0
	 Jbi/67nY6ML77MeinhfaWgZOnF7I/n/oSo0v5ZfJ0EyXGJZxlCTwEWgyD2wyxABuQPyZU
	 HhMDfwOABmp2eOIRl/8yQinT0RNI7ju7giawc9lTcbuSoqr7zLEzN70wljIe2GC6zocDq
	 IdL4LQ27C+FNxI5BP66iwn0bk6eqeErLCS2ilC8E1zimz28ZyOzzSMKdheZfTMlpFqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uLAf6Idj;
	arc=none smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60384606A31F
	for <virtualization@lists.linux.dev>; Mon,  7 Dec 2026 06:09:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60384606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uLAf6Idj
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8dfbecb6b2eso527128b3a.3
        for <virtualization@lists.linux.dev>; Sun, 06 Dec 2026 22:09:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796623783; x=1797228583; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=AlCYvMIEhTKiQAigYh1uAwdlNp6aYMmgsydhraA+u2w=;
        b=uLAf6IdjQp34nl3vC694KoF6BC9IonJmng+ckbzMCQMhtX42YAa1fX0gUSEeDf37os
         Ln/5kNfybqbDRUxzkJvadE1ohMeFevMickkVYVVb8P18FDjtxUBkZAQ5DKYbDNVl1I11
         hfQFORI53+8O0n1SVnVxxm76p1VFIEsHyjf92unmYxGqmo7RVbYnDb0AFoT8EeaNPM9h
         5+HskDIIYUBjs42Vsf/npaNFePbRujkLG1N1ac0xlNh0Q2+ue0VeqwZF+rCpn0/qOJqE
         Ya0IEBMAnoRTSBJHV5xPhFDohK6JQ3ntdL1fui0RkfooXoXqUFONz+3NYN3KhRUoXg7U
         xSSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796623783; x=1797228583;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AlCYvMIEhTKiQAigYh1uAwdlNp6aYMmgsydhraA+u2w=;
        b=0cphkrtxHbpn00pH407avp4a9s9seczalIUH4zkXYYwCyI7ouXK3Xd93uavWjz95MC
         XUyaf5ieOzguE9Uwb3uT5Fsg7lA32SzKgSFodCcGvcFGSHKe0hxmWqVEyUF3UxI7kaFb
         xISnPhJuKo4VnS5pmSnt5pgmdiXZjMtRIepSqOlWlA/bxKBqxgQGFwyi5UMz2ZCYiSaB
         z80jRa8VtE9NMjfDeX6ZUm/EMGMP068Nvkq8bOJlwHIf+r5n9kDahte9sUGurM64asfL
         l/mMenmzyrUq6gJZkDlni6l6j0VZfWfgv4V6Krnd055jKANqZqZPFsrA+OWm6xL8/OVo
         41iA==
X-Forwarded-Encrypted: i=1; AL+hErGhsv0mIvDu28I8IVDNMvEqAplHSp8KPmIihC4a27KhULoyb3XiWxv+WoqYyLmPU4qztqWgB+51HgchMhJ8JA==@lists.linux.dev
X-Gm-Message-State: APuU4Z98Hfb1YCN+xNHP1tzNYTjaNz8JZVOCx+++hsYVlfrShMpf4h0H
	oyM912+DkKBbdIpq/xhsoODx91dYPqm1ETQgmm/H51reO+jF3Qhg5JWJ
X-Gm-Gg: AZFdTZdmS/H04RDvFqto90JUTfXynlBGqrLumSM7MhjZU/F5SnQr3la6+UrAyWIdSeS
	Uu2jakLtQJEeGPIg3IZ7N7FtOukoYTolz7l0S0Sx2S89kc5iEKuHidYJpgewYyF7i6rCaXhL9u7
	ctLz/tqMM/FPvsMy1RE6RXZs1mT79kuttkx3DmgGTgK6Ke5UMnpJjotsL92zr1UTf6+wwZW9kZI
	ccTf8J2IlzQeIkOG1TC6//5suQRcT2+Mje3b+p6Foc7GJHFONIbiENRaJQhDvguvacwHD2TMZkk
	GLYCcFRMOs+WPpns/Iv4knROnQ5NorMYvWwguGYJNPZbUx8h26aD4Hqt20lG8FSIm6T8/C3ooHD
	CinkxRi1ihb8S8sUnBsnGFzvuZ2vess2PD9c/S5hnmwS4F4jP5IkTjfJUcZfdHah7yIC0I6DS7N
	s7Qlm9da6LmpnW6E0DiZfPPHsXiczVlEh9bqHQNNz3pv/glJS56hUaahDRSwI3QObjrDLGWWkDM
	Rtv+dRwFPDe5ZGVMrJ5kKxuCspTAQxo77lyjqNeoDB4oEgogkxRMcqmzL+vygDSwOCSgLiWuzqT
	Z8jV4Ncb8uoEge3W05L/eB2YcAamFx9ceCH62a4mbxMc09b2szg=
X-Received: by 2002:a05:6a00:448a:b0:88d:20ff:15c9 with SMTP id d2e1a72fcca58-8de2cd4495dmr8989263b3a.17.1796623783459;
        Sun, 06 Dec 2026 22:09:43 -0800 (PST)
Received: from localhost.localdomain ([210.3.201.132])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e1e8745081sm832923b3a.33.2026.12.06.22.09.40
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 06 Dec 2026 22:09:43 -0800 (PST)
From: Ruoyu Wang <ruoyuw560@gmail.com>
To: "Michael S . Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>
Cc: Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	Cornelia Huck <cohuck@redhat.com>,
	virtualization@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH] virtio_config: initialize destination before reading config space
Date: Mon,  7 Dec 2026 14:09:38 +0800
Message-Id: <20261207060938.38533-1-ruoyuw560@gmail.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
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

struct virtio_config_ops::get() returns void and cannot report a failed
config space read. Several transports return early without writing the
caller's buffer in that case, such as virtio_ccw_get_config() when DMA
allocation or channel I/O fails, vhost_user_get_config() when
VHOST_USER_PROTOCOL_F_CONFIG is not negotiated or the request fails, and
rproc_virtio_get() and mlxbf_tmfifo_virtio_get() on out-of-bounds
accesses.

virtio_cread(), virtio_cread_le() and virtio_cread{8,16,32,64}() read
into an uninitialized local variable and hand its value to the caller
regardless. virtio_cread_bytes() leaves the caller's buffer untouched,
and callers such as virtnet_probe() and virtio_fs_read_tag() pass it an
uninitialized stack array. Drivers can then act on indeterminate stack
data depending on CONFIG_INIT_STACK_ALL_*, for example triggering the
bounds BUG_ON() in virtio_blk's cache_type_show() when writeback holds
a stack value larger than 1.

Zero-initialize the scalar read variables and clear the destination
buffer in virtio_cread_bytes() before invoking ->get(), matching the
deterministic zero fallback already provided by vduse_vdpa_get_config().
Successful reads still overwrite the buffer, while failed reads no
longer expose stale stack contents.

This issue was found by a static analysis checker and confirmed by
manual source review.

Fixes: 0b90d0622ad2 ("virtio_config: introduce size-based accessors.")
Signed-off-by: Ruoyu Wang <ruoyuw560@gmail.com>
---
 include/linux/virtio_config.h | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/include/linux/virtio_config.h b/include/linux/virtio_config.h
index 69f84ea85..5401c2755 100644
--- a/include/linux/virtio_config.h
+++ b/include/linux/virtio_config.h
@@ -465,7 +465,7 @@ static inline __virtio64 cpu_to_virtio64(struct virtio_device *vdev, u64 val)
 /* Config space accessors. */
 #define virtio_cread(vdev, structname, member, ptr)			\
 	do {								\
-		typeof(((structname*)0)->member) virtio_cread_v;	\
+		typeof(((structname *)0)->member) virtio_cread_v = 0;	\
 									\
 		might_sleep();						\
 		/* Sanity check: must match the member's type */	\
@@ -529,7 +529,7 @@ static inline __virtio64 cpu_to_virtio64(struct virtio_device *vdev, u64 val)
 /* LE (e.g. modern) Config space accessors. */
 #define virtio_cread_le(vdev, structname, member, ptr)			\
 	do {								\
-		typeof(((structname*)0)->member) virtio_cread_v;	\
+		typeof(((structname *)0)->member) virtio_cread_v = 0;	\
 									\
 		might_sleep();						\
 		/* Sanity check: must match the member's type */	\
@@ -596,12 +596,13 @@ static inline void virtio_cread_bytes(struct virtio_device *vdev,
 				      unsigned int offset,
 				      void *buf, size_t len)
 {
+	memset(buf, 0, len);
 	__virtio_cread_many(vdev, offset, buf, len, 1);
 }
 
 static inline u8 virtio_cread8(struct virtio_device *vdev, unsigned int offset)
 {
-	u8 ret;
+	u8 ret = 0;
 
 	might_sleep();
 	vdev->config->get(vdev, offset, &ret, sizeof(ret));
@@ -618,7 +619,7 @@ static inline void virtio_cwrite8(struct virtio_device *vdev,
 static inline u16 virtio_cread16(struct virtio_device *vdev,
 				 unsigned int offset)
 {
-	__virtio16 ret;
+	__virtio16 ret = 0;
 
 	might_sleep();
 	vdev->config->get(vdev, offset, &ret, sizeof(ret));
@@ -638,7 +639,7 @@ static inline void virtio_cwrite16(struct virtio_device *vdev,
 static inline u32 virtio_cread32(struct virtio_device *vdev,
 				 unsigned int offset)
 {
-	__virtio32 ret;
+	__virtio32 ret = 0;
 
 	might_sleep();
 	vdev->config->get(vdev, offset, &ret, sizeof(ret));
@@ -658,7 +659,7 @@ static inline void virtio_cwrite32(struct virtio_device *vdev,
 static inline u64 virtio_cread64(struct virtio_device *vdev,
 				 unsigned int offset)
 {
-	__virtio64 ret;
+	__virtio64 ret = 0;
 
 	__virtio_cread_many(vdev, offset, &ret, 1, sizeof(ret));
 	return virtio64_to_cpu(vdev, ret);

base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
-- 
2.43.0

