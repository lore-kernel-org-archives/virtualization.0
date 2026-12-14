Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797267172;
	b=VloPGcjjuFu9Li7Eq4Qpsb8YeEFu0RnHYzsD1m446t8yFoI+BJmcaXnZx7fy//CWjkWD
	 3HRbn8aRa+gRbRXRLl/XNXxLlocay8QQWliKyjI1kcxFjFmLs6W2wBatBuFCoZi+6ItXD
	 rmOWNwKVDBCLVRDkzzozKSJKRZkZ/TLuwjBUo0VpzYD9+84QlnUqIyOsipIx2rjNiU7wP
	 EMFiC8qujF261ZVYEvlcskWUkz+9NzkqH/WP8g7cfjhhOXH/uwZCH0HAxuqvqD2IfPOkc
	 22PQKzra5k3H44FKf72wX32DgXSo+tj2b/DDWPmWyf9kuprEkpp1H6buN2YUlRgUYJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797267172;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=DNI9vlTavFbDJZZWfSBw2dkPwN4YlDHlgVElVKoCm20=;
	b=Nd9zzaHavJAqUGXg2Xw8B2kqs6k6WoWmb9sX4fjmWkvxfNdH9bUHIuP1OokYiUsiBvd5
	 1NSCXKCTSfFi+vwZ3p9FB3bx208faXDkXFCKZSpRAzlVYisSb8ZEXP3NCRDUkTcs30Ths
	 EFJrjEL3NgpIwq2XmIjwg4hFrIHeMQoWQtPeO5Be/tSEIaJMEgUHr3+TQVFXfx7XH9ESz
	 RxDYVmZ1FS5Zy/U+hn+314T5afwTmm7po4+zWoZN03tfUvS62CClILNxNsl+Zl3HhTza3
	 qAFtBoymuGT53ydqw28yfweZ7vs1SP5nkgKVsr5jCyLKXT2E7RNj4Atd5dBmmTyMS0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="y0N/Kdmp";
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8557C606A327
	for <virtualization@lists.linux.dev>; Mon, 14 Dec 2026 16:52:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8557C606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y0N/Kdmp
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-48e47347279so2242283f8f.1
        for <virtualization@lists.linux.dev>; Mon, 14 Dec 2026 08:52:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797267171; x=1797871971; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DNI9vlTavFbDJZZWfSBw2dkPwN4YlDHlgVElVKoCm20=;
        b=y0N/KdmpByEXEjoWlhbZac6D3dB7Jy6WHAUJM8w638xh8VPseYdFs4sj4KmEnMFEff
         4fduKsn9o84/aQBqd7xUvAWhhz01Ht+mOcx4KFjHUkGcCcbIpmkC+arvJjbr/VBg86wS
         Y0vGlJEesyDM7GDr2DHFYlRmZ1uxhNRyneTFccxczqb8Nrp9age4bOYQ2V/gE1+yg8Ve
         U7wMpQjK0vo5L9WgYFdPLpDV4zA4v8UyG5b0ehq7cnenVP9Jicd1x+IXhlXLQS2B+V9M
         EOSNjf6g4qi+yiF1HQAsLs14a+YbsbcpikA/XdhUBg+m+AXjPo2U2G6gJhyPuAp0Qm/Y
         Jp0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797267171; x=1797871971;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=DNI9vlTavFbDJZZWfSBw2dkPwN4YlDHlgVElVKoCm20=;
        b=oL4NX9iFCNw1t4cdHssrFHgYJ6Ql5ssmpr8HuOgwGWmPX1EMfwYzTHC0MdxqnG7rE+
         w9WYJO8uRjz2kWCoQ7VZk3at+ublbySt0ucfOMQT08IUWfyljdX7lteynp0u/q8TaGWh
         mizOKedy4s+rd7AIN3bFPtAGMNYdsR+6ySdeeKjqWBUE2Ouo826Sl8n9jfFqqJWsd0F4
         L4w/PjGKKyGuNlFYVCu9rY7viNN6CZx4kXrVUTpgkAup8QcRrlTOtddIoL6j4D/e1rbM
         s6oWG/d+HqVTUYnDwiqboZDvTye0A+3JJcfPOJozefkC55feX22CE/woK19BLoJ6+t3M
         orzg==
X-Forwarded-Encrypted: i=1; AL+hErGbVc16hsPxC4VV8/SFBrW4lK0j8585Hjbk0haF6B/ST0/qnFoGBpvl6rVGmvNSsqc8wm7Tq51SdYQWAiHo6g==@lists.linux.dev
X-Gm-Message-State: APuU4Z9MJJCiCHdpP5Ujuub3oQtxvWUWokRvpXisG8MpbBGnNXT4KcTL
	cIsKulceietDjCgvrTp5jBwEjiDDuj+zuNdHjTZjVxxl94fkON7HQs+t
X-Gm-Gg: AZFdTZdzTWprhn1n4sM4oX4sFy+pn9baYIDFnWuPXR11bUDrEEPCAtrOfYwYpRea9B9
	lBg2gFz4jWiO0e23qo7h+B4ESNANqNE5p2cP0ic3Jt7VaSPSWnA1yRw5oPfN8zk63DLvfFdT2uU
	nUWTYOXopBW7rNnRJaYhR7wXtorMG0oOFVErmAm1VI/9Edy1rSETFbQSaG1JoGK20dMLyRSi7NF
	AnZ/9KrUziHUvMcethOhc5uwo1XokdghfrAW7cubt+j+t5k6bzqp7t1VwP2zYWA8XZvrE4GYcPC
	xJ2igQls4T2xaZ7WjPXC2N+GTccu3SDSac4WB3IrI+bHyFq5a1OzcqQriN3FN52WKfd13lQtHBr
	qCg7F9V7hxhCOSm7PGAhUxcc6WRY9X+UQldiyXbLdle6O7pC8TfIzlYojP17ctTQV0dEHAHvlYm
	05d14J4mE9+m0qGRq5QSiMJ5JYq7TwwBVZkwolblWjNv/a5wrt+41An3PVOr/kUWR2FXgB6lqI8
	/oVs6RxfjlKttHRYlmvXyp5r33vo8pAE5y9zbM1X25uOGT0H8Vg3m+LjFvsp/NoO3rSmR5WQDfT
	BmBDy5ZeeMz9clyfT0D4paStr87mUEQlUbr2k6YAv4Z1GT8ewH+9cen0OcBtZqXhVA2LJ0HpKan
	AHh0pbhM0kUQKRprWPtPggjTfBmoweiUcGJrhpg==
X-Received: by 2002:a05:600d:82e1:b0:4bb:ac7a:23f7 with SMTP id 5b1f17b1804b1-4bc368c580cmr125753235e9.26.1797267170865;
        Mon, 14 Dec 2026 08:52:50 -0800 (PST)
Received: from torre-GIGABYTE-B550-AORUS-ELITE-V2 (212.pool95-21-2.static.orange.es. [95.21.2.212])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897b559fsm10019185e9.13.2026.12.14.08.52.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 08:52:50 -0800 (PST)
From: =?UTF-8?q?=C3=93scar=20Meg=C3=ADa=20L=C3=B3pez?= <megia.oscar@gmail.com>
To: Dave Airlie <airlied@redhat.com>,
	Gerd Hoffmann <kraxel@redhat.com>
Cc: =?UTF-8?q?=C3=93scar=20Meg=C3=ADa=20L=C3=B3pez?= <megia.oscar@gmail.com>,
	virtualization@lists.linux.dev,
	spice-devel@lists.freedesktop.org,
	linux-kernel-mentees@lists.linux.dev
Subject: [PATCH 0/1] drm/qxl: ping the host from a delayed work while release fences are pending
Date: Mon, 14 Dec 2026 17:52:28 +0100
Message-ID: <20261214165241.150150-1-megia.oscar@gmail.com>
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

To test this patch, you must first apply the patch I created for a
previous qxl bug that prevents you from doing anything in the WM.

After fixing that bug, the system would freeze after a few seconds,
displaying the message:
"[TTM] Buffer eviction failed" approximately every 15 seconds.

I created this patch with the help of the AI Kimi Instant High.

Link: https://lore.kernel.org/virtualization/20261122151629.223013-1-megia.oscar@gmail.com/

Óscar Megía López (1):
  drm/qxl: ping the host from a delayed work while release fences are
    pending

 drivers/gpu/drm/qxl/qxl_drv.c     |  2 +
 drivers/gpu/drm/qxl/qxl_drv.h     |  4 ++
 drivers/gpu/drm/qxl/qxl_kms.c     |  6 +++
 drivers/gpu/drm/qxl/qxl_release.c | 61 +++++++++++++++++++++++++++++--
 4 files changed, 70 insertions(+), 3 deletions(-)

-- 
2.56.1

