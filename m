Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797267139;
	b=ARrtviM9gEst2Fe22PPrDgwJjqampcli+0UEAZ771FmfT1zJGM2fw7FOg4b+abg3hJ24
	 SO6lhHjgOQGAeOBhxTKveCflymW8ZIuwTyFrbOZ1rMyTZIT1ZQ4UxiR2ATPmTqX0ZdKp2
	 n0jzzHY8ZWfL7WpMkEnSmtAl6OoQIO1KIpQAqiBOJDLoZE81hU9DZb29+xJKDgYgelX9l
	 K+0NOQxISaoMT+C6JDZSdfCIIybdl2/Noh++DHQYp0IbfW5Vl/ei6fbWP698z6StiVVuF
	 J4PSG6rKrkGjQkK3nrrFoWZzZMJ5AoOhNfzb9T7qfNh7ULUATh9KvS3AETYDbcI8WXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797267139;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=DNI9vlTavFbDJZZWfSBw2dkPwN4YlDHlgVElVKoCm20=;
	b=uloqgjsVVbM6kguZkmzy16yiGRMf5ck8rxd6YYu5ebYJeaWBiLMXvB25K+qiaqXfKjzY
	 sQIPiHEIL3ma7i/pDfKafldixAdBcuMPLYQDnYFnoIRG9H40IkJFg5h4km08khWmLWBsa
	 6Pwt9yOy0Qu/cKGmvVZy2sY5RqBLjYjwG8LWLmwPNS8e3/bRvbLTtw1hwbSVkrnLjQxvz
	 XZTBoUrCMygXZ72oWmw2QGaHEEXJ+pUe/prduG5nL88THGgYAi++vMmphlyDK1duzUlBY
	 RsQ9VImCqMaSPVmyeKxH6duBFOYGrA1HS0ewOLfGaL4MvXqc4tsLjN9ikRMUltWnrjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pW6ZFHf7;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B14C606A31D
	for <virtualization@lists.linux.dev>; Mon, 14 Dec 2026 16:52:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B14C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pW6ZFHf7
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bc2f602ac1so23339245e9.2
        for <virtualization@lists.linux.dev>; Mon, 14 Dec 2026 08:52:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797267138; x=1797871938; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DNI9vlTavFbDJZZWfSBw2dkPwN4YlDHlgVElVKoCm20=;
        b=pW6ZFHf7FjSH/sBDgdkpM9f4Lhh/j+0FzPydBBBkZBM3SEZD6+JodLCmTTl3UVVPhc
         2AZMAbzMPBKhx2Hv0eF3ZpuvMpu1c0batTp273RMkCY74lWtmy7Yf6SgeZlnNlwKvD1g
         tksPN9/jCd2Q1CGSDxGkgJb3pm9xMxaO7H34kDe0BeV0nxdQC96SJVrDBPSSxBDl/eyr
         ME7pBlqY6r4l41BS+cnCeWFgkLaGueWNCy46rmc4ljRE9ApsgpCkSSImthyVINSrX9/W
         wkMnui+xrT65dalxtiBWceLSFf+HHGirzkNIv9JQgPl5uuRkYSRPmZ+ScnE7xcIJjpw+
         enjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797267138; x=1797871938;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=DNI9vlTavFbDJZZWfSBw2dkPwN4YlDHlgVElVKoCm20=;
        b=VuiRexPzpHn3bchgA+p6Js4QfXwXus4mtHD2wFoa45JaDOi4Ex/V3Ccg8q7k3miHqD
         cyncq+JsMJ6S1X2dkSWxUmhbCXhlIp5KtFUmBi599YsoujNvtY8f4v6rvlRemGmPThup
         hK0D2jPZrwTHWByYVLPm8aBbfH9SLiuCldAjHTraIzOe8DWnnKfOHxCvvYSH3GT9EVvd
         NekJb8TgUGIzaut009hPH0FeylUWX1Hk6FJVjvPpE0Al+9GztzJ3YPAbIxZvaXtOuVGV
         ARvgyzb/7J9qbOAdIaQGiMXr8SMB9mL6Msirr/nWssScXkCQM+A36NHPUDqxVSPghty7
         5kAA==
X-Forwarded-Encrypted: i=1; AL+hErHay01NYHb25YX7iARqH2zSveF1GpmI8bVRBcEgJajs2whxiOvEb5Xix37+TFHBMyzvrwwhmDtheOLVFfmfgg==@lists.linux.dev
X-Gm-Message-State: APuU4Z9yrWmTnE4n2w5JoukxgZHxBme2hHvk/3dWV5fTmRoOie6/pg8v
	Ra59u/OcjoEwul9Qp+OrTUCNib5GyGLMEr0NtEzyeoNKxhgvpN8ToyeZk5a1iADP
X-Gm-Gg: AZFdTZcwExePmgRrN/3v+jD6y0N2rsCk/TGfIp7uIrqbp+YLx1JhCSAeYy3R3oasLSE
	4abuYWvr3r4BYKf5dciXOr9XM9zcyKlQj4znnYmYHH+Nd/7fs4NGvykYf+KJSXKkgWdfnTah5YT
	ANCEHXTNS2aFVl2EFpsKlxniWhg4OMkQGa4q+LngQFt4AjAbgRh1sTieJObPSD6Hwo20p7ctZhB
	AGRifkI2Fgel3mjRcpQy1hKcIrVLzWTqe24ZpTAwGfoe/smXqt8npxo4XJiNOivmsDjVxHQ/NyR
	XqdeDeFaEo0KuKFIg5Gc0uPc+CvL01miZfv8KixAzvXKYu/gG1i+joRwE8oTm9foiMIKVlF/IV2
	CBHXwbrwS55W+xoKPTF4n1AtezjiPM7fFEWWbvDYZfrmvna9uL1DBBjkaFIVoOHOoBok7+vGlKk
	AxKWTCzAPQNv9xbrHFOqRnHeNotTn0h2034SmzLyEXj3bnAuaJU2VWIzFXi4ltbj2nymOZdfsxt
	JjuzueNQBRaXhd690uoSfNcTHOk9wNZ/SJ/YMCYekUnM0ez6JxmY3z1CHlOsSt5nNBpuG41vPaB
	NM233TDee26i9e7uhkNHhDPkKrIdX4uQJIrODCvkOcS2Y8wZ3iD4QmqngrQX8nBD5T4VJFW+bnq
	rumRmT2czaJzDWiyXz45MCIjNvFbGz5uawjGDdWE9eZAWoz3T7wOmo09bizk=
X-Received: by 2002:a05:600c:b8d:b0:4bc:aa2:3079 with SMTP id 5b1f17b1804b1-4bc367893c8mr127776285e9.0.1797267137572;
        Mon, 14 Dec 2026 08:52:17 -0800 (PST)
Received: from torre-GIGABYTE-B550-AORUS-ELITE-V2 (212.pool95-21-2.static.orange.es. [95.21.2.212])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd89709b39sm10802595e9.3.2026.12.14.08.52.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 08:52:17 -0800 (PST)
From: =?UTF-8?q?=C3=93scar=20Meg=C3=ADa=20L=C3=B3pez?= <megia.oscar@gmail.com>
To: Dave Airlie <airlied@redhat.com>,
	Gerd Hoffmann <kraxel@redhat.com>
Cc: =?UTF-8?q?=C3=93scar=20Meg=C3=ADa=20L=C3=B3pez?= <megia.oscar@gmail.com>,
	virtualization@lists.linux.dev,
	spice-devel@lists.freedesktop.org,
	linux-kernel-mentees@lists.linux.dev
Subject: [PATCH 0/1] drm/qxl: ping the host from a delayed work while release fences are pending
Date: Mon, 14 Dec 2026 17:52:04 +0100
Message-ID: <20261214165210.150107-1-megia.oscar@gmail.com>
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

