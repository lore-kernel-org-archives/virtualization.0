Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796834058;
	b=CDKx6yvAPC7fB0aoBU9rmknLcEPPWqwq1uYF2bgqBK/ptFORTpjs5zQTZLmW0d8Z3vlB
	 XgHgn0iEKUOrkvmlS7F9f7UOkDpqFf1fj7cf67GXNu+iQC/GuYcVS01T9sjEpwtvf3oN2
	 FNqiiswBwmmy4kKoDfFse9Bv+eTDjifuWujZZwNmAQl4Dmi9Nqoakg9VazoO8FifyHRZ5
	 heDG1eQJMF7ryoSwBVMIDvbnoNYc0BywbilfIdUq2aA3/J4yE+syEVXndzkAzSPSHtVk5
	 3AzL+F5q7mddm4AxI6hHrKZuQhu7r3SOOSnB/G2uypR18Ek4mGU+1cuj3t0jOFh3rhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796834058;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=lv0B0kzWojVShZklQ0ixHTmJqDC8x3jyMFKHbPV10Tw=;
	b=olFKyWde7KlJvUUyS24WMk/fh8sRMx5vMpJyw3cRHHBRVn03AiV+1w8gQOESaMjqdFIT
	 MnfjJigVgdN2CgSji92fnRChrYUFni78i1r5FJqn2m5fCAKzz8JvZ3eDKgOv6LVemVGpo
	 TD5HNLckazHb0b4TyIhTNYy1PCiR7mhi2df9an5YQrqSJCuvM48OG/C0m1epWTsj8onog
	 8IypY4XRVlrVQGFuBGNe1NQ3T7GEJqApOamqd9+ldT8a6n86EzK2s6exIvTebPzM8s5ZI
	 B6FFSLs6dy9nnroa8YF8tf4Qd6skqxcmonfFZ1eaS9FxXTxSRIJTrr43D4FV3Q/XfIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=pzWVvgg5;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADB74606A31D
	for <virtualization@lists.linux.dev>; Wed,  9 Dec 2026 16:34:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADB74606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=pzWVvgg5
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bb64c99d2fso10050025e9.3
        for <virtualization@lists.linux.dev>; Wed, 09 Dec 2026 08:34:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796834055; x=1797438855; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=lv0B0kzWojVShZklQ0ixHTmJqDC8x3jyMFKHbPV10Tw=;
        b=pzWVvgg54Fy8N+smlSh7WNrn3VPMfmxHxBj5v0nemfDIs9sshZzZ5/HsIFEUR3htlD
         nHx5FY2UVvUC0aJ3ap6EbfLJoqmT4W6PDZuKEDc51i8384QdUqTkk2bjhCZPIshN3Kqw
         b9iurhNOIQwbM9nO/XISB3hEzDe6QTNIfT1yV4st18b+yRnkUA2QaSNOWxxMCDgwf4br
         v5ya+wCxBpuyxq0v0x5w2IRhYSTn6mim6ONF2vMQnbL5oTUuFU4xhYEJIhZpM5v9raw/
         iNvUiY1eOrKBRRbzm5I+OQB56QHQ5wjA4YZnhmJz8JsoW+L+u+Ald4aPFoPGIlgk/H25
         kC3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796834055; x=1797438855;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lv0B0kzWojVShZklQ0ixHTmJqDC8x3jyMFKHbPV10Tw=;
        b=W4q/Wmo+SQrE3EJeZrJVEZC0/l5wcHIf0EyYA6RS474qhNr2Spnn/xKJ1ZBFnOgDK/
         t26cqX8Xxbk5DmDKY3eb/XiRwJ3d0Ub3Y/j2eSrOpGD441aWOtVrr6PevUF2qf/ZUwmD
         WwNuuqjJkVsLGLvRn3WGSfKf8YvDRzW5k4LSgzoaUmFc0PTq00hhDWNhNSUWt8UxrK53
         jJBifG3NrBtbvcRNjOvUSP2TGU9aWlHz32jUKson25tq/IkwnSEj65vdB/z5iXUVRG5y
         rJkrdT1+1YBxlxJlSBtw6r9SJ7aOdPQf7WVFfNO7kwJx1P5ui8Bewc8Fc205JrbR6D4+
         Vy+g==
X-Forwarded-Encrypted: i=1; AL+hErF1j3k5yRzdOq67QW3pKIdg9sSkEuWk1xip6bCAoEP4RNMW5Vz7AmvRfagL0in9rxQQqqPOKKsSDAiZePD/AA==@lists.linux.dev
X-Gm-Message-State: APuU4Z/0NEHZHx2mE9KsOm1Nxi6VszhjhgWCF7/tsRt/vpDzv9Ym3Fus
	W4skNwGsK3kfJc+75TqitmYjTO/JBtHjte0wTxnF/ueVqxNPXb8qTTPNST6KuEIJZPM=
X-Gm-Gg: AZFdTZdW1V2q3cNnJYJq8+M6EcWB35GrAtxaMszyvtLE2rpYkX2lJlsDA4iQtvg+eEU
	jpL/dmQJI67Jflt+03iy3D03gwfzks/G88PqV0te2S7JEbpXWdr1Afv+gJ7+Z3x0sAyoXN8N2qv
	nrEQXjIN+gnQIEGWz1nEGskigGoRaS3nYNK1GrCNM78l8AXu6mRw31DsFhP0gPfyFseH8eGj3Og
	+JA2g4rNyeHw5aHlKQGhQR+uniuPwcrvu+JgQCU68OmNC6Dhl/UOH7/SVMOpKlgRkFDPPXnXzEk
	qfjRHnRZslcOilWfgkN+9R4jSMyB0doiwFV3FlUzgJGFDrxsm0u6+EneOypY+UWTwbjp94An7Wi
	FqHhPTyz1lkW6NAnyiWuIdgVv3nLdsf5jy/ci0FtdZv+3g5iVKMEHatRj5mVCw3WGmerF6mpfsC
	u1TvbX3WmJiYojooNitw8qItzMfH8jdftiAPXdMpnBjZ7pg5J6T3AjbiRk2n/yFssTMQaejajgt
	wv/aOtGDsqyfOlVWAOrgr/mKNZ3SbMemyplcacFL+elg47lXS7DRX10HqoX4bqlFrKI3xR8AvnV
	mNT57ivk632lWsE7/0El2OnfDlW817QvDZy3Bt6QpDGAotg=
X-Received: by 2002:a05:600c:4e55:b0:4b8:4af2:88b3 with SMTP id 5b1f17b1804b1-4bc0ed3d200mr64819195e9.22.1796834054876;
        Wed, 09 Dec 2026 08:34:14 -0800 (PST)
Received: from localhost.localdomain ([2a01:e0a:1264:e140:4d18:9bd3:e16:ab6f])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e029c80c54sm7866027f8f.46.2026.12.09.08.34.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 08:34:14 -0800 (PST)
From: Jean-Michel Hautbois <jmhautbois@baylibre.com>
To: Gonglei <arei.gonglei@huawei.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>
Cc: Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	"David S. Miller" <davem@davemloft.net>,
	lei he <helei.sig11@bytedance.com>,
	zhenwei pi <pizhenwei@bytedance.com>,
	virtualization@lists.linux.dev,
	linux-crypto@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jean-Michel Hautbois <jmhautbois@baylibre.com>,
	stable@vger.kernel.org
Subject: [PATCH] crypto: virtio - restore the IV of a request the virtqueue refused
Date: Wed,  9 Dec 2026 17:34:00 +0100
Message-ID: <20261209163359.601162-2-jmhautbois@baylibre.com>
X-Mailer: git-send-email 2.47.3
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

__virtio_crypto_skcipher_do_req() replaces req->iv with the output IV of
a decryption, its last ciphertext block, before queueing the request.
When the virtqueue is full, crypto_engine retries the request (-ENOSPC),
and the retry decrypts the first block with that wrong IV.

Restore the input IV when the request is not queued. Updating req->iv
only once queued would race with the device on an in-place request.

With a virtio-crypto device throttled by QEMU, 4432 to 6522 of 8192
concurrent cbc(aes) decryptions came out wrong, none with this patch.

Fixes: 4e0d352af04c ("virtio-crypto: enable retry for virtio-crypto-dev")
Cc: stable@vger.kernel.org
Signed-off-by: Jean-Michel Hautbois <jmhautbois@baylibre.com>
---
 drivers/crypto/virtio/virtio_crypto_skcipher_algs.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/crypto/virtio/virtio_crypto_skcipher_algs.c b/drivers/crypto/virtio/virtio_crypto_skcipher_algs.c
index 3ca441ae2759..53995b400834 100644
--- a/drivers/crypto/virtio/virtio_crypto_skcipher_algs.c
+++ b/drivers/crypto/virtio/virtio_crypto_skcipher_algs.c
@@ -455,6 +455,8 @@ __virtio_crypto_skcipher_do_req(struct virtio_crypto_sym_request *vc_sym_req,
 	return 0;
 
 free_iv:
+	/* Not queued: undo the req->iv update above, the engine may retry */
+	memcpy(req->iv, iv, ivsize);
 	kfree_sensitive(iv);
 free:
 	kfree_sensitive(req_data);

base-commit: e1ec0b1e859b0f2261d64b3db95991c2da627af4
-- 
2.47.3

