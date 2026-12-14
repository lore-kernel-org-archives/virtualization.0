Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797245544;
	b=jXHrQs8EMlJxkg7d4WDivwy/1w0A6Dmh7u3DLAX3bxPbmyNvj4XHISngx4eGRZL/PZvT
	 TJY0nSu7eOoCVBcYEAUto3YZZSrow+vY4pBhX9y0xkTsi5YVhcg7KeoUXRulRNTDjaKWr
	 FPjFpaafVCw/oWmPRwafJJ6mJ4rHf64G5miZ4OFWjKakXUcdwozI78suR208qqi1k9x8x
	 KKgHk2IXoQCv4MEWbDK35W6t23Yf7gOVUw0QW+ZJJFNMxJpowE3xzfBl6omwIu101oBUt
	 8kmcqA6FM1TtWtVJZHstNsmM+D9aSmQpsdhpm4+Uh8Ve6s2AazeE/bN9/2ffU86/rCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797245544;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=grlEmUNNOm5Z5g7jCzLLYhlDjWV+0AigwsutBWolM4I=;
	b=s89XkpfMJDUMWug12IySOQvGSvn5sNrrbPbGOMWA4i5WGjCOA0u7Z+ay7NzBUi5TtocZ
	 xw6vqqllWvbGBKAGIwPvEol11582uWO+wu3vOglsUs1Fir5MnyNLGSanDMVpzNOkt5YWp
	 U7tHAxLVCdY2UXkAIOQjzlvHks6TbGYLzbuyiAgelqQXa2lThGZJPJQ3LxkDfuJF9r7a3
	 0yyM7IceTES08lm890AFfBQYQj3NJvi5fGeywE/zs8DIs8hRr0CHx3+3NnwLErC5b5yYm
	 vFsfQJKYwG/7joR6saJKUSBonMYVHY5+k8P0ukZeukFqCdFv6LXhBS/VJ61a/W0YWKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FWf8kwHv;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24C9E606A31D
	for <virtualization@lists.linux.dev>; Mon, 14 Dec 2026 10:52:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24C9E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FWf8kwHv
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-492690dd5daso2415624f8f.1
        for <virtualization@lists.linux.dev>; Mon, 14 Dec 2026 02:52:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797245542; x=1797850342; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=grlEmUNNOm5Z5g7jCzLLYhlDjWV+0AigwsutBWolM4I=;
        b=FWf8kwHvBcT/idn7G+hHGe0IQxLZWEZL6BLUGtWYjUfNPa/xWuqbYHeXMZk6ajdYgh
         JAJ/AVat59uozPROFxxavD9POf0i4C3/3ViVQK6mAz4yNuChohEkljdeVXhnYMgTgy0/
         /cxXvmA05VhwTO70zoiioyS1K9uRkC1OgbVW/sMuk+SHI8XI/P7yuMmqIorriy8JVXqQ
         PUUOcU6RbwbBXauZcDiHOGr0whg0qdQbodmHH3+AeAaMIWv8NvvzGv3sW7cN48cxR8Gq
         S1ajjZGbCIL0rxHB+y1mwELo0FY1BgB7IyJOPFnlYxKDqRU2KKA2lARHaG5HKN6OSONr
         Qh/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797245542; x=1797850342;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=grlEmUNNOm5Z5g7jCzLLYhlDjWV+0AigwsutBWolM4I=;
        b=QGvFtpf7SnrpNFd7lU21qleSb+r/7KvVNwwiaD3y6Vo24tzyTAjthDU8R2+whe2Duh
         X4p7pP8g6qbbFqiqvbHrl/VLew8xLdV4IGydhTkRT2jPf0jS56ehxkNupxNabYhGOwY/
         UtliVw/bbtlriKVVjFZzKK7YiCY4ZhmNotb2L2phhkerdN59ezu+b0NxXF2TolfOwJX1
         sfRpVq9A2tQA242OIlM3IpLNoKPtu95Nh9vvPDHgayFXll8zwKh8af1TCAsQYkAeipZT
         sz/tYsYr8MJBjGeJH+oMMFQRYdCBjzq+JWcU3GHbdLLdGbqrjGs+pCqtb/hFtxchn0R9
         EYJQ==
X-Forwarded-Encrypted: i=1; AL+hErEjdsoGL+WucwepQ1Rn6PNxEgvSYDLYHZmSmqVWtDbxWh5vhWsz6SeFWoBcV/KOZ0yljvrzoAU16kOKd+V2pg==@lists.linux.dev
X-Gm-Message-State: AB4q+uE7liLx8AGRuIQpF+qjVlv0oG8LzBVo7fEW8AHcMLV0hxbDDWWM
	VvUd7lvDU6DtR6IY2jG1SIzA5lhj6rL/RjQsDik/BahfUMrFpcy+TNm7t7wgk4PA
X-Gm-Gg: AZFdTZcUb0EFW15V/1nuhDu12lUrac8LsitYqfaOKWo3ynU0SJqQ7EF8tv6dKurdZms
	hdR+4mtrriAIAMRldivyRHvhmeQtdxYULwf46gCFjTHr1WGHdHvN3EY2e0yVGiHXv2KhBq0EWz1
	aWzPtW2pyTd7rLhvAxddrzg5jaHToIYRiU1g+RFEC7EjCY6V/L+x1v20wNu/lTdAKECVdBAC97v
	h985b6xIDs6NZA2tg9vK2l0u0kauoQLYkR5X3AK8Ajfo1AyD4cXohv0mEHzFzGZB05cWi2BqbxH
	u5k31oLNCGPzdTXD3zbRHRw1/RVcbZHEiN7B5QTZH5jU4v1DTIv178O4mcvby/Yc5IHijn1ahyG
	hwQY/dCDThqyR7GnMRXfK/nKj9ZpibyhbY1l96eKVUsrrU9b1YC6RPAma4LWaNf5qk6mPqx1ri7
	V5NIli8XIn1jopz6MHxcY55ND3S1DamldsUu/+zh6ntBIfVtVafei307pel1Upe7L/yFyow3SuK
	yqj0YywaoPi3kQncxyALZbpnV7opVJNFRDO7VoNfnDHJO5jgv7xqi+X+f9CqYdQvIVqIXGxqI9z
	lxy1xwLFwVw9MSdfjXLmA1mPoh6IVOcQ7fvD02puBonpRaaNC82GTL8AqeJXaBiY44IQo02o8IA
	XTEwkqSNlKfRlCaBWdu0SUOafNP2bJKwPcJKkYA==
X-Received: by 2002:a05:6000:4304:b0:4cb:c4a9:d4ba with SMTP id ffacd0b85a97d-4e55532f296mr10036388f8f.2.1797245542269;
        Mon, 14 Dec 2026 02:52:22 -0800 (PST)
Received: from torre-GIGABYTE-B550-AORUS-ELITE-V2 (212.pool95-21-2.static.orange.es. [95.21.2.212])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c209425sm9294925f8f.10.2026.12.14.02.52.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 02:52:21 -0800 (PST)
From: =?UTF-8?q?=C3=93scar=20Meg=C3=ADa=20L=C3=B3pez?= <megia.oscar@gmail.com>
To: Dave Airlie <airlied@redhat.com>,
	Gerd Hoffmann <kraxel@redhat.com>
Cc: =?UTF-8?q?=C3=93scar=20Meg=C3=ADa=20L=C3=B3pez?= <megia.oscar@gmail.com>,
	virtualization@lists.linux.dev,
	spice-devel@lists.freedesktop.org,
	linux-kernel-mentees@lists.linux.dev
Subject: [PATCH v2] drm qxl increase qdev->release_count is missing
Date: Mon, 14 Dec 2026 11:52:03 +0100
Message-ID: <20261214105217.86899-1-megia.oscar@gmail.com>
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

Fixes: 5f6c871fe919 ("drm/qxl: properly free qxl releases")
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

