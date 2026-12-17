Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797484220;
	b=De2NYbxO90v7NbT7UXcu2uckqVv/yxAY4m5aI9LDds00hg6ujhJBi/wmTviFmVVx+y9K
	 VKY4l3wcc/BaamHC0xecOpZgx7xPgRWUojkmBQ+/zRd3ArRfZAogCSKcLc6Manohws9QB
	 Y5UY4DgL0rcxD57g2iufJ0ETV3WQdyrDABGdH2Gtih9mTJ4ZAgOSSkVqcNxM/I4iaJgTQ
	 SqEBW2jR+M5JdXeb4E4XvX9bLI6Za6I1EcKFExYieMj4XiPwxNFbXDI9ub7wxiRLD7AVx
	 XRqxkPEpHO9c8jHzR5G+az5Fz1XXV7jytdgAjZKNPvLY8IkWoJrXl9MmpaQvVIWDfLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797484220;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=F7o4Q4b2cG6k1pmnsBoBdk0p9Fp6jbeA4zPira2NUQQ=;
	b=2dyH6QRK9Z9Ysg4ACCltMCWdx3zs8tt0lTel9lsrfgyXgcm2v6ET7PuOL8qbttCJ5Kaj
	 SiRNLXRjKNJHJfYafhH/VFqhXGB7iIt9lXjBD6L4AUI6P13Ldm+YL7EPLpqYH3ZLFZcvy
	 Q0tweubw7RxcCicJCfF9kvG+kZs5zJ47/12wI76lp/NlzzJMKmJPW9YL795oLa8Lt1xYq
	 kDuGglEB4twYNRB46s8nb2+rT0LVC7dwHJH5RIFYUWFgYQ4ycM1nk/Wb3AohFMWqDx4XP
	 ERMvjeDqYe3wYt/8mOXuLiP7REGYwfcCqLrA5NefDlZpWJE6bUYSSDT5TKO7xBA3REw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="u/EbOCFM";
	arc=none smtp.remote-ip=209.85.215.181
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com [209.85.215.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 002F4606A321
	for <virtualization@lists.linux.dev>; Thu, 17 Dec 2026 05:10:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 002F4606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u/EbOCFM
Received: by mail-pg1-f181.google.com with SMTP id 41be03b00d2f7-cd60c5da24cso241845a12.0
        for <virtualization@lists.linux.dev>; Wed, 16 Dec 2026 21:10:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797484219; x=1798089019; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=F7o4Q4b2cG6k1pmnsBoBdk0p9Fp6jbeA4zPira2NUQQ=;
        b=u/EbOCFMY8TkaW7GuDm5lJUjW1TvsAbsMP4NuuYlCmW/ln8AgDjXEVbKFC+JhgDYoc
         Lxud967NrnXjwjpIxczMDd17ZPVZbFfU6f5pqG5628NzsBxqOdLnfJVBcS3Q6vMgOMf2
         kX6aacHOy2gg0SASFGPSyACkyacNcp2ff4tILUf/rGxsFFOCplmchZ3eqBFveU2G6DtT
         qU8jpXHIDvE1xWsHTIi621G83mZckroZq/bgMjPLcLldYOSxliD0xaexlW/ZKi9CDEts
         C75VhsY8e8esFa+nI6DQbmCJ+SKtBvuPGVBASiCiuReDhAfAJMQhEb8CfqA1deP3Y31I
         f/nQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797484219; x=1798089019;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=F7o4Q4b2cG6k1pmnsBoBdk0p9Fp6jbeA4zPira2NUQQ=;
        b=UR3sjY9AN719ZT1YwXB+zqk1TWIQonig1idGBLBsosPy6fwycPmh4kpXq1tXuz406F
         bqgFKexI8VM3S2P4G8afZjF3Ke1yj6NK9JTHrCXl8jg9xRrV3jxN0Ddko6dVtJ9nQhJf
         b3lQPNsEmdzjSLd7/9JswucIaabKUXQDYWbv8KVUg4qiB8lexA9AJv9e7LcGsEteAAEl
         msINL4Rx31nehXy9q+TRcz+7287VXrwux4bOEUKcO0q9wuyTHDWT+0+7JIgnDd4NB3bh
         5yq8d6I943duY5O0FQ4+wYY/r1KrkQpl/a/RL//6KO/XVfP+rJwVBbk2ypND1JXWrJTq
         FqSQ==
X-Forwarded-Encrypted: i=1; AL+hErFx5jJyysoRtruHQpBrZVF7Z+Kkp3JkWumfm3sr8L2Ru0z+NwLcpicBowkN7fwMounpsdrWtFqJZXo32AGi5g==@lists.linux.dev
X-Gm-Message-State: AB4q+uHwGK4tST84/gt+ulQdN3P0CNm79n6jqBF0kXi2x9Qab28f9BCF
	hN6KErnB5Tg+if91LfxVEdtPDr0tDy+oyfKr20rGOJv5ZJ8/i2iAy5iHRhBC/Q==
X-Gm-Gg: AZFdTZcCVz6hfcQP7gYHHYuaCSIY5cO2DaUI8+SeVExpHBa1kYSv76WsDIhuvvrYbPl
	4pikCU1Eba+yE+Hh+mHZtJWOEBCbvdJoRKVRuDpBOEbyOzTJ44UQDP8QNWkTVx2K6syTrd/ScQl
	tVm8eYY2oDfWvvQeNkTiS/gA7pyyY/vVbLSKD7Po+VkqB/EdEbaAypATEh+vxdmHTbaMNAvG4P+
	zWso3uXHbx0GX5po40elkKFiIeEPku4SO+JXK4A9s1BA63/RVxb09Ya0H/kg3V8Z6DkUwX24kGB
	KB8m92rxGliwraP5hycZ3s6qlwxAZYwFxkE90sMCzi1Zi9Waczo6DrRKloiSqryw4yr+4pxC7xt
	x7+b70p0zl4grJvSYZ58CUnLPe7Ddk2lszps1egJF77VXwTK6XczFWfMIQKQyPrqE0pcui03OFJ
	gulstnWK59O5Dd7+n04PyYG68YLQnawHkmjE27E2T/LOpxrXDjITjEaWk5lGIFNo/5C4DlRvsYt
	Zk6oGcewIrQjUpwGkelmVqnjCEEbNuyjECQPrpe+pmRiiocIspPZGtFRfxzsRxfhZFzvrKJ7918
	pXifFne/fSD/rT5kXo2bMWlXn3f3nvBTsaOLlgw4/p6FVzDLIyMzEzQPnKG/zuwTQLo7I65UAEL
	1rMbfa4UPAgvw4bSdPUXyskXxIku+UJ1Ir1VDXFz2FJBruYJC5qr6sr/6sdnKMTUF6x3kFu39YX
	NxoEr8L7Szyl+QB5dUobn4khATq40bjZm+kImHXUDfNm/3enxSyNDy3LvNnXo=
X-Received: by 2002:a05:6a21:ed0d:b0:3e1:8890:8400 with SMTP id adf61e73a8af0-429e88a107fmr796851637.15.1797484219085;
        Wed, 16 Dec 2026 21:10:19 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3daf7899dsm4537359a12.17.2026.12.16.21.10.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 21:10:18 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: linux-gpio@vger.kernel.org
Cc: "Enrico Weigelt, metux IT consult" <info@metux.net>,
	Viresh Kumar <vireshk@kernel.org>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Kees Cook <kees@kernel.org>,
	"Gustavo A. R. Silva" <gustavoars@kernel.org>,
	virtualization@lists.linux.dev (open list:VIRTIO GPIO DRIVER),
	linux-hardening@vger.kernel.org (open list:KERNEL HARDENING (not covered by other areas):Keyword:\b__counted_by(_le|_be|_ptr)?\b),
	Viresh Kumar <viresh.kumar@linaro.org>
Subject: [PATCH v4] gpio: virtio: remove one devm_kzalloc_objs() call
Date: Wed, 16 Dec 2026 21:10:17 -0800
Message-ID: <20261217051017.841424-1-rosenp@gmail.com>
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
Content-Transfer-Encoding: 8bit

A flexible array member can be used to combine allocations.

Signed-off-by: Rosen Penev <rosenp@gmail.com>
Acked-by: Viresh Kumar <viresh.kumar@linaro.org>
---
 v4: use devm_kzalloc_flex()
 v3: add counting field for __counted_by.
 v2: add space in struct
 drivers/gpio/gpio-virtio.c | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/drivers/gpio/gpio-virtio.c b/drivers/gpio/gpio-virtio.c
index ff4b694db9da..436a2049a727 100644
--- a/drivers/gpio/gpio-virtio.c
+++ b/drivers/gpio/gpio-virtio.c
@@ -54,7 +54,6 @@ struct virtio_gpio {
 	struct virtio_device *vdev;
 	struct mutex lock; /* Protects virtqueue operation */
 	struct gpio_chip gc;
-	struct virtio_gpio_line *lines;
 	struct virtqueue *request_vq;
 
 	/* irq support */
@@ -62,6 +61,8 @@ struct virtio_gpio {
 	struct mutex irq_lock; /* Protects irq operation */
 	raw_spinlock_t eventq_lock; /* Protects queuing of the buffer */
 	struct vgpio_irq_line *irq_lines;
+
+	struct virtio_gpio_line lines[];
 };
 
 static int _virtio_gpio_req(struct virtio_gpio *vgpio, u16 type, u16 gpio,
@@ -550,10 +551,6 @@ static int virtio_gpio_probe(struct virtio_device *vdev)
 	u16 ngpio;
 	int ret, i;
 
-	vgpio = devm_kzalloc_obj(dev, *vgpio);
-	if (!vgpio)
-		return -ENOMEM;
-
 	/* Read configuration */
 	gpio_names_size =
 		virtio_cread32(vdev, offsetof(struct virtio_gpio_config,
@@ -565,8 +562,8 @@ static int virtio_gpio_probe(struct virtio_device *vdev)
 		return -EINVAL;
 	}
 
-	vgpio->lines = devm_kzalloc_objs(dev, *vgpio->lines, ngpio);
-	if (!vgpio->lines)
+	vgpio = devm_kzalloc_flex(dev, *vgpio, lines, ngpio);
+	if (!vgpio)
 		return -ENOMEM;
 
 	for (i = 0; i < ngpio; i++) {
-- 
2.56.1

