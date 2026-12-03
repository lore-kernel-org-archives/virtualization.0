Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796302293;
	b=q8C86nbyGMEDm14+ZxrIpZ2tUO5eZblir2uT0N1ZeNWGeMbn1q7R9PdmcTpUfWdbfeFe
	 uRFHpEodCcS/Yu3HjqH2xvay9N/AqmitfR3UhGQbw7gtX2VRTV/HP9u52jfGKWER+dGdx
	 HvL7S66bvxLBmfcEhimpbcOWN2B/15VU95QQkdB/w50E3LJaxd0+ok3wzUkTHkie6blz4
	 KDiQh3K6azyonscrIdnASvX1rH/hgqsznzxQLne71abVzkhStst+ECdvLKRuQBkHml4TQ
	 CrlvFDI2uDaC007oXYfxRfB+2dTcg+/Lh4r9kp7hUUS7y2WTD1hU7cbb7DaQjOUTU0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796302293;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=QNivDg3cAuIx/C2+hzA0RN8aBv6+cd1858HmrBdI1ZU=;
	b=gRRmZLbAqvbohASJSx+Dao9sfYLKRLSPnOJPVXpgVGZ3XCSuflP3gZrrv8TpC572M44t
	 5C3DZmj/zpF0KH0E1qIFt5/gxYaKzlgwr/kQeuy0EpeHP4L8G26wUwXaUaJa/J1lmxo0q
	 lDd+ugfTCSCdn+eZEBpaCtTYRHT2mopE9PjFaZp36zdY4LQ8LTacgDK63zrJBCDaVGqyo
	 P6q2AipXrCqGYb44KME9qz5fSr/CgQNR6uahUJVpPyy6/lsMHgayoovSfT/Hs4zjz+lYw
	 eRSn2ROOh8BIQfSzqIJ9lrvGZbnfZ0ZXUOPt0ASi7xihhVllAD3zQ0GTeZV9nOXHGdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VsUtkFym;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D57D606A322
	for <virtualization@lists.linux.dev>; Thu,  3 Dec 2026 12:51:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D57D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VsUtkFym
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4a56e05568aso32714145e9.1
        for <virtualization@lists.linux.dev>; Thu, 03 Dec 2026 04:51:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796302291; x=1796907091; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=QNivDg3cAuIx/C2+hzA0RN8aBv6+cd1858HmrBdI1ZU=;
        b=VsUtkFymkCszsRCDIy6exOTYnGzNMmltbQY4XGJ+V9vmNjUlwLHMwzUV2D14lqEmwE
         +lGzb/04lLTLAkSoupBV2ZTAE+/x58ahCmSagDoukhikRE37D6hGTxfMOoLO/J9n8C8s
         GfRBEeABeE0h8IjSJFboPJRqwDNCO/hcQSHYE57HqOx7eWDZMjAGrPCqaRLE5EbF2RMw
         oLwZpbUDvl826j0hIWd5KKg7eePgGDej8ZMpO87UGq7XQsvPwLTY0mxbcNz0VQYRsICB
         uf+BQz0hj/7S2OH+D5lX2hpz0vkHNnwkU9VSYbUmnp8Ah6STInx3nIjRqmgEIOTarFeo
         15bQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796302291; x=1796907091;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QNivDg3cAuIx/C2+hzA0RN8aBv6+cd1858HmrBdI1ZU=;
        b=aLZfxGdJGueKmb3ov1Fqfuh7KzkT0JO76kxoOtJz6v8bvVAK1FHeC4H4TBB0O5GlT+
         E83Lvb34m746ovWKXUIeCUVxBnzXCalXVpLmsAK0jGGAxxG5ihJdXZRMKwOuLCcLAknQ
         dck6UTbCWDNFSeqn4Zci4AcOO+0ZH0xop5fqH+anHXtlCBP4C11Ksi+DKR3fiOakoMHL
         blXmpDyiqj+5TtGWpNR1WUFVhJCgYwLn8BBCYEoO9j1ofqYmf0ZmxgvN2OaIkQPkQwGy
         GcJ2r44ZpVdu9nHrBnhFK6VD6SsLNXP/EaIMOGOkOyfn4nGq7B9cS59rc9fek8P2lPgL
         XG2Q==
X-Forwarded-Encrypted: i=1; AL+hErFa9PnL8e627dbKowzVPE0j1x8PA29G/oQ5zWDSK3FSG3hFtjtyVVt+2fhhOxQ8BzP+1MojEUlrRmlkpHmAjQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z8LflN2nKWxj/aX4EiwvYDmDl1yWGK6x+y49DUHTPyiGqXAQZvV
	nkAhCLO2ky/flbNOQ00tu92KHeHCUSdcLCo9+rW5eWu8zOoEs9YglSsKSl6NOA==
X-Gm-Gg: AZFdTZcc6sfiKV9YH5kKKbnUsiYz0g0nNCBwYyb18SfWK+WtJ3vcWoehSKykzL0fHTD
	oDCvIvZ1qbzhnMf8yjpFAsBmlYyZCFyWDK9ABGlBKgnywmZ7r3sFtEFLtZ/wLKfuf33xcpocnOP
	wrlwlVRY/RwJ/ELXsPC26nJffbMTPxA4vlcIpL9DWjHwLMQqr6xEFeapm1oSRyqn6KwWbEYSseU
	avfyfh7UV3NABBElSl0LH9oNjoEAle58Db7/t0e8N3jL17UiQmPRG4i0ocfoagZ+Pd/Qt9F9Tj7
	AG2Y9PN6nfJn9aI5r3bwFZ9Q96YJ1F1U6n+KtZukR356PePtK/LSY3uuD4pdoFcGD5mYFPXYcja
	yQ75tjGG9SnGwPWKZA/X1oD/EOZDlBwE8adgTKwlwL/cfN6bZfhDr25woSJGRaXuZgJWLmHyeeN
	L/D0qCbZ0Enkv+3AMbnf996tsxjVwnXD/ip72vgx0cPgTkMDfzx0YJ2qpeUKlgwnlUAacSDIWkz
	4meGTbVYkGPNjgCN6eBnKjz1vxBsdBwDL+OwPvKcqKLoIyIg3CDCMVl4nIqwtXpye1Cg2Vb16dB
	MNaDeiGxNz1cyarDF93py7m7WIuMyVfX/KqmtlqcvXryyu3/5FU9+I/G0gLEJAP4K3x1rmXHslJ
	9TmVCohS72XCJB3/uOHI=
X-Received: by 2002:a05:600c:a105:b0:4bb:bf7e:e264 with SMTP id 5b1f17b1804b1-4bbe2e64accmr21536825e9.2.1796302290879;
        Thu, 03 Dec 2026 04:51:30 -0800 (PST)
Received: from thomas-precision3591.paris.inria.fr (wifi-pro-83-006.paris.inria.fr. [128.93.83.6])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bbe00a30absm74513635e9.10.2026.12.03.04.51.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 04:51:30 -0800 (PST)
From: Thomas Fourier <fourier.thomas@gmail.com>
To: 
Cc: Thomas Fourier <fourier.thomas@gmail.com>,
	Amit Shah <amit@kernel.org>,
	Arnd Bergmann <arnd@arndb.de>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Rusty Russell <rusty@rustcorp.com.au>,
	virtualization@lists.linux.dev (open list:VIRTIO CONSOLE DRIVER)
Subject: [PATCH] virtio_console: prevent double free in init_vqs()
Date: Thu,  3 Dec 2026 13:51:18 +0100
Message-ID: <20261203125120.404546-1-fourier.thomas@gmail.com>
X-Mailer: git-send-email 2.53.0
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

When init_vqs() fails, it frees portdev->in_vqs and portdev->out_vqs
but leaves both pointers set. In the probe path this does not matter,
because the probe fails. virtcons_restore() also calls init_vqs(), and
if it fails there the device stays bound to the driver. When the
device is later removed, virtcons_remove() calls remove_vqs(), which
frees both arrays a second time.

Set both pointers to NULL after freeing them in init_vqs().

Fixes: 2b8f41d84699 ("virtio: console: Add freeze and restore handlers to support S4")
Signed-off-by: Thomas Fourier <fourier.thomas@gmail.com>
---
 drivers/char/virtio_console.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/char/virtio_console.c b/drivers/char/virtio_console.c
index 69046ae583ba..65662e1c602b 100644
--- a/drivers/char/virtio_console.c
+++ b/drivers/char/virtio_console.c
@@ -1946,7 +1946,9 @@ static int init_vqs(struct ports_device *portdev)
 
 free:
 	kfree(portdev->out_vqs);
+	portdev->out_vqs = NULL;
 	kfree(portdev->in_vqs);
+	portdev->in_vqs = NULL;
 	kfree(vqs_info);
 	kfree(vqs);
 
-- 
2.53.0

