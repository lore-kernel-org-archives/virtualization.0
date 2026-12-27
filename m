Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798394628;
	b=Wi9xUMSeaLmdRlIp6nb0lS1x3NNOFpp3X95nGejSBO+IaiFp8ZvmVgIXHc/Xis0NgV7t
	 liSz3fZ2doT8HdSTJhiUexdZk1qL3wdL9qL0r9pryGaqQDWJXkt/VqICUItiSEbgCYLMz
	 YHtziXMVvYonnBFAbbSz3e2Zd52KOI2hzWJhPxEL4hmDnGszKzKWg+YgU3whumNqqgXVU
	 kioEA7UCQcEy88i5BW+LXbW59pYGYU9eOczx4tBRacdFTZ46gT0OlS0YltKE5Mk8Hgwk9
	 ktnojg0/uKMO1hVaY2nKmNzKM1OiN7mGkjnEVRTuGjJS2skase33qOBZjUfrypa28sQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798394628;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=t0otcEPM/oiatDkGZdR9tUbo2wxJE9Vnf20bYJ9WvfA=;
	b=viLX8lLcLrObW4M7hXZU1sh3Wqp5YW2lyhiR7Viv6V/w35rOB8vKQyW2o1NSHU9AQR3w
	 YmGhEn7kJggZxIi7UYITZmnSfLkS0CvsxfvmTDv0VKu/7ayoctZp13DkJ5XU9xt4x0pWe
	 6w19iQUNi99BpnKr1QR8Kk4wTGYV5WtanKdkp6gXOFihJe3Tu/SvC+D2dvwTmeDyG5O94
	 X3u19ZuwL7Gp5Yw5r82nSA8rALU/0LTni1f+BtWFgY7j07wvuz7EKXAWJmiZeRCJNSid7
	 k0cpPFm8UofOUjp2b3ILDqCFTdFpYd1wkK5NUKlirhDLNl7xFDEA7t04YWEWITnPcgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cfbb7mpQ;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5DA8606A31F
	for <virtualization@lists.linux.dev>; Sun, 27 Dec 2026 18:03:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5DA8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cfbb7mpQ
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bcb9d0f8c0so33742225e9.0
        for <virtualization@lists.linux.dev>; Sun, 27 Dec 2026 10:03:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798394626; x=1798999426; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=t0otcEPM/oiatDkGZdR9tUbo2wxJE9Vnf20bYJ9WvfA=;
        b=cfbb7mpQxAvpt89FFdhrjqZYwzae4Uez65DPm4eTgrBd2XjkfwgIhoP5K5pJlL4087
         5gl9AUNK0USEw8JXunhXm1cdzfAXthx6Iuw7wKxZ+keExJ3sDmKULPQDKq526yDu9JjP
         dGFiDcQIzNpLimDVl3rqmZRvs8gfE6e/svQJKZ2fHbaA5W4k24BrEfbZj9zXghRnLVXQ
         /4UTEi4iqVGIvmv3yWkHhFwqaP1GbtbbjICi/rZQ5oKMW/f3MYlExQFjzd5XT93KkN2f
         FSnXTRT+b0g1asDEkSkuo6VEXJwMah6l7UaUY3H92czKMNxqObOcQZ1BwpXM6y4dWn1R
         ZrRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798394626; x=1798999426;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=t0otcEPM/oiatDkGZdR9tUbo2wxJE9Vnf20bYJ9WvfA=;
        b=XgoKUe26/d3MDyybJxUnaHHvx/hTCTVQTcDNcTRt8sfC4NJkAuAv1JoWHyMLLoTJV7
         +DnbfYOXvYFX9+DENwhiGTCGzwkAfKOeikl/0VKrrBrK8Z8cCIqzFnZERPBOtKSilUa7
         cNJM/pv87oN8qJWJi0owv9/1APlP9MmSgspnzmpKDoNDpCjk+W3gez6g6CSNWDkD0WZL
         OgutwpCRD4SAhJqmZ0V+Ty5fNwwpZkKMKeejnWCtPwh2Xa8MfiwYTEkV2Lkl0Avc0PVx
         sF7sA7ZeNTYnp9AShHaDiaQaMrKBhz5DBwf2NkFhCNg6dD+1FpdnLav2Hrvd3GSO7pBW
         25Dw==
X-Forwarded-Encrypted: i=1; AL+hErGlaTRABd+PzTz0s30wfTIIS7Xh+bovRLV00G9GaidWYFvw6cWcm/HUQe73BgSszQCDqFvnpxq0DeNonJSRwQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uGb2XgjiiESXFsI+6o7Vm754z0H5tKEID4D3N0DDunjtVyIvcHY
	KssQJow6rz+l7D38vr9fVEtQf4nVe24MENAXFTrdNp8bGYf8R6jnGh69
X-Gm-Gg: AZFdTZeHnRy7ydemVvni4McZ4u9cHZ5RrdpgjOJj8bKxtisboy3TfY2eE9E1xHqzm9V
	tc6sj7BY8WfFwtTraRif2QzAbRsna8EzxeRL2XsrkO8J9HiMe1XUZeIJpPp4E9taXscUH6wXGkR
	iBzIPEs9HzprzIpxyfc1GjjXQ5awifluRaW/BcGsUkA7Wy4Yof1evbN9QDPelPSqdrGlWbQGWdm
	yo5N1VRPE234UVQ73QhEwOWbYuXPpQ/gcz+RxvhQiJuXuNP1yKWfv52fAoQYwDqLz6a+nh6FLFB
	XF+oLluzGgGs2vYscnqDkN4r71SaZ9AMzY5i2kZjgsDSNf5bSkeU/QVbzmgRVFCUvqN8W4CcpgA
	6bv8pkWhLHlPYBttc9T8e0bxuwNo4RvvKu7KInRdrPQb8t+/bFvz7uyFyHTX8PHEohCThnem0wy
	YW13PMPnpmrNtRnudb7JwEMnTxz4F9RIJe7ewmnUU/dUCj40dFVEsmpB5DqAmyH5N5K33+HbPC7
	kPZ2ACNu3PDyfdlDQx3TXg5QDxawavMH64XlAcF4140+SnKXCXD4jA5XEm1jff7SiiM6n+prRRR
	g7xl04WhWRSEsbfs3NVCBszDn57j/P7xnDlEvAG27tNFeDYI
X-Received: by 2002:a05:600c:6995:b0:4bd:a1a5:4503 with SMTP id 5b1f17b1804b1-4bdcf80943bmr280735095e9.0.1798394625959;
        Sun, 27 Dec 2026 10:03:45 -0800 (PST)
Received: from fedora ([2a0e:424:1894:0:1f95:4ca9:4558:4644])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdcebd9c2csm353897325e9.2.2026.12.27.10.03.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 10:03:45 -0800 (PST)
From: Alessio Maroni <alessiomaroni0@gmail.com>
To: yury.norov@gmail.com,
	akpm@linux-foundation.org,
	david@kernel.org,
	mst@redhat.com,
	jasowang@redhat.com,
	eperezma@redhat.com
Cc: linux-kernel@vger.kernel.org,
	virtualization@lists.linux.dev,
	Alessio Maroni <alessiomaroni0@gmail.com>
Subject: [PATCH v6 0/2] bitmap: add bitmap_empty_from() and bitmap_full_from()
Date: Sun, 27 Dec 2026 19:03:42 +0100
Message-ID: <20261227180344.65232-1-alessiomaroni0@gmail.com>
X-Mailer: git-send-email 2.98.0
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

Add bitmap_empty_from() and bitmap_full_from() to check whether all
bits in a bitmap region are clear or set. Use these helpers in
virtio-mem to replace open-coded bit-search checks.

Changes in v6:
- Route start >= end through the find-bit helpers.
- Remove tests for empty intervals.

Alessio Maroni (2):
  bitmap: add bitmap_empty_from() and bitmap_full_from()
  virtio-mem: use bitmap_empty_from() and bitmap_full_from()

 drivers/virtio/virtio_mem.c | 11 +----
 include/linux/bitmap.h      | 39 ++++++++++++++++
 lib/test_bitmap.c           | 92 +++++++++++++++++++++++++++++++++++++
 3 files changed, 133 insertions(+), 9 deletions(-)

-- 
2.98.0

